// onenative:generated-runtime
package com.onenative.ri249.screens

import android.Manifest
import android.content.ContentUris
import android.content.ContentValues
import android.database.Cursor
import android.net.Uri
import android.provider.CalendarContract.Calendars
import android.provider.CalendarContract.Events
import android.provider.CalendarContract.Instances
import android.provider.CalendarContract.Reminders
import java.util.Date

enum class EKEntityType { event }

enum class EKAuthorizationStatus { notDetermined, restricted, denied, authorized, fullAccess, writeOnly }

enum class EKSpan { thisEvent, futureEvents }

class EKError(message: String) : Exception(message)

class EKCalendar internal constructor(val calendarIdentifier: String, val title: String, val allowsContentModifications: Boolean) {
    override fun equals(other: Any?) = other is EKCalendar && other.calendarIdentifier == calendarIdentifier
    override fun hashCode() = calendarIdentifier.hashCode()
}

/** An alarm [relativeOffset] seconds from the event's start; before it is negative, as in EventKit. */
class EKAlarm(val relativeOffset: Double)

class EKEventPredicate internal constructor(internal val start: Date, internal val end: Date, internal val calendars: List<EKCalendar>?)

/** Swift's `EKEvent` over a row of Android's calendar. A change is kept when the store saves it. */
class EKEvent(internal val eventStore: EKEventStore) {
    internal var id: Long? = null
    /** The start of this occurrence of a repeating event as it was read. */
    internal var occurrence: Long? = null
    internal var repeats = false

    val eventIdentifier: String? get() = id?.toString()
    var title: String = ""
    var location: String? = null
    var notes: String? = null
    var url: Uri? = null
    var startDate: Date = Date()
    var endDate: Date = Date()
    var isAllDay = false
    var calendar: EKCalendar? = null

    private var held: MutableList<EKAlarm>? = null
    private fun list() = held ?: (id?.let { eventStore.alarms(it) } ?: mutableListOf()).also { held = it }

    val alarms: List<EKAlarm>? get() = list().toList().ifEmpty { null }
    val hasAlarms: Boolean get() = list().isNotEmpty()
    internal val changedAlarms: List<EKAlarm>? get() = held

    fun addAlarm(alarm: EKAlarm) { list().add(alarm) }
}

/**
 * Swift's `EKEventStore` over Android's calendar provider (`CalendarContract`). Android has one permission to read and one to write and no write-only access, so write-only asks for both, as an event is only found again
 * by reading. Each `save` and `remove` is written at once.
 */
class EKEventStore {
    private val resolver get() = OneNativeActivity.context.contentResolver

    suspend fun requestFullAccessToEvents(): Boolean = OneNativeActivity.request(permissions)
    fun requestFullAccessToEvents(completion: (Boolean, Throwable?) -> Unit) = OneNativeActivity.request(permissions) { completion(it, null) }
    suspend fun requestWriteOnlyAccessToEvents(): Boolean = requestFullAccessToEvents()
    fun requestWriteOnlyAccessToEvents(completion: (Boolean, Throwable?) -> Unit) = requestFullAccessToEvents(completion)
    suspend fun requestAccess(@Suppress("UNUSED_PARAMETER") to: EKEntityType): Boolean = requestFullAccessToEvents()
    fun requestAccess(@Suppress("UNUSED_PARAMETER") to: EKEntityType, completion: (Boolean, Throwable?) -> Unit) = requestFullAccessToEvents(completion)

    /** The primary calendar the user can write to, or else the first such one. */
    val defaultCalendarForNewEvents: EKCalendar?
        get() = calendars("${Calendars.CALENDAR_ACCESS_LEVEL} >= ${Calendars.CAL_ACCESS_CONTRIBUTOR}", null, "${Calendars.IS_PRIMARY} DESC, ${Calendars._ID}").firstOrNull()

    fun calendars(@Suppress("UNUSED_PARAMETER") entityType: EKEntityType): List<EKCalendar> = calendars(null, null, Calendars._ID)

    fun calendar(withIdentifier: String): EKCalendar? = calendars("${Calendars._ID} = ?", arrayOf(withIdentifier), null).firstOrNull()

    private fun calendars(where: String?, values: Array<String>?, order: String?): List<EKCalendar> {
        if (!isAllowed) return emptyList()
        val columns = arrayOf(Calendars._ID, Calendars.CALENDAR_DISPLAY_NAME, Calendars.CALENDAR_ACCESS_LEVEL)
        return resolver.query(Calendars.CONTENT_URI, columns, where, values, order).rows { EKCalendar(it.getString(0), it.getString(1).orEmpty(), it.getInt(2) >= Calendars.CAL_ACCESS_CONTRIBUTOR) }
    }

    fun predicateForEvents(withStart: Date, end: Date, calendars: List<EKCalendar>?) = EKEventPredicate(withStart, end, calendars)

    /** The events of the predicate's range, each occurrence of a repeating one, by their start (EventKit does not promise an order). Empty without access, as on iOS. */
    fun events(matching: EKEventPredicate): List<EKEvent> {
        if (!isAllowed) return emptyList()
        val range = Instances.CONTENT_URI.buildUpon().also {
            ContentUris.appendId(it, matching.start.time)
            ContentUris.appendId(it, matching.end.time)
        }.build()
        val columns = arrayOf(Instances.EVENT_ID, Instances.TITLE, Instances.EVENT_LOCATION, Instances.DESCRIPTION, Instances.CALENDAR_ID, Instances.ALL_DAY, Instances.BEGIN, Instances.END, Instances.RRULE, Instances.CUSTOM_APP_URI)
        val known = calendars(EKEntityType.event).associateBy { it.calendarIdentifier }
        val chosen = matching.calendars?.map { it.calendarIdentifier }?.toSet()
        // a day taken out of a repeating event can still be listed, as cancelled
        val there = "${Instances.STATUS} IS NULL OR ${Instances.STATUS} != ${Events.STATUS_CANCELED}"
        return resolver.query(range, columns, there, null, "${Instances.BEGIN} ASC").rows { event(it, known, it.getLong(6), it.getLong(7)) }.filter { event ->
            // Android gives an all-day event by its days in UTC, so a neighbouring day can be among them
            (chosen == null || event.calendar?.calendarIdentifier in chosen) && event.startDate.before(matching.end) && event.endDate.after(matching.start)
        }
    }

    fun event(withIdentifier: String): EKEvent? {
        val id = withIdentifier.toLongOrNull()
        if (id == null || !isAllowed) return null
        val columns = arrayOf(Events._ID, Events.TITLE, Events.EVENT_LOCATION, Events.DESCRIPTION, Events.CALENDAR_ID, Events.ALL_DAY, Events.DTSTART, Events.DTEND, Events.RRULE, Events.CUSTOM_APP_URI, Events.DURATION, Events.DELETED)
        val known = calendars(EKEntityType.event).associateBy { it.calendarIdentifier }
        return resolver.query(ContentUris.withAppendedId(Events.CONTENT_URI, id), columns, null, null, null).rows { row ->
            if (row.getInt(11) != 0) null else event(row, known, row.getLong(6), if (row.isNull(7)) row.getLong(6) + milliseconds(row.getString(10)) else row.getLong(7))
        }.firstOrNull()
    }

    private fun event(row: Cursor, known: Map<String, EKCalendar>, begin: Long, end: Long) = EKEvent(this).apply {
        id = row.getLong(0)
        title = row.getString(1).orEmpty()
        location = row.getString(2)?.ifEmpty { null }
        notes = row.getString(3)?.ifEmpty { null }
        calendar = known[row.getString(4)]
        isAllDay = row.getInt(5) != 0
        repeats = !row.getString(8).isNullOrEmpty()
        occurrence = begin
        url = row.getString(9)?.let(Uri::parse)
        startDate = Date(if (isAllDay) dayHere(begin) else begin)
        endDate = Date(if (isAllDay) dayHere(end) - 1000 else end)   // an all-day event ends at 23:59:59 in EventKit
    }

    internal fun alarms(id: Long): MutableList<EKAlarm> =
        resolver.query(Reminders.CONTENT_URI, arrayOf(Reminders.MINUTES), "${Reminders.EVENT_ID} = ?", arrayOf(id.toString()), null).rows { EKAlarm(it.getInt(0) * -60.0) }.toMutableList()

    /** Writes the event. Of a repeating one, `.thisEvent` changes this occurrence only; `.futureEvents` is refused for one that began before, which Android cannot split. */
    fun save(event: EKEvent, span: EKSpan, @Suppress("UNUSED_PARAMETER") commit: Boolean = true) {
        checkAccess()
        val calendar = event.calendar ?: throw EKError("The event has no calendar.")
        checkChanges(calendar)
        if (event.endDate.before(event.startDate)) throw EKError("The start date must be before the end date.")
        val values = ContentValues().apply {
            put(Events.TITLE, event.title)
            put(Events.EVENT_LOCATION, event.location)
            put(Events.DESCRIPTION, event.notes)
            put(Events.CUSTOM_APP_URI, event.url?.toString())
            put(Events.CUSTOM_APP_PACKAGE, event.url?.let { OneNativeActivity.context.packageName })
            put(Events.ALL_DAY, if (event.isAllDay) 1 else 0)
            put(Events.DTSTART, if (event.isAllDay) dayInUtc(event.startDate, 0) else event.startDate.time)
            put(Events.EVENT_TIMEZONE, if (event.isAllDay) "UTC" else java.util.TimeZone.getDefault().id)
        }
        val end = if (event.isAllDay) dayInUtc(event.endDate, 1) else event.endDate.time
        val id = event.id
        if (id == null) {
            values.put(Events.CALENDAR_ID, calendar.calendarIdentifier.toLong())
            values.put(Events.DTEND, end)
            event.id = ContentUris.parseId(resolver.insert(Events.CONTENT_URI, values) ?: throw EKError("The event could not be saved."))
        } else if (event.repeats) {
            if (span == EKSpan.futureEvents) throw EKError("A change of all future occurrences of a repeating event is not possible on Android.")
            val series = series(id)
            if (!series.isSynced) {
                values.put(Events.CALENDAR_ID, calendar.calendarIdentifier.toLong())
                values.put(Events.DTEND, end)
                val alarms = event.alarms
                val made = ContentUris.parseId(resolver.insert(Events.CONTENT_URI, values) ?: throw EKError("The event could not be saved."))
                leaveOut(id, series, event.occurrence ?: series.start)
                event.id = made
                event.repeats = false
                event.occurrence = values.getAsLong(Events.DTSTART)
                saveAlarms(made, alarms.orEmpty())
                return
            }
            // the exception to the series: an event of its own, which Android copies from the series with these values
            listOf(Events.CUSTOM_APP_URI, Events.CUSTOM_APP_PACKAGE, Events.EVENT_TIMEZONE).forEach(values::remove)
            values.put(Events.ORIGINAL_INSTANCE_TIME, event.occurrence)
            values.put(Events.DURATION, "P${(end - values.getAsLong(Events.DTSTART)) / 1000}S")
            val made = resolver.insert(ContentUris.withAppendedId(Events.CONTENT_EXCEPTION_URI, id), values) ?: throw EKError("The event could not be saved.")
            event.id = ContentUris.parseId(made)
            event.repeats = false
        } else {
            values.put(Events.CALENDAR_ID, calendar.calendarIdentifier.toLong())
            values.put(Events.DTEND, end)
            if (resolver.update(ContentUris.withAppendedId(Events.CONTENT_URI, id), values, null, null) == 0) throw EKError("The event does not exist any more.")
        }
        event.occurrence = values.getAsLong(Events.DTSTART)
        event.changedAlarms?.let { saveAlarms(event.id!!, it) }
    }

    private fun saveAlarms(id: Long, alarms: List<EKAlarm>) {
        resolver.delete(Reminders.CONTENT_URI, "${Reminders.EVENT_ID} = ?", arrayOf(id.toString()))
        for (alarm in alarms) resolver.insert(Reminders.CONTENT_URI, ContentValues().apply {
            put(Reminders.EVENT_ID, id)
            put(Reminders.MINUTES, maxOf(0, Math.round(alarm.relativeOffset / -60).toInt()))   // Android has whole minutes before the start, none after it
            put(Reminders.METHOD, Reminders.METHOD_ALERT)
        })
    }

    fun remove(event: EKEvent, span: EKSpan, @Suppress("UNUSED_PARAMETER") commit: Boolean = true) {
        checkAccess()
        val id = event.id ?: throw EKError("The event was not saved.")
        event.calendar?.let(::checkChanges)
        if (event.repeats) {
            val series = series(id)
            if (span == EKSpan.futureEvents) {
                val from = event.occurrence ?: series.start
                if (from <= series.start) resolver.delete(ContentUris.withAppendedId(Events.CONTENT_URI, id), null, null)
                else repeat(id, series, rule = series.rule.lines().joinToString("\n") { rule ->
                    rule.split(';').filterNot { it.startsWith("COUNT=") || it.startsWith("UNTIL=") }.joinToString(";") + ";UNTIL=" + inUtc(from - 1000, series.isAllDay)
                })
                event.id = null
                return
            }
            if (!series.isSynced) {
                leaveOut(id, series, event.occurrence ?: series.start)
                event.id = null
                return
            }
            val cancelled = ContentValues().apply {
                put(Events.ORIGINAL_INSTANCE_TIME, event.occurrence)
                put(Events.STATUS, Events.STATUS_CANCELED)
            }
            resolver.insert(ContentUris.withAppendedId(Events.CONTENT_EXCEPTION_URI, id), cancelled) ?: throw EKError("The event could not be removed.")
        } else if (resolver.delete(ContentUris.withAppendedId(Events.CONTENT_URI, id), null, null) == 0) throw EKError("The event does not exist any more.")
        event.id = null
    }

    private class Series(val start: Long, val duration: String?, val rule: String, val leftOut: String?, val isAllDay: Boolean, val isSynced: Boolean)

    private fun series(id: Long): Series =
        resolver.query(ContentUris.withAppendedId(Events.CONTENT_URI, id), arrayOf(Events.DTSTART, Events.DURATION, Events.RRULE, Events.EXDATE, Events.ALL_DAY, Events._SYNC_ID), null, null, null)
            .rows { Series(it.getLong(0), it.getString(1), it.getString(2).orEmpty(), it.getString(3), it.getInt(4) != 0, !it.isNull(5)) }.firstOrNull() ?: throw EKError("The event does not exist any more.")

    /**
     * Takes one day out of a series that no account syncs. Android finds the exceptions of a series by its sync id: without one, an exception makes the other days disappear, so the day goes on the series' own list.
     */
    private fun leaveOut(id: Long, series: Series, occurrence: Long) = repeat(id, series, leftOut = listOfNotNull(series.leftOut?.ifEmpty { null }, inUtc(occurrence, series.isAllDay)).joinToString(","))

    /** The start and the duration are written again with it: only then does Android work out the days anew. */
    private fun repeat(id: Long, series: Series, rule: String = series.rule, leftOut: String? = series.leftOut) {
        val values = ContentValues().apply {
            put(Events.DTSTART, series.start)
            put(Events.DURATION, series.duration)
            put(Events.RRULE, rule)
            put(Events.EXDATE, leftOut)
        }
        if (resolver.update(ContentUris.withAppendedId(Events.CONTENT_URI, id), values, null, null) == 0) throw EKError("The event does not exist any more.")
    }

    private fun inUtc(time: Long, isAllDay: Boolean): String =
        java.text.SimpleDateFormat(if (isAllDay) "yyyyMMdd" else "yyyyMMdd'T'HHmmss'Z'", java.util.Locale.ROOT).apply { timeZone = java.util.TimeZone.getTimeZone("UTC") }.format(Date(time))

    private val isAllowed get() = OneNativeActivity.isGranted(permissions)

    /** The provider itself takes a change of a calendar the user only reads (holidays, a shared one), and the next sync undoes it. */
    private fun checkChanges(calendar: EKCalendar) { if (!calendar.allowsContentModifications) throw EKError("That calendar may not be modified.") }

    private fun checkAccess() { if (!isAllowed) throw EKError("The app has no access to the calendar.") }

    companion object {
        private val permissions = listOf(Manifest.permission.READ_CALENDAR, Manifest.permission.WRITE_CALENDAR)

        fun authorizationStatus(@Suppress("UNUSED_PARAMETER") entityType: EKEntityType): EKAuthorizationStatus = when {
            OneNativeActivity.isGranted(permissions) -> EKAuthorizationStatus.fullAccess
            OneNativeActivity.wasAsked(permissions) -> EKAuthorizationStatus.denied
            else -> EKAuthorizationStatus.notDetermined
        }

        /** Android keeps an all-day event as midnights in UTC, Swift as days of the device's time zone. */
        private fun dayHere(utc: Long): Long = sameDay(utc, java.util.TimeZone.getTimeZone("UTC"), java.util.TimeZone.getDefault(), 0)

        private fun dayInUtc(date: Date, plusDays: Int): Long = sameDay(date.time, java.util.TimeZone.getDefault(), java.util.TimeZone.getTimeZone("UTC"), plusDays)

        private fun sameDay(time: Long, from: java.util.TimeZone, to: java.util.TimeZone, plusDays: Int): Long {
            val day = java.util.Calendar.getInstance(from).apply { timeInMillis = time }
            return java.util.Calendar.getInstance(to).apply {
                clear()
                set(day.get(java.util.Calendar.YEAR), day.get(java.util.Calendar.MONTH), day.get(java.util.Calendar.DAY_OF_MONTH) + plusDays)
            }.timeInMillis
        }

        /** The length of a repeating event: `P3600S`, `P1D`, `PT1H30M`. */
        private fun milliseconds(duration: String?): Long = Regex("(\\d+)([WDHMS])").findAll(duration.orEmpty()).sumOf { part ->
            part.groupValues[1].toLong() * when (part.groupValues[2]) { "W" -> 604_800_000L; "D" -> 86_400_000L; "H" -> 3_600_000L; "M" -> 60_000L; else -> 1000L }
        }

        private fun <T : Any> Cursor?.rows(read: (Cursor) -> T?): List<T> = this?.use { rows -> generateSequence { if (rows.moveToNext()) rows else null }.map { listOfNotNull(read(it)) }.toList().flatten() }.orEmpty()
    }
}
