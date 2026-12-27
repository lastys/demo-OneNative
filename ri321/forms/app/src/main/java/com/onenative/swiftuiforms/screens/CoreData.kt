package com.onenative.swiftuiforms.screens

// onenative:runtime
// Core Data's API over Room (remaining-issues 119). The entities, their DAOs and the database are in CoreDataModels.kt.
//
// A context keeps one object per row (the same row is the same object, however it is reached), keeps both sides of a relationship in step, applies the
// model's delete rules, and writes nothing until `save()`, which checks the model's mandatory attributes first and throws when one is missing, as Core Data does.
// A fetch reads the entity's rows and filters and sorts them in memory, so every predicate sees unsaved changes too.

import kotlinx.coroutines.flow.map
import kotlinx.coroutines.flow.filter
import kotlinx.coroutines.flow.take
import kotlinx.coroutines.flow.catch
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.State
import androidx.compose.runtime.derivedStateOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.neverEqualPolicy
import androidx.compose.runtime.remember
import androidx.room.Ignore
import androidx.room.PrimaryKey
import kotlin.collections.AbstractCollection
import kotlin.collections.AbstractSet
import java.util.UUID
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.update

/** The base class of every entity. `objectID` is the row's primary key. */
abstract class NSManagedObject {
    @PrimaryKey var objectID: String = UUID.randomUUID().toString()

    @Ignore var managedObjectContext: NSManagedObjectContext? = null

    @Ignore var isDeleted: Boolean = false

    /** The relationships read or set so far; the others are still the ids of their columns. */
    @Ignore internal val related = HashMap<String, List<NSManagedObject>?>()

    abstract val entity: NSEntityDescription

    /** `Identifiable`. */
    val id: String get() = objectID

    /** Counts the changes, so what reads a property is drawn again when it is set. */
    @Ignore private val changes = mutableIntStateOf(0)

    internal fun read() { changes.intValue }

    internal fun written() {
        val context = managedObjectContext ?: return
        changes.intValue++
        context.changed()
    }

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
        read()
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
        written()
        if (inverse == null) return
        before.filter { old -> after.orEmpty().none { it === old } }.forEach { it.unlink(inverse, this) }
        after.orEmpty().filter { new -> before.none { it === new } }.forEach { it.link(inverse, this) }
    }

    private fun link(name: String, other: NSManagedObject) {
        val relationship = entity.relationship(name)
        val before = relatedObjects(name).orEmpty()
        if (before.any { it === other }) return
        if (relationship.toMany) { related[name] = before + other; written(); return }
        related[name] = listOf(other)
        written()
        relationship.inverse?.let { inverse -> before.forEach { it.unlink(inverse, this) } }
    }

    private fun unlink(name: String, other: NSManagedObject) {
        related[name] = relatedObjects(name).orEmpty().filter { it !== other }
        written()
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
    internal val store: ManagedObjectStore by lazy { CoreDataModel.open(OneNativeAppContext.application, "$name.sqlite") }

    val viewContext = NSManagedObjectContext(this)

    fun loadPersistentStores(completionHandler: (NSPersistentStoreDescription, Throwable?) -> Unit) {
        val error = try { store; null } catch (e: Exception) { e }
        completionHandler(NSPersistentStoreDescription(), error)
    }

    companion object {
        /** The container of Xcode's template: made, its store opened, and the app stopped when that fails. */
        fun loaded(name: String): NSPersistentContainer = NSPersistentContainer(name).apply {
            loadPersistentStores { _, error -> if (error != null) throw IllegalStateException("Unresolved error $error") }
        }
    }
}

class NSManagedObjectContext internal constructor(private val container: NSPersistentContainer) {
    private val objects = LinkedHashMap<String, NSManagedObject>()
    private val saved = HashMap<String, List<Any?>>()   // the values of each object that has a row, as last read or written
    private val deleted = LinkedHashMap<String, NSManagedObject>()

    /** Counts the changes, for the fetch requests of the views. */
    internal val changes = MutableStateFlow(0)
    internal fun changed() = changes.update { it + 1 }

    @Synchronized fun insert(item: NSManagedObject) {
        if (item.managedObjectContext === this) {
            // inserting a deleted object takes the deletion back
            if (item.isDeleted) { item.isDeleted = false; deleted.remove(item.objectID); objects[item.objectID] = item }
            return
        }
        item.managedObjectContext = this
        objects[item.objectID] = item
        changed()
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
        changed()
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
        changed()
    }

    @Suppress("UNCHECKED_CAST")
    @Synchronized fun <T : NSManagedObject> fetch(request: NSFetchRequest<T>): List<T> {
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

class NSFetchRequest<T : NSManagedObject>(val entityName: String) {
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

/** What a `@FetchRequest` found. Its predicate and its order can be changed, which fetches again. */
class FetchedResults<T : NSManagedObject> internal constructor(rows: List<T>, private val fetch: LiveFetch<T>) : List<T> by rows {
    var nsPredicate: NSPredicate? by fetch::predicate
    var nsSortDescriptors: List<NSSortDescriptor> by fetch::sortDescriptors
}

/** What a `@SectionedFetchRequest` found: a section for each run of objects with the same identifier, in the request's order. */
class SectionedFetchResults<K, T : NSManagedObject> internal constructor(sections: List<Section<K, T>>, private val fetch: LiveFetch<T>) : List<SectionedFetchResults.Section<K, T>> by sections {
    var nsPredicate: NSPredicate? by fetch::predicate
    var nsSortDescriptors: List<NSSortDescriptor> by fetch::sortDescriptors

    class Section<K, T>(val id: K, rows: List<T>) : List<T> by rows
}

/** A request that is fetched again when its context changes, and when its predicate or its order is set. */
internal class LiveFetch<T : NSManagedObject>(private val context: NSManagedObjectContext, private val request: NSFetchRequest<T>) {
    val found = mutableStateOf(context.fetch(request), neverEqualPolicy())
    var predicate: NSPredicate?
        get() = request.predicate
        set(value) { request.predicate = value; fetch() }
    var sortDescriptors: List<NSSortDescriptor>
        get() = request.sortDescriptors.orEmpty()
        set(value) { request.sortDescriptors = value; fetch() }

    fun fetch() { found.value = context.fetch(request) }
}

@Composable
private fun <T : NSManagedObject> rememberLiveFetch(context: NSManagedObjectContext, values: List<Any?>, request: () -> NSFetchRequest<T>): LiveFetch<T> {
    val live = remember(context, values) { LiveFetch(context, request()) }
    LaunchedEffect(live) { context.changes.collect { live.fetch() } }
    return live
}

/** `@FetchRequest`: the objects of the request, fetched again when the context changes; a new request when one of the values it is made with does. */
@Composable
fun <T : NSManagedObject> rememberFetchRequest(context: NSManagedObjectContext, vararg values: Any?, request: () -> NSFetchRequest<T>): State<FetchedResults<T>> {
    val live = rememberLiveFetch(context, values.toList(), request)
    return remember(live) { derivedStateOf(neverEqualPolicy()) { FetchedResults(live.found.value, live) } }
}

/** `@SectionedFetchRequest`: the same, in sections. */
@Composable
fun <K, T : NSManagedObject> rememberSectionedFetchRequest(context: NSManagedObjectContext, vararg values: Any?, section: (T) -> K, request: () -> NSFetchRequest<T>): State<SectionedFetchResults<K, T>> {
    val live = rememberLiveFetch(context, values.toList(), request)
    return remember(live) {
        derivedStateOf(neverEqualPolicy()) {
            val sections = ArrayList<Pair<K, MutableList<T>>>()
            live.found.value.forEach { row -> section(row).let { id -> if (sections.isNotEmpty() && sections.last().first == id) sections.last().second.add(row) else sections.add(id to mutableListOf(row)) } }
            SectionedFetchResults(sections.map { (id, rows) -> SectionedFetchResults.Section(id, rows) }, live)
        }
    }
}
/**
 * The NSPredicate format strings Realm code uses, parsed once: comparisons (`==`, `!=`, `<`, `<=`, `>`, `>=`) and string tests
 * (`CONTAINS`, `BEGINSWITH`, `ENDSWITH`, with an optional `[c]` for case-insensitive) and `IN` between key paths, `%@` arguments,
 * `nil`, quoted strings, numbers and booleans, joined by `AND` / `OR` / `NOT` and parentheses. Anything else throws when parsed.
 */
class RealmPredicate private constructor(private val root: Node) {
    fun test(item: Any, args: Array<out Any?>): Boolean = root.test(item, Args(args))

    private class Args(val values: Array<out Any?>) { var next = 0 }

    private sealed interface Node { fun test(item: Any, args: Args): Boolean }
    private sealed interface Operand { fun value(item: Any, args: Args): Any? }

    private class And(val parts: List<Node>) : Node { override fun test(item: Any, args: Args) = parts.all { it.test(item, args) } }
    private class Or(val parts: List<Node>) : Node { override fun test(item: Any, args: Args) = parts.any { it.test(item, args) } }
    private class Not(val inner: Node) : Node { override fun test(item: Any, args: Args) = !inner.test(item, args) }
    private class Path(val name: String) : Operand { override fun value(item: Any, args: Args) = property(item, name) }
    private class Literal(val value: Any?) : Operand { override fun value(item: Any, args: Args) = value }
    private class Arg(val index: Int) : Operand { override fun value(item: Any, args: Args) = args.values.getOrNull(index) }

    private class Compare(val left: Operand, val op: String, val ignoreCase: Boolean, val right: Operand) : Node {
        override fun test(item: Any, args: Args): Boolean {
            val l = left.value(item, args)
            val r = right.value(item, args)
            return when (op) {
                "==" -> equal(l, r, ignoreCase)
                "!=" -> !equal(l, r, ignoreCase)
                "<" -> l != null && r != null && compare(l, r) < 0
                "<=" -> l != null && r != null && compare(l, r) <= 0
                ">" -> l != null && r != null && compare(l, r) > 0
                ">=" -> l != null && r != null && compare(l, r) >= 0
                "CONTAINS" -> l is String && r is String && l.contains(r, ignoreCase)
                "BEGINSWITH" -> l is String && r is String && l.startsWith(r, ignoreCase)
                "ENDSWITH" -> l is String && r is String && l.endsWith(r, ignoreCase)
                "IN" -> (r as? Iterable<*>)?.any { equal(l, it, ignoreCase) } ?: false
                else -> throw IllegalArgumentException("Unsupported predicate operator $op")
            }
        }
    }

    private class Parser(private val text: String) {
        private var pos = 0
        private var argIndex = 0

        fun parse(): Node {
            val node = or()
            skip()
            require(pos == text.length) { "Unsupported predicate near '${text.substring(pos)}' in \"$text\"" }
            return node
        }

        private fun or(): Node {
            val parts = mutableListOf(and())
            while (keyword("OR") || symbol("||")) parts += and()
            return if (parts.size == 1) parts[0] else Or(parts)
        }

        private fun and(): Node {
            val parts = mutableListOf(unary())
            while (keyword("AND") || symbol("&&")) parts += unary()
            return if (parts.size == 1) parts[0] else And(parts)
        }

        private fun unary(): Node {
            if (keyword("NOT") || symbol("!")) return Not(unary())
            if (symbol("(")) {
                val inner = or()
                require(symbol(")")) { "Missing ) in predicate \"$text\"" }
                return inner
            }
            val left = operand()
            val op = operator()
            return Compare(left, op.first, op.second, operand())
        }

        private fun operator(): Pair<String, Boolean> {
            for (symbolic in listOf("==", "!=", "<=", ">=", "<", ">", "=")) if (symbol(symbolic)) return (if (symbolic == "=") "==" else symbolic) to false
            for (word in listOf("CONTAINS", "BEGINSWITH", "ENDSWITH", "IN")) if (keyword(word)) {
                val ignoreCase = symbol("[c]") || symbol("[cd]")
                return word to ignoreCase
            }
            throw IllegalArgumentException("Unsupported predicate operator near '${text.substring(pos)}' in \"$text\"")
        }

        private fun operand(): Operand {
            skip()
            if (symbol("%@")) return Arg(argIndex++)
            if (keyword("nil") || keyword("NULL")) return Literal(null)
            if (keyword("true") || keyword("YES")) return Literal(true)
            if (keyword("false") || keyword("NO")) return Literal(false)
            if (pos < text.length && (text[pos] == '"' || text[pos] == '\'')) {
                val quote = text[pos++]
                val start = pos
                while (pos < text.length && text[pos] != quote) pos++
                return Literal(text.substring(start, pos++))
            }
            val number = Regex("-?\\d+(\\.\\d+)?").matchAt(text, pos)
            if (number != null) { pos = number.range.last + 1; return Literal(number.value.toDouble()) }
            val path = Regex("[A-Za-z_][A-Za-z0-9_.]*").matchAt(text, pos) ?: throw IllegalArgumentException("Unsupported predicate near '${text.substring(pos)}' in \"$text\"")
            pos = path.range.last + 1
            return Path(path.value)
        }

        private fun skip() { while (pos < text.length && text[pos].isWhitespace()) pos++ }

        private fun symbol(s: String): Boolean {
            skip()
            if (!text.startsWith(s, pos)) return false
            pos += s.length
            return true
        }

        private fun keyword(word: String): Boolean {
            skip()
            if (!text.regionMatches(pos, word, 0, word.length, ignoreCase = true)) return false
            val end = pos + word.length
            if (end < text.length && (text[end].isLetterOrDigit() || text[end] == '_')) return false
            pos = end
            return true
        }
    }

    companion object {
        private val cache = java.util.concurrent.ConcurrentHashMap<String, RealmPredicate>()

        fun parse(predicate: String): RealmPredicate = cache.getOrPut(predicate) { RealmPredicate(Parser(predicate).parse()) }

        /** The value of a (possibly dotted) property of [item], read through its getter; null when it is nil. */
        fun property(item: Any, keyPath: String): Any? = keyPath.split('.').fold(item as Any?) { current, name ->
            if (current == null) null else readProperty(current, name)
        }

        private fun readProperty(target: Any, name: String): Any? {
            val capital = name.replaceFirstChar { it.uppercase() }
            // A Kotlin Boolean property `isRead` has the getter `isRead`; `title` has `getTitle`.
            val method = target.javaClass.methods.firstOrNull { (it.name == "get$capital" || it.name == "is$capital" || (name.startsWith("is") && it.name == name)) && it.parameterCount == 0 }
                ?: throw IllegalArgumentException("${target.javaClass.simpleName} has no property '$name'")
            return method.invoke(target)
        }

        private fun equal(a: Any?, b: Any?, ignoreCase: Boolean): Boolean = when {
            a == null || b == null -> a == null && b == null
            a is String && b is String -> a.equals(b, ignoreCase)
            a is Number && b is Number -> a.toDouble() == b.toDouble()
            a is Boolean && b is Number -> a == (b.toDouble() != 0.0)   // `pinned == 1`
            a is Number && b is Boolean -> b == (a.toDouble() != 0.0)
            a is java.util.Date && b is Number -> a.time == b.toLong()
            else -> a == b
        }

        /** Ordering for sorting and `<` / `>`: nil first, numbers numerically, dates by time, everything else by its natural order. */
        @Suppress("UNCHECKED_CAST")
        fun compare(a: Any?, b: Any?): Int = when {
            a == null && b == null -> 0
            a == null -> -1
            b == null -> 1
            a is Number && b is Number -> a.toDouble().compareTo(b.toDouble())
            a is Comparable<*> -> (a as Comparable<Any>).compareTo(b)
            else -> a.toString().compareTo(b.toString())
        }
    }
}

/** The context the app gives its views: `.environment(\.managedObjectContext, …)`. */
object CoreDataStack {
    val viewContext: NSManagedObjectContext by lazy { Persistence.shared.container.viewContext }
}
