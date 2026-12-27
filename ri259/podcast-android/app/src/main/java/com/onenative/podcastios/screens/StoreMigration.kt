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
// What SwiftData and Core Data do by themselves when an update changes the data model (remaining-issues 133): the installed database is brought to the new model with its rows.

import android.content.Context
import android.database.Cursor
import android.database.sqlite.SQLiteDatabase
import androidx.room.Room
import androidx.room.RoomDatabase
import androidx.sqlite.db.SupportSQLiteDatabase
import androidx.sqlite.db.SupportSQLiteOpenHelper
import androidx.sqlite.db.framework.FrameworkSQLiteOpenHelperFactory

/**
 * Runs when the database is first used, before Room opens it. Room itself makes the new model's tables in an empty database in memory, and its schema is compared with the
 * installed one, so no version number and no history of the model is needed. When they differ, every table is made anew and filled from the old one, in one transaction:
 * a new attribute gets its default value, and an attribute the model no longer has is dropped. The table of an entity the model no longer has is left as it is.
 */
object StoreMigration {
    /** What the tables do not tell about the model. A name is "table" or "table.column". */
    class Model(
        /** The value the model gives an attribute. */
        val defaults: Map<String, Any?> = emptyMap(),
        /** The names an entity, attribute or relationship had in earlier versions. */
        val formerNames: Map<String, List<String>> = emptyMap(),
        /** The table whose key a column holds. */
        val references: Map<String, String> = emptyMap(),
    )

    fun <T : RoomDatabase> factory(database: Class<T>, model: Model) = SupportSQLiteOpenHelper.Factory { configuration ->
        Prepared(FrameworkSQLiteOpenHelperFactory().create(configuration)) { configuration.name?.let { keepRows(configuration.context, database, it, model) } }
    }

    private class Prepared(private val helper: SupportSQLiteOpenHelper, prepare: () -> Unit) : SupportSQLiteOpenHelper by helper {
        private val prepared by lazy(prepare)
        override val writableDatabase: SupportSQLiteDatabase get() { prepared; return helper.writableDatabase }
        override val readableDatabase: SupportSQLiteDatabase get() { prepared; return helper.readableDatabase }
    }

    private fun <T : RoomDatabase> keepRows(context: Context, database: Class<T>, name: String, model: Model) {
        val file = context.getDatabasePath(name)
        if (!file.exists()) return
        val empty = Room.inMemoryDatabaseBuilder(context, database).build()
        try {
            val wanted = empty.openHelper.writableDatabase
            val flags = SQLiteDatabase.OPEN_READWRITE or SQLiteDatabase.ENABLE_WRITE_AHEAD_LOGGING
            SQLiteDatabase.openDatabase(file.path, null, flags).use { store ->
                store.beginTransaction()
                try {
                    Migration({ wanted.query(it) }, store, model).run()
                    store.setTransactionSuccessful()
                } finally {
                    store.endTransaction()
                }
            }
        } finally {
            empty.close()
        }
    }

    private class Column(val name: String, val type: String, val notNull: Boolean, val isKey: Boolean)

    private class Migration(private val wanted: (String) -> Cursor, private val store: SQLiteDatabase, private val model: Model) {
        private val installed: (String) -> Cursor = { store.rawQuery(it, null) }
        private val oldTables by lazy { tables(installed) }
        private val newTables by lazy { tables(wanted) }
        private val tableSources by lazy { sourcesOf(newTables.keys, oldTables.keys) { it } }

        fun run() {
            val hash = "SELECT identity_hash FROM room_master_table WHERE id = 42"
            val hasSchema = installed("SELECT 1 FROM sqlite_master WHERE name = 'room_master_table'").rows { true }.isNotEmpty()
            if (!hasSchema) return // Room has not made its tables yet
            val newHash = wanted(hash).rows { it.getString(0) }.single()
            if (installed(hash).rows { it.getString(0) }.singleOrNull() == newHash) return

            for ((table, sql) in newTables) {
                store.execSQL(sql.replaceFirst("`$table`", "`$TEMPORARY$table`"))
                tableSources[table]?.let { copy(it, table) }
            }
            // foreign keys are off on this connection, so no row goes with a dropped table
            oldTables.keys.filter { it in newTables || it in tableSources.values }.forEach { store.execSQL("DROP TABLE `$it`") }
            newTables.keys.forEach { store.execSQL("ALTER TABLE `$TEMPORARY$it` RENAME TO `$it`") }
            store.execSQL("INSERT OR REPLACE INTO room_master_table (id, identity_hash) VALUES (42, ?)", arrayOf<Any?>(newHash))
        }

        private fun copy(from: String, table: String) {
            val new = columns(wanted, table)
            val old = columns(installed, from).map { it.name }.toSet()
            val sources = columnSources(table, from)
            val values = mutableListOf<Any?>()
            val expressions = new.map { column ->
                val source = sources[column.name]
                // a relationship that was to one object and is now to many
                val single = (listOf(column.name) + model.formerNames["$table.${column.name}"].orEmpty()).filter { it.endsWith("ObjectIDs") }.map { it.dropLast(1) }.firstOrNull { it in old }
                val reference = model.references["$table.${column.name}"]
                when {
                    source != null && reference != null -> "COALESCE(${newKey(reference, "o.`$source`")}, o.`$source`)"
                    column.isKey -> key(column, source, "o")
                    source != null && column.notNull -> { values += default(table, column); "COALESCE(o.`$source`, ?)" }
                    source != null -> "o.`$source`"
                    single != null -> "'[\"' || o.`$single` || '\"]'"
                    else -> { values += default(table, column); "?" }
                }
            }
            val names = new.joinToString { "`${it.name}`" }
            // REPLACE: an attribute that became unique keeps one row for each value
            store.execSQL("INSERT OR REPLACE INTO `$TEMPORARY$table` ($names) SELECT ${expressions.joinToString()} FROM `$from` o", values.toTypedArray())
        }

        /** A row's key: a new one is the row's number, which differs in every row and is the same wherever it is asked for. */
        private fun key(column: Column, source: String?, row: String): String {
            val number = if (column.type == "INTEGER") "$row.rowid" else "CAST($row.rowid AS TEXT)"
            return if (source == null) number else "COALESCE($row.`$source`, $number)"
        }

        /** The key that the row of [table] with the key [oldKey] has now: another attribute may have become the key. */
        private fun newKey(table: String, oldKey: String): String {
            val from = tableSources[table] ?: return "NULL"
            val old = columns(installed, from).single { it.isKey }
            val new = columns(wanted, table).single { it.isKey }
            return "(SELECT ${key(new, columnSources(table, from)[new.name], "t")} FROM `$from` t WHERE t.`${old.name}` = $oldKey)"
        }

        private fun default(table: String, column: Column): Any? = when (val value = model.defaults["$table.${column.name}"]) {
            null -> if (!column.notNull) null else when (column.type) {
                "INTEGER" -> 0L
                "REAL" -> 0.0
                "BLOB" -> ByteArray(0)
                else -> ""
            }
            is java.util.Date -> value.time
            else -> value
        }

        private fun columnSources(table: String, from: String) =
            sourcesOf(columns(wanted, table).map { it.name }, columns(installed, from).map { it.name }.toSet()) { "$table.$it" }

        /** Where each new name reads from: itself, or a former name when only that exists. A former name that is taken over is not read under its own name too. */
        private fun sourcesOf(new: Collection<String>, old: Set<String>, inModel: (String) -> String): Map<String, String> {
            val renamed = new.filter { it !in old }.mapNotNull { name -> model.formerNames[inModel(name)]?.firstOrNull { it in old }?.let { name to it } }.toMap()
            return new.filter { it in old && it !in renamed.values }.associateWith { it } + renamed
        }

        private fun tables(database: (String) -> Cursor): Map<String, String> =
            database("SELECT name, sql FROM sqlite_master WHERE type = 'table'").rows { it.getString(0) to it.getString(1) }
                .filter { (name, _) -> name != "android_metadata" && !name.startsWith("sqlite_") && !name.startsWith("room_") }.toMap()

        private fun columns(database: (String) -> Cursor, table: String): List<Column> =
            database("PRAGMA table_info(`$table`)").rows { Column(it.getString(1), it.getString(2), it.getInt(3) != 0, it.getInt(5) != 0) }

        private fun <R> Cursor.rows(read: (Cursor) -> R): List<R> = use { cursor -> buildList { while (cursor.moveToNext()) add(read(cursor)) } }
    }

    private const val TEMPORARY = "onenative_new_"
}
