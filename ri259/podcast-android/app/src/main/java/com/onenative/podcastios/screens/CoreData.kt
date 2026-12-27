package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
// Core Data's API over Room (remaining-issues 119). The entities, their DAOs and the database are in CoreDataModels.kt.
//
// A context keeps one object per row (the same row is the same object, however it is reached), keeps both sides of a relationship in step, applies the
// model's delete rules, and writes nothing until `save()`, which checks the model's mandatory attributes first and throws when one is missing, as Core Data does.
// A fetch reads the entity's rows and filters and sorts them in memory, so every predicate sees unsaved changes too.

import androidx.room.Ignore
import androidx.room.PrimaryKey
import kotlin.collections.AbstractCollection
import kotlin.collections.AbstractSet

/** The base class of every entity. `objectID` is the row's primary key. */
abstract class NSManagedObject {
    @PrimaryKey var objectID: String = UUID.randomUUID().toString()

    @Ignore var managedObjectContext: NSManagedObjectContext? = null

    @Ignore var isDeleted: Boolean = false

    /** The relationships read or set so far; the others are still the ids of their columns. */
    @Ignore internal val related = HashMap<String, List<NSManagedObject>?>()

    abstract val entity: NSEntityDescription

    /** The attributes and relationship ids as they would be written now. */
    abstract fun storedValues(): List<Any?>

    /** The mandatory attributes that have no value. */
    abstract fun missingValues(): List<String>

    /** The object ids a relationship's column holds; null for a relationship never set. */
    abstract fun relatedIDs(relationship: String): List<String>?
    abstract fun setRelatedIDs(relationship: String, ids: List<String>?)

    abstract fun value(forKey: String): Any?
    abstract fun setValue(value: Any?, forKey: String)

    fun setValuesForKeys(keyedValues: Map<String, Any?>) = keyedValues.forEach { (key, value) -> setValue(value, forKey = key) }

    /** The objects of a relationship, in order. */
    internal fun relatedObjects(name: String): List<NSManagedObject>? {
        if (!related.containsKey(name)) {
            val destination = entity.relationship(name).destination
            related[name] = relatedIDs(name)?.mapNotNull { managedObjectContext?.registeredObject(it, destination) }
        }
        return related[name]
    }

    /** Sets a relationship and the other side of it. */
    internal fun setRelatedObjects(name: String, objects: List<NSManagedObject>?) {
        val inverse = entity.relationship(name).inverse
        val before = relatedObjects(name).orEmpty()
        val after = objects?.distinctBy { it.objectID }
        related[name] = after
        after.orEmpty().forEach { shareContext(it) }
        if (inverse == null) return
        before.filter { old -> after.orEmpty().none { it === old } }.forEach { it.unlink(inverse, this) }
        after.orEmpty().filter { new -> before.none { it === new } }.forEach { it.link(inverse, this) }
    }

    private fun link(name: String, other: NSManagedObject) {
        val relationship = entity.relationship(name)
        val before = relatedObjects(name).orEmpty()
        if (before.any { it === other }) return
        if (relationship.toMany) { related[name] = before + other; return }
        related[name] = listOf(other)
        relationship.inverse?.let { inverse -> before.forEach { it.unlink(inverse, this) } }
    }

    private fun unlink(name: String, other: NSManagedObject) {
        related[name] = relatedObjects(name).orEmpty().filter { it !== other }
    }

    /** An object related to one in a context is in that context too. */
    private fun shareContext(other: NSManagedObject) {
        val mine = managedObjectContext
        val theirs = other.managedObjectContext
        if (mine != null && theirs == null) mine.insert(other) else if (mine == null && theirs != null) theirs.insert(this)
    }

    internal fun writeRelatedIDs() = related.forEach { (name, objects) -> setRelatedIDs(name, objects?.map { it.objectID }) }

    override fun equals(other: Any?): Boolean = this === other
    override fun hashCode(): Int = objectID.hashCode()
}

/** `NSManagedObject(entity:insertInto:)`: an object of the entity's own class. */
fun NSManagedObject(entity: NSEntityDescription, insertInto: NSManagedObjectContext?): NSManagedObject =
    entity.create().also { insertInto?.insert(it) }

enum class NSDeleteRule { noAction, nullify, cascade, deny }

class NSRelationshipDescription(val name: String, val destination: String, val toMany: Boolean, val inverse: String?, val deleteRule: NSDeleteRule)

class NSEntityDescription(val name: String, val relationships: List<NSRelationshipDescription>, internal val create: () -> NSManagedObject) {
    internal fun relationship(name: String) = relationships.first { it.name == name }

    companion object {
        fun entity(forEntityName: String, `in`: NSManagedObjectContext): NSEntityDescription? = CoreDataModel.entities[forEntityName]

        fun insertNewObject(forEntityName: String, into: NSManagedObjectContext): NSManagedObject =
            NSManagedObject(CoreDataModel.entities.getValue(forEntityName), into)
    }
}

/** What a failed save or fetch throws. */
class CoreDataError(message: String) : Exception(message)

/** One entity's table: its DAO, called with the base class. */
interface ManagedObjectTable {
    fun all(): List<NSManagedObject>
    fun find(id: String): NSManagedObject?
    fun save(rows: List<NSManagedObject>)
    fun delete(ids: List<String>)
}

interface ManagedObjectStore {
    fun table(entity: String): ManagedObjectTable
    fun write(block: () -> Unit)
}

class NSPersistentStoreDescription

/** `NSPersistentContainer(name:)`: the Room database `<name>.sqlite`. */
class NSPersistentContainer(val name: String) {
    internal val store: ManagedObjectStore by lazy { CoreDataModel.open(AppStorage.applicationContext(), "$name.sqlite") }

    val viewContext = NSManagedObjectContext(this)

    fun loadPersistentStores(completionHandler: (NSPersistentStoreDescription, Throwable?) -> Unit) {
        val error = try { store; null } catch (e: Exception) { e }
        completionHandler(NSPersistentStoreDescription(), error)
    }

    companion object {
        /** The container of Xcode's template: made, its store opened, and the app stopped when that fails. */
        fun loaded(name: String): NSPersistentContainer = NSPersistentContainer(name).apply {
            loadPersistentStores { _, error -> if (error != null) fatalError("Unresolved error $error") }
        }
    }
}

class NSManagedObjectContext internal constructor(private val container: NSPersistentContainer) {
    private val objects = LinkedHashMap<String, NSManagedObject>()
    private val saved = HashMap<String, List<Any?>>()   // the values of each object that has a row, as last read or written
    private val deleted = LinkedHashMap<String, NSManagedObject>()

    @Synchronized fun insert(item: NSManagedObject) {
        if (item.managedObjectContext === this) {
            // inserting a deleted object takes the deletion back
            if (item.isDeleted) { item.isDeleted = false; deleted.remove(item.objectID); objects[item.objectID] = item }
            return
        }
        item.managedObjectContext = this
        objects[item.objectID] = item
        item.entity.relationships.forEach { relationship ->
            item.relatedObjects(relationship.name).orEmpty().forEach { if (it.managedObjectContext == null) insert(it) }
        }
    }

    /** Deletes the object at the next save, and applies its relationships' delete rules now. */
    @Synchronized fun delete(item: NSManagedObject) {
        if (item.isDeleted) return
        item.isDeleted = true
        item.entity.relationships.forEach { relationship ->
            val others = item.relatedObjects(relationship.name).orEmpty()
            when (relationship.deleteRule) {
                NSDeleteRule.nullify -> item.setRelatedObjects(relationship.name, null)
                NSDeleteRule.cascade -> { item.setRelatedObjects(relationship.name, null); others.forEach { delete(it) } }
                NSDeleteRule.deny, NSDeleteRule.noAction -> {}
            }
        }
        objects.remove(item.objectID)
        if (saved.containsKey(item.objectID)) deleted[item.objectID] = item
    }

    /** The objects a save would write: new ones, and those whose values differ from their row. */
    private fun changedObjects(): List<NSManagedObject> = objects.values.filter { item ->
        item.writeRelatedIDs()
        saved[item.objectID] != item.storedValues()
    }

    val hasChanges: Boolean @Synchronized get() = deleted.isNotEmpty() || changedObjects().isNotEmpty()

    @Synchronized fun save() {
        val changed = changedObjects()
        changed.forEach { item ->
            val missing = item.missingValues()
            if (missing.isNotEmpty()) throw CoreDataError("${item.entity.name}: ${missing.joinToString()} is a required value")
        }
        deleted.values.forEach { item ->
            item.entity.relationships.filter { it.deleteRule == NSDeleteRule.deny }.forEach { relationship ->
                if (item.relatedObjects(relationship.name).orEmpty().any { !it.isDeleted }) throw CoreDataError("${item.entity.name}: ${relationship.name} is not empty, so the object cannot be deleted")
            }
        }
        container.store.write {
            deleted.values.groupBy { it.entity.name }.forEach { (entity, items) -> container.store.table(entity).delete(items.map { it.objectID }) }
            changed.groupBy { it.entity.name }.forEach { (entity, items) -> container.store.table(entity).save(items) }
        }
        deleted.keys.forEach { saved.remove(it) }
        deleted.clear()
        changed.forEach { saved[it.objectID] = it.storedValues() }
    }


    @Suppress("UNCHECKED_CAST") @Synchronized fun <T : NSManagedObject> fetch(request: NSFetchRequest<T>): List<T> {
        val entity = request.entityName
        val rows = container.store.table(entity).all().filter { !deleted.containsKey(it.objectID) }.map { register(it) }
        val new = objects.values.filter { it.entity.name == entity && !saved.containsKey(it.objectID) }
        var found: List<NSManagedObject> = rows + new
        request.predicate?.let { predicate -> found = found.filter { predicate.evaluate(it) } }
        request.sortDescriptors?.takeIf { it.isNotEmpty() }?.let { sort -> found = found.sortedWith(NSSortDescriptor.comparator(sort)) }
        found = found.drop(request.fetchOffset)
        if (request.fetchLimit > 0) found = found.take(request.fetchLimit)
        return found as List<T>
    }

    fun <T : NSManagedObject> count(`for`: NSFetchRequest<T>): Int = fetch(`for`).size

    @Synchronized internal fun registeredObject(id: String, entity: String): NSManagedObject? =
        if (deleted.containsKey(id)) null else objects[id] ?: container.store.table(entity).find(id)?.let { register(it) }

    /** The context's object of a row that was just read: the one it already has, or this one. */
    private fun register(row: NSManagedObject): NSManagedObject = objects.getOrPut(row.objectID) {
        row.managedObjectContext = this
        saved[row.objectID] = row.storedValues()
        row
    }
}

class NSFetchRequest<T  : NSManagedObject>(val entityName: String) {
    var predicate: NSPredicate? = null
    var sortDescriptors: List<NSSortDescriptor>? = null
    var fetchLimit: Int = 0
    var fetchOffset: Int = 0
}

/** `NSPredicate(format:_:)`, in the grammar [RealmPredicate] reads; `%K` is a key path, every other `%` form a value. */
class NSPredicate(format: String, vararg args: Any?) {
    private val values = ArrayList<Any?>()
    private val compiled: RealmPredicate

    init {
        var next = 0
        val text = Regex("'[^']*'|\"[^\"]*\"|%(?:K|@|l?l?[diu]|l?f)").replace(format) { match ->
            when {
                !match.value.startsWith("%") -> match.value
                match.value == "%K" -> args[next++].toString()
                else -> { values.add(args[next++]); "%@" }
            }
        }
        compiled = RealmPredicate.parse(text)
    }

    fun evaluate(with: Any): Boolean = compiled.test(with, values.toTypedArray())
}

class NSSortDescriptor(val key: String, val ascending: Boolean) {
    companion object {
        internal fun comparator(descriptors: List<NSSortDescriptor>): Comparator<NSManagedObject> = Comparator { a, b ->
            descriptors.firstNotNullOfOrNull { descriptor ->
                val order = RealmPredicate.compare(RealmPredicate.property(a, descriptor.key), RealmPredicate.property(b, descriptor.key))
                (if (descriptor.ascending) order else -order).takeIf { it != 0 }
            } ?: 0
        }
    }
}

/** An unordered to-many relationship's value: a set of objects, each once. */
class NSSet(array: Collection<Any>) : AbstractSet<Any>() {
    val allObjects: List<Any> = array.distinct()
    override val size: Int get() = allObjects.size
    override fun iterator(): Iterator<Any> = allObjects.iterator()
}

/** An ordered to-many relationship's value. */
class NSOrderedSet(array: Collection<Any>) : AbstractCollection<Any>() {
    val array: List<Any> = array.distinct()
    override val size: Int get() = array.size
    override fun iterator(): Iterator<Any> = array.iterator()
    override fun equals(other: Any?): Boolean = other is NSOrderedSet && other.array == array
    override fun hashCode(): Int = array.hashCode()
}

/** Swift's `fatalError`. */
fun fatalError(message: String = ""): Nothing = throw IllegalStateException(message)
