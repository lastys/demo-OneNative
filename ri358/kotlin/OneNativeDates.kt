// onenative:generated-runtime
package texts

import java.util.Date

/*
 * Swift's `Calendar`, `DateComponents`, the date formatters and the date styles of `formatted(_:)` (remaining-issues 230). The text is made by ICU (`android.icu`), as Foundation's is, in the device's language.
 */

/** `TimeZone(identifier:)` and `TimeZone(abbreviation:)`: null for a zone nobody knows. */
fun timeZoneNamed(identifier: String): java.util.TimeZone? = java.util.TimeZone.getTimeZone(identifier).takeIf { it.id == identifier || identifier in setOf("UTC", "GMT", "Z") }

fun timeZoneCurrent(): java.util.TimeZone = java.util.TimeZone.getDefault()

typealias TimeZone = java.util.TimeZone

fun timeZoneOffset(seconds: Int): java.util.TimeZone = java.util.SimpleTimeZone(seconds * 1000, "GMT%s%02d:%02d".format(java.util.Locale.ROOT, if (seconds < 0) "-" else "+", Math.abs(seconds) / 3600, Math.abs(seconds) / 60 % 60))

private fun icuZone(zone: java.util.TimeZone?): android.icu.util.TimeZone {
    val used = zone ?: java.util.TimeZone.getDefault()
    return android.icu.util.TimeZone.getTimeZone(used.id).also { if (used is java.util.SimpleTimeZone) it.rawOffset = used.rawOffset }
}

/** Numbers in words. The class behind it (`RuleBasedNumberFormat`) is not in the SDK, and a message's `spellout` is. */
private fun spelledOut(locale: android.icu.util.ULocale): android.icu.text.NumberFormat = android.icu.text.MessageFormat("{0,spellout}", locale).formats[0] as android.icu.text.NumberFormat

/**
 * What iOS writes between a date and its time (remaining-issues 357, measured on iOS 26 and the same on iOS 18 but for Spanish): after a date of numbers, after one with a short month (`Nov`), after one with the month's whole
 * name, and after one that has the weekday too; a single text is for all four. ICU has other ones, and others again in each version of Android: `13 nov. 2026 à 14:30` is `13 nov. 2026, 14:30` on Android 14.
 * A language that is not here keeps what the device has.
 */
private val BETWEEN_DATE_AND_TIME = mapOf(
    "en" to listOf(", ", " 'at' ", " 'at' ", " 'at' "), "de" to listOf(", ", ", ", " 'um' ", " 'um' "), "fr" to listOf(" ", " 'à' ", " 'à' ", " 'à' "), "es" to listOf(", ", ", ", " 'a las' ", ", "),
    "it" to listOf(", ", ", ", " 'alle ore' ", " 'alle ore' "), "pt" to listOf(", ", ", ", " 'às' ", " 'às' "), "nl" to listOf(", ", ", ", " 'om' ", " 'om' "), "da" to listOf(", ", ", ", " 'kl.' ", " 'kl.' "),
    "nb" to listOf(", ", ", ", " 'kl.' ", " 'kl.' "), "sv" to listOf(" "), "fi" to listOf(" 'klo' "), "pl" to listOf(", ", " 'o' ", " 'o' ", " 'o' "), "cs" to listOf(" ", " ", " 'v' ", " 'v' "),
    "ro" to listOf(", ", ", ", " 'la' ", " 'la' "), "ru" to listOf(", ", ", ", " 'в' ", " 'в' "), "uk" to listOf(", ", ", ", " 'о' ", " 'о' "), "el" to listOf(", ", ", ", " 'στις' ", " 'στις' "), "tr" to listOf(" "),
    "hu" to listOf(" "), "ja" to listOf(" "), "ko" to listOf(" "), "zh" to listOf(" "), "id" to listOf(", ", ", ", " 'pukul' ", " 'pukul' "), "th" to listOf(" ", " ", " 'เวลา' ", " 'เวลา' "),
    "km" to listOf(", ", ", ", " 'នៅ\u200bម៉ោង' ", " 'នៅ\u200bម៉ោង' "), "hi" to listOf(", "), "ar" to listOf("، "), "he" to listOf(", ", ", ", " 'בשעה' ", " 'בשעה' "),
)

/** The units iOS writes in a short duration (`1h 30min`), a year's to a second's; `one/more` where one has a form of its own. ICU's differ: `1 Std., 30 Min.` in German. A region's own come before its language's. */
private val DURATION_UNITS = mapOf(
    "en" to "y|mo|w|d|h|m|s", "en_CA" to "y|mo|w|d|h|min|s", "de" to "J|M|W|d|h|min|s", "fr" to "a|m|sem|j|h|min|s", "fr_CA" to "a|m|sem|j|h|m|s", "es" to " a| m| sem| d| h| min| s", "es_MX" to "a|m|sem|d| h| min| s",
    "it" to " anno/ anni| mese/ mesi| sett.| g| h| min| s", "pt" to " ano/ anos| mês/ meses| sem.| dia/ dias|h|min|s", "sv" to "\u202få|\u202fm|\u202fv|\u202fd|\u202fh|\u202fm|\u202fs",
    "da" to " år|\u202fm|\u202fu|\u202fd|\u202ft.|\u202fm.|\u202fs", "nb" to "\u202få|\u202fm|\u202fu|\u202fd|\u202ft|\u202fm|\u202fs", "fi" to " v| kk| vk| pv| h| min| s", "hu" to " év| h.| hét| nap| ó| p| mp",
    "ro" to " a| l|săpt| z| h| m| s", "uk" to "р|м|т|\u202fд|\u202fг|\u202fхв|\u202fс", "ja" to "y|m|w|日|時間|分|秒", "zh_TW" to "年|月|週|天|時|分|秒", "vi" to "năm|tháng|tuần|ngày|g|ph|gi", "id" to " thn| bln| mgg| hr| j|m| dtk",
    "hi" to " वर्ष| माह| सप्ताह| दिन| घं॰| मि॰| से॰", "ar" to "سنة|شهر|أسبوع|يوم|س|د|ث",
)

/** The language's code in the two tables above: `id` and `he`, which Java may call by their old codes `in` and `iw`. */
private fun languageOf(locale: java.util.Locale): String = when (val code = locale.language) { "in" -> "id"; "iw" -> "he"; "no" -> "nb"; else -> code }

/** [date] and [time], patterns of [locale], as iOS joins them; null for a language the table does not have. [length] is the place in its row: 0 for numbers, 1 a short month, 2 a whole one, 3 with the weekday. */
private fun joinedAsOnIos(date: String, time: String, length: Int, locale: java.util.Locale): String? = BETWEEN_DATE_AND_TIME[languageOf(locale)]?.let { date + (it.getOrNull(length) ?: it[0]) + time }

/**
 * A date's pattern as iOS has it where ICU differs: the space before a Japanese or Chinese weekday (`11月13日 金曜日`), no comma after a German short one (`Fr. 13. Nov.`), a German month with its year (`11.2026`), and the
 * weekday first beside a day alone (`Friday 13`).
 */
private fun dateAsOnIos(pattern: String, locale: java.util.Locale): String = when (languageOf(locale)) {
    "ja" -> Regex("(月.*日)(?=EEEE|cccc)").replace(pattern, "$1 ")
    "zh" -> Regex("(月.*日)(?=E|c)").replace(pattern, "$1 ")
    "de" -> if (pattern == "EEEE, d.") "EEEE d." else Regex("^MM?/(yy?)$").replace(Regex("(?<!E)EEE, ").replace(pattern, "EEE "), "M.$1")
    "en" -> Regex("^d (E+)$").replace(pattern, "$1 d")
    else -> pattern
}

/**
 * The pattern of [locale] that shows the parts [skeleton] names, in the language's own order. With [digits], as Foundation's format styles make it: an hour that is asked for with minutes of two digits has the digits it is
 * asked for (`jmm` is `8:05`, `jjmm` is `08:05`), where `jm` is as the language writes it (`08:05` in German).
 */
private fun patternOf(skeleton: String, locale: java.util.Locale, digits: Boolean): String {
    val generator = android.icu.text.DateTimePatternGenerator.getInstance(locale)
    val matched = if (digits) android.icu.text.DateTimePatternGenerator.MATCH_ALL_FIELDS_LENGTH else android.icu.text.DateTimePatternGenerator.MATCH_NO_OPTIONS
    val (time, date) = skeleton.partition { it in "jJChHkKabBmsSAzZOvVXx" }
    val whole = dateAsOnIos(generator.getBestPattern(skeleton, matched), locale)
    if (time.isEmpty() || date.all { it in "EecG" }) return whole
    val length = when {
        "MMMM" in date || "LLLL" in date -> if (date.any { it in "Eec" }) 3 else 2
        "MMM" in date || "LLL" in date -> 1
        else -> 0
    }
    return joinedAsOnIos(dateAsOnIos(generator.getBestPattern(date, matched), locale), generator.getBestPattern(time, matched), length, locale) ?: whole
}

/** Swift's `DateComponents`: a part that is not known is null. */
data class DateComponents(
    var calendar: Calendar? = null, var timeZone: java.util.TimeZone? = null, var era: Int? = null, var year: Int? = null, var month: Int? = null, var day: Int? = null,
    var hour: Int? = null, var minute: Int? = null, var second: Int? = null, var nanosecond: Int? = null, var weekday: Int? = null, var weekdayOrdinal: Int? = null,
    var quarter: Int? = null, var weekOfMonth: Int? = null, var weekOfYear: Int? = null, var yearForWeekOfYear: Int? = null,
) {
    val date: Date? get() = (calendar ?: Calendar.current).date(this)

    fun value(component: Calendar.Component): Int? = when (component) {
        Calendar.Component.era -> era
        Calendar.Component.year -> year
        Calendar.Component.yearForWeekOfYear -> yearForWeekOfYear
        Calendar.Component.quarter -> quarter
        Calendar.Component.month -> month
        Calendar.Component.weekOfYear -> weekOfYear
        Calendar.Component.weekOfMonth -> weekOfMonth
        Calendar.Component.weekday -> weekday
        Calendar.Component.weekdayOrdinal -> weekdayOrdinal
        Calendar.Component.day -> day
        Calendar.Component.hour -> hour
        Calendar.Component.minute -> minute
        Calendar.Component.second -> second
        Calendar.Component.nanosecond -> nanosecond
    }

    internal fun with(component: Calendar.Component, value: Int): DateComponents = when (component) {
        Calendar.Component.era -> copy(era = value)
        Calendar.Component.year -> copy(year = value)
        Calendar.Component.yearForWeekOfYear -> copy(yearForWeekOfYear = value)
        Calendar.Component.quarter -> copy(quarter = value)
        Calendar.Component.month -> copy(month = value)
        Calendar.Component.weekOfYear -> copy(weekOfYear = value)
        Calendar.Component.weekOfMonth -> copy(weekOfMonth = value)
        Calendar.Component.weekday -> copy(weekday = value)
        Calendar.Component.weekdayOrdinal -> copy(weekdayOrdinal = value)
        Calendar.Component.day -> copy(day = value)
        Calendar.Component.hour -> copy(hour = value)
        Calendar.Component.minute -> copy(minute = value)
        Calendar.Component.second -> copy(second = value)
        Calendar.Component.nanosecond -> copy(nanosecond = value)
    }
}

/** Swift's `DateInterval`. */
data class DateInterval(val start: Date, val end: Date) {
    val duration: Double get() = (end.time - start.time) / 1000.0
    fun contains(date: Date): Boolean = date.time in start.time..end.time
}

/** Swift's `Calendar`: date arithmetic in the Gregorian calendar, the device's language and time zone unless another is set. */
class Calendar(val identifier: Identifier = Identifier.gregorian) {
    enum class Component { era, year, yearForWeekOfYear, quarter, month, weekOfYear, weekOfMonth, weekday, weekdayOrdinal, day, hour, minute, second, nanosecond }

    enum class Identifier { gregorian, iso8601 }

    var locale: java.util.Locale? = null
    var timeZone: java.util.TimeZone? = null
    var firstWeekday: Int = if (identifier == Identifier.iso8601) 2 else java.util.Calendar.getInstance().firstDayOfWeek
    var minimumDaysInFirstWeek: Int = if (identifier == Identifier.iso8601) 4 else java.util.Calendar.getInstance().minimalDaysInFirstWeek

    private fun at(date: Date): java.util.Calendar = java.util.GregorianCalendar(timeZone ?: java.util.TimeZone.getDefault(), locale ?: java.util.Locale.getDefault()).also {
        it.firstDayOfWeek = firstWeekday
        it.minimalDaysInFirstWeek = minimumDaysInFirstWeek
        it.time = date
    }

    private fun field(component: Component): Int = when (component) {
        Component.era -> java.util.Calendar.ERA
        Component.year, Component.yearForWeekOfYear -> java.util.Calendar.YEAR
        Component.quarter, Component.month -> java.util.Calendar.MONTH
        Component.weekOfYear -> java.util.Calendar.WEEK_OF_YEAR
        Component.weekOfMonth -> java.util.Calendar.WEEK_OF_MONTH
        Component.weekday -> java.util.Calendar.DAY_OF_WEEK
        Component.weekdayOrdinal -> java.util.Calendar.DAY_OF_WEEK_IN_MONTH
        Component.day -> java.util.Calendar.DAY_OF_MONTH
        Component.hour -> java.util.Calendar.HOUR_OF_DAY
        Component.minute -> java.util.Calendar.MINUTE
        Component.second -> java.util.Calendar.SECOND
        Component.nanosecond -> java.util.Calendar.MILLISECOND
    }

    private fun added(date: Date, component: Component, value: Int): Date = at(date).also {
        when (component) {
            Component.quarter -> it.add(java.util.Calendar.MONTH, value * 3)
            Component.nanosecond -> it.timeInMillis += value / 1_000_000
            Component.weekday, Component.weekdayOrdinal -> it.add(java.util.Calendar.DAY_OF_MONTH, if (component == Component.weekday) value else value * 7)
            else -> it.add(field(component), value)
        }
    }.time

    fun date(byAdding: Component, value: Int, to: Date, wrappingComponents: Boolean = false): Date? =
        if (wrappingComponents) at(to).also { it.roll(field(byAdding), value) }.time else added(to, byAdding, value)

    fun date(byAdding: DateComponents, to: Date): Date? = Component.entries.fold(to) { date, component -> byAdding.value(component)?.let { added(date, component, it) } ?: date }

    fun date(bySettingHour: Int, minute: Int, second: Int, of: Date): Date? = at(of).also {
        it.set(java.util.Calendar.HOUR_OF_DAY, bySettingHour)
        it.set(java.util.Calendar.MINUTE, minute)
        it.set(java.util.Calendar.SECOND, second)
        it.set(java.util.Calendar.MILLISECOND, 0)
    }.time

    /** The date of [from]: a part it does not have is the first one (1 January, midnight). */
    fun date(from: DateComponents): Date? {
        val made = at(Date(0))
        from.timeZone?.let { made.timeZone = it }
        made.clear()
        made.set(from.year ?: from.yearForWeekOfYear ?: 1, (from.month ?: 1) - 1, from.day ?: 1, from.hour ?: 0, from.minute ?: 0, from.second ?: 0)
        if (from.month == null && from.weekOfYear != null) {
            made.set(java.util.Calendar.WEEK_OF_YEAR, from.weekOfYear!!)
            made.set(java.util.Calendar.DAY_OF_WEEK, from.weekday ?: firstWeekday)
        } else if (from.day == null && from.weekday != null) {
            made.set(java.util.Calendar.DAY_OF_WEEK, from.weekday!!)
            made.set(java.util.Calendar.DAY_OF_WEEK_IN_MONTH, from.weekdayOrdinal ?: 1)
        }
        from.nanosecond?.let { made.set(java.util.Calendar.MILLISECOND, it / 1_000_000) }
        return made.time
    }

    /** Months and quarters are counted from 1. */
    fun component(component: Component, from: Date): Int {
        val value = at(from).get(field(component))
        return when (component) {
            Component.month -> value + 1
            Component.quarter -> value / 3 + 1
            Component.nanosecond -> value * 1_000_000
            Component.yearForWeekOfYear -> at(from).weekYear
            else -> value
        }
    }

    fun dateComponents(components: Collection<Component>, from: Date): DateComponents = components.fold(DateComponents()) { made, component -> made.with(component, component(component, from)) }

    /** The time between two dates in [components]: each holds what is left after the larger ones, and all are below 0 when [to] is before [from]. */
    fun dateComponents(components: Collection<Component>, from: Date, to: Date): DateComponents {
        var made = DateComponents()
        var start = from
        val sign = if (to.before(from)) -1 else 1
        for (component in listOf(Component.era, Component.year, Component.quarter, Component.month, Component.weekOfYear, Component.weekOfMonth, Component.day, Component.hour, Component.minute, Component.second, Component.nanosecond)) {
            if (component !in components) continue
            if (component == Component.era) { made = made.with(component, 0); continue }
            if (component == Component.nanosecond) { made = made.with(component, ((to.time - start.time) * 1_000_000).toInt()); continue }
            val longest = when (component) {
                Component.year -> 366 * 86_400_000L
                Component.quarter -> 92 * 86_400_000L
                Component.month -> 31 * 86_400_000L
                Component.weekOfYear, Component.weekOfMonth -> 7 * 86_400_000L
                Component.day -> 86_400_000L
                Component.hour -> 3_600_000L
                Component.minute -> 60_000L
                else -> 1_000L
            }
            fun passed(count: Int): Boolean = added(start, component, sign * count).let { if (sign > 0) it.after(to) else it.before(to) }
            var count = (Math.abs(to.time - start.time) / longest).toInt()
            while (count > 0 && passed(count)) count--
            while (!passed(count + 1)) count++
            made = made.with(component, sign * count)
            start = added(start, component, sign * count)
        }
        return made
    }

    fun startOfDay(`for`: Date): Date = startOf(Component.day, `for`)

    private fun startOf(component: Component, date: Date): Date = at(date).also {
        fun first(vararg fields: Int) = fields.forEach { field -> it.set(field, it.getActualMinimum(field)) }
        it.set(java.util.Calendar.MILLISECOND, 0)
        if (component == Component.second) return@also
        it.set(java.util.Calendar.SECOND, 0)
        if (component == Component.minute) return@also
        it.set(java.util.Calendar.MINUTE, 0)
        if (component == Component.hour) return@also
        first(java.util.Calendar.HOUR_OF_DAY)
        when (component) {
            Component.weekOfYear, Component.weekOfMonth -> it.add(java.util.Calendar.DAY_OF_MONTH, -((it.get(java.util.Calendar.DAY_OF_WEEK) - firstWeekday + 7) % 7))
            Component.month -> first(java.util.Calendar.DAY_OF_MONTH)
            Component.quarter -> { first(java.util.Calendar.DAY_OF_MONTH); it.add(java.util.Calendar.MONTH, -(it.get(java.util.Calendar.MONTH) % 3)) }
            Component.year -> first(java.util.Calendar.DAY_OF_YEAR)
            else -> Unit
        }
    }.time

    fun dateInterval(of: Component, `for`: Date): DateInterval? = startOf(of, `for`).let { DateInterval(it, added(it, of, 1)) }

    fun isDate(date: Date, equalTo: Date, toGranularity: Component): Boolean = startOf(toGranularity, date) == startOf(toGranularity, equalTo)
    fun isDate(date: Date, inSameDayAs: Date): Boolean = startOfDay(date) == startOfDay(inSameDayAs)
    fun isDateInToday(date: Date): Boolean = isDate(date, Date())
    fun isDateInYesterday(date: Date): Boolean = isDate(date, added(Date(), Component.day, -1))
    fun isDateInTomorrow(date: Date): Boolean = isDate(date, added(Date(), Component.day, 1))
    fun isDateInWeekend(date: Date): Boolean = component(Component.weekday, date).let { it == 1 || it == 7 }

    private fun names(pattern: String, field: Int, count: Int): List<String> {
        val format = android.icu.text.SimpleDateFormat(pattern, locale ?: java.util.Locale.getDefault())
        return (0 until count).map { index -> format.format(java.util.GregorianCalendar(2023, 0, 1).also { it.add(field, index) }.time) }   // 1 January 2023 is a Sunday
    }

    val weekdaySymbols: List<String> get() = names("EEEE", java.util.Calendar.DAY_OF_MONTH, 7)
    val shortWeekdaySymbols: List<String> get() = names("EEE", java.util.Calendar.DAY_OF_MONTH, 7)
    val veryShortWeekdaySymbols: List<String> get() = names("EEEEE", java.util.Calendar.DAY_OF_MONTH, 7)
    val monthSymbols: List<String> get() = names("MMMM", java.util.Calendar.MONTH, 12)
    val shortMonthSymbols: List<String> get() = names("MMM", java.util.Calendar.MONTH, 12)

    companion object {
        /** A new one each time: Swift copies a calendar, so a change of one is not seen by the others. */
        val current: Calendar get() = Calendar()
        val autoupdatingCurrent: Calendar get() = Calendar()
    }
}

/**
 * Swift's `DateFormatter`: its styles, or [dateFormat], a Unicode date pattern (`yyyy-MM-dd HH:mm:ss`). With neither, the text is empty. A text that has more or less than the pattern is no date.
 */
open class DateFormatter {
    enum class Style { none, short, medium, long, full }

    open var dateStyle = Style.none
        set(value) { field = value; pattern = null }
    open var timeStyle = Style.none
        set(value) { field = value; pattern = null }
    open var locale: java.util.Locale = java.util.Locale.getDefault()
    open var timeZone: java.util.TimeZone? = java.util.TimeZone.getDefault()
    open var calendar: Calendar? = null
    open var isLenient: Boolean = false
    open var doesRelativeDateFormatting: Boolean = false
    open var amSymbol: String? = null
    open var pmSymbol: String? = null
    private var pattern: String? = null

    open var dateFormat: String
        get() = pattern ?: (styled() as? android.icu.text.SimpleDateFormat)?.toPattern().orEmpty()
        set(value) { pattern = value }

    /** The pattern of the language that shows the parts [template] names, in the language's own order. */
    open fun setLocalizedDateFormatFromTemplate(template: String) {
        pattern = patternOf(template, locale, digits = false)
    }

    private fun icu(style: Style): Int = when (style) {
        Style.none -> android.icu.text.DateFormat.NONE
        Style.short -> android.icu.text.DateFormat.SHORT
        Style.medium -> android.icu.text.DateFormat.MEDIUM
        Style.long -> android.icu.text.DateFormat.LONG
        Style.full -> android.icu.text.DateFormat.FULL
    }

    private fun styled(): android.icu.text.DateFormat? = when {
        dateStyle == Style.none && timeStyle == Style.none -> null
        timeStyle == Style.none -> android.icu.text.DateFormat.getDateInstance(icu(dateStyle), locale).also { if (it is android.icu.text.SimpleDateFormat) it.applyPattern(dateAsOnIos(it.toPattern(), locale)) }
        dateStyle == Style.none -> android.icu.text.DateFormat.getTimeInstance(icu(timeStyle), locale)
        else -> android.icu.text.DateFormat.getDateTimeInstance(icu(dateStyle), icu(timeStyle), locale).also { both ->
            val (date, time) = listOf(android.icu.text.DateFormat.getDateInstance(icu(dateStyle), locale), android.icu.text.DateFormat.getTimeInstance(icu(timeStyle), locale)).map { (it as? android.icu.text.SimpleDateFormat)?.toPattern() }
            if (both !is android.icu.text.SimpleDateFormat || date == null || time == null) return@also
            both.applyPattern(joinedAsOnIos(dateAsOnIos(date, locale), time, dateStyle.ordinal - 1, locale) ?: dateAsOnIos(both.toPattern(), locale))
        }
    }

    private fun formatter(): android.icu.text.DateFormat? = (pattern?.let { android.icu.text.SimpleDateFormat(it, locale) } ?: styled())?.also {
        it.timeZone = icuZone(timeZone)
        it.isLenient = isLenient
        if (it is android.icu.text.SimpleDateFormat && (amSymbol != null || pmSymbol != null)) {
            val symbols = it.dateFormatSymbols
            symbols.amPmStrings = arrayOf(amSymbol ?: symbols.amPmStrings[0], pmSymbol ?: symbols.amPmStrings[1])
            it.dateFormatSymbols = symbols
        }
    }

    open fun string(from: Date): String {
        if (doesRelativeDateFormatting && pattern == null && dateStyle != Style.none) {
            val days = Calendar.current.let { it.dateComponents(listOf(Calendar.Component.day), it.startOfDay(Date()), it.startOfDay(from)).day ?: 0 }
            val name = namedOffset(android.icu.text.RelativeDateTimeFormatter.getInstance(locale), android.icu.text.RelativeDateTimeFormatter.AbsoluteUnit.DAY, days)
            if (name != null) {
                val day = name.replaceFirstChar { it.titlecase(locale) }
                if (timeStyle == Style.none) return day
                val time = DateFormatter().also { it.timeStyle = timeStyle; it.locale = locale; it.timeZone = timeZone }.string(from)
                return "$day, $time"
            }
        }
        return formatter()?.format(from).orEmpty()
    }

    /** Null when [from] does not match the format, as Swift's `date(from:)` does. */
    open fun date(from: String): Date? {
        val position = java.text.ParsePosition(0)
        return formatter()?.parse(from, position)?.takeIf { position.index == from.length }
    }

    companion object {
        fun localizedString(from: Date, dateStyle: Style, timeStyle: Style): String = DateFormatter().also { it.dateStyle = dateStyle; it.timeStyle = timeStyle }.string(from)
    }
}

/** Swift's `ISO8601DateFormatter`. It reads only a text that has exactly the parts it was asked for, as Swift's does. */
class ISO8601DateFormatter {
    enum class Options {
        withYear, withMonth, withWeekOfYear, withDay, withTime, withTimeZone, withSpaceBetweenDateAndTime, withDashSeparatorInDate, withColonSeparatorInTime, withColonSeparatorInTimeZone, withFractionalSeconds,
        withFullDate, withFullTime, withInternetDateTime,
    }

    var formatOptions: List<Options> = listOf(Options.withInternetDateTime)
    var timeZone: java.util.TimeZone? = java.util.TimeZone.getTimeZone("GMT")

    private fun parts(): Set<Options> = formatOptions.flatMap {
        when (it) {
            Options.withFullDate -> DATE
            Options.withFullTime -> TIME
            Options.withInternetDateTime -> DATE + TIME
            else -> listOf(it)
        }
    }.toSet()

    private fun pattern(): String {
        val parts = parts()
        val date = listOfNotNull("yyyy".takeIf { Options.withYear in parts }, "MM".takeIf { Options.withMonth in parts }, "'W'ww".takeIf { Options.withWeekOfYear in parts }, "dd".takeIf { Options.withDay in parts })
            .joinToString(if (Options.withDashSeparatorInDate in parts) "-" else "")
        val time = if (Options.withTime in parts) (if (Options.withColonSeparatorInTime in parts) "HH:mm:ss" else "HHmmss") + (if (Options.withFractionalSeconds in parts) ".SSS" else "") else ""
        val between = if (date.isEmpty() || time.isEmpty()) "" else if (Options.withSpaceBetweenDateAndTime in parts) " " else "'T'"
        return date + between + time + if (Options.withTimeZone in parts) (if (Options.withColonSeparatorInTimeZone in parts) "XXX" else "XX") else ""
    }

    private fun formatter() = android.icu.text.SimpleDateFormat(pattern(), java.util.Locale.ROOT).also {
        it.timeZone = icuZone(timeZone)
        it.isLenient = false
    }

    fun string(from: Date): String = formatter().format(from)

    fun date(from: String): Date? {
        val position = java.text.ParsePosition(0)
        val date = formatter().parse(from, position) ?: return null
        val time = Options.withTime in parts()
        return date.takeIf { position.index == from.length || !time && position.index > 0 }
    }

    companion object {
        private val DATE = listOf(Options.withYear, Options.withMonth, Options.withDay, Options.withDashSeparatorInDate)
        private val TIME = listOf(Options.withTime, Options.withTimeZone, Options.withColonSeparatorInTime, Options.withColonSeparatorInTimeZone)
    }
}

/** `yesterday`, `tomorrow`, `last week`: null when the language has no word for it. */
private fun namedOffset(formatter: android.icu.text.RelativeDateTimeFormatter, unit: android.icu.text.RelativeDateTimeFormatter.AbsoluteUnit, offset: Int): String? {
    val direction = when (offset) {
        -2 -> android.icu.text.RelativeDateTimeFormatter.Direction.LAST_2
        -1 -> android.icu.text.RelativeDateTimeFormatter.Direction.LAST
        0 -> android.icu.text.RelativeDateTimeFormatter.Direction.THIS
        1 -> android.icu.text.RelativeDateTimeFormatter.Direction.NEXT
        2 -> android.icu.text.RelativeDateTimeFormatter.Direction.NEXT_2
        else -> return null
    }
    return formatter.format(direction, unit)?.takeIf { it.isNotEmpty() }
}

private fun relativeText(component: Calendar.Component, offset: Int, named: Boolean, width: RelativeDateTimeFormatter.UnitsStyle, language: java.util.Locale?): String {
    val locale = android.icu.util.ULocale.forLocale(language ?: java.util.Locale.getDefault())
    val style = when (width) {
        RelativeDateTimeFormatter.UnitsStyle.short -> android.icu.text.RelativeDateTimeFormatter.Style.SHORT
        RelativeDateTimeFormatter.UnitsStyle.abbreviated -> android.icu.text.RelativeDateTimeFormatter.Style.NARROW
        else -> android.icu.text.RelativeDateTimeFormatter.Style.LONG
    }
    val numbers = if (width == RelativeDateTimeFormatter.UnitsStyle.spellOut) spelledOut(locale) else null
    val formatter = android.icu.text.RelativeDateTimeFormatter.getInstance(locale, numbers, style, android.icu.text.DisplayContext.CAPITALIZATION_NONE)
    val (absolute, unit) = when (component) {
        Calendar.Component.year -> android.icu.text.RelativeDateTimeFormatter.AbsoluteUnit.YEAR to android.icu.text.RelativeDateTimeFormatter.RelativeUnit.YEARS
        Calendar.Component.month -> android.icu.text.RelativeDateTimeFormatter.AbsoluteUnit.MONTH to android.icu.text.RelativeDateTimeFormatter.RelativeUnit.MONTHS
        Calendar.Component.weekOfYear, Calendar.Component.weekOfMonth -> android.icu.text.RelativeDateTimeFormatter.AbsoluteUnit.WEEK to android.icu.text.RelativeDateTimeFormatter.RelativeUnit.WEEKS
        Calendar.Component.day -> android.icu.text.RelativeDateTimeFormatter.AbsoluteUnit.DAY to android.icu.text.RelativeDateTimeFormatter.RelativeUnit.DAYS
        Calendar.Component.hour -> null to android.icu.text.RelativeDateTimeFormatter.RelativeUnit.HOURS
        Calendar.Component.minute -> null to android.icu.text.RelativeDateTimeFormatter.RelativeUnit.MINUTES
        else -> null to android.icu.text.RelativeDateTimeFormatter.RelativeUnit.SECONDS
    }
    if (named) {
        if (component == Calendar.Component.second && offset == 0) return formatter.format(android.icu.text.RelativeDateTimeFormatter.Direction.PLAIN, android.icu.text.RelativeDateTimeFormatter.AbsoluteUnit.NOW)
        if (absolute != null) namedOffset(formatter, absolute, offset)?.let {
            // French iOS has a shorter word here: `l’an dernier`, `l’an prochain`
            return if (locale.language == "fr" && component == Calendar.Component.year && style != android.icu.text.RelativeDateTimeFormatter.Style.LONG) it.replace("année dernière", "an dernier").replace("année prochaine", "an prochain") else it
        }
    }
    return formatter.format(Math.abs(offset).toDouble(), if (offset < 0) android.icu.text.RelativeDateTimeFormatter.Direction.LAST else android.icu.text.RelativeDateTimeFormatter.Direction.NEXT, unit)
}

private val RELATIVE_PARTS = listOf(Calendar.Component.year, Calendar.Component.month, Calendar.Component.weekOfYear, Calendar.Component.day, Calendar.Component.hour, Calendar.Component.minute, Calendar.Component.second)

private fun largest(parts: DateComponents): Pair<Calendar.Component, Int> =
    RELATIVE_PARTS.firstNotNullOfOrNull { part -> parts.value(part)?.takeIf { it != 0 }?.let { part to it } } ?: (Calendar.Component.second to 0)

/** Swift's `RelativeDateTimeFormatter`: the largest whole unit between two dates. */
class RelativeDateTimeFormatter {
    enum class UnitsStyle { full, spellOut, short, abbreviated }

    enum class DateTimeStyle { numeric, named }

    var unitsStyle = UnitsStyle.full
    var dateTimeStyle = DateTimeStyle.numeric
    var locale: java.util.Locale? = null
    var calendar: Calendar? = null

    fun localizedString(`for`: Date, relativeTo: Date): String = localizedString((calendar ?: Calendar.current).dateComponents(RELATIVE_PARTS, relativeTo, `for`))

    fun localizedString(from: DateComponents): String = largest(from.copy(weekOfYear = from.weekOfYear ?: from.weekOfMonth)).let { (part, offset) -> relativeText(part, offset, dateTimeStyle == DateTimeStyle.named, unitsStyle, locale) }

    fun localizedString(fromTimeInterval: Double): String = Date().let { now -> localizedString(Date(now.time + Math.round(fromTimeInterval * 1000)), now) }

    fun string(`for`: Date): String = localizedString(`for`, Date())
}

/** Swift's `DateComponentsFormatter`: a duration in the units asked for. */
class DateComponentsFormatter {
    enum class UnitsStyle { positional, abbreviated, short, full, spellOut, brief }

    enum class ZeroFormattingBehavior { default, dropLeading, dropMiddle, dropTrailing, dropAll, pad }

    var allowedUnits: List<Calendar.Component> = emptyList()
    var unitsStyle = UnitsStyle.positional
    var zeroFormattingBehavior: List<ZeroFormattingBehavior> = listOf(ZeroFormattingBehavior.default)
    var maximumUnitCount = 0
    var collapsesLargestUnit = false
    var calendar: Calendar? = null

    fun string(from: Double): String? = Date(0).let { start -> string(start, Date(Math.round(from * 1000))) }

    fun string(from: Date, to: Date): String? {
        val units = allowedUnits.ifEmpty { listOf(Calendar.Component.year, Calendar.Component.month, Calendar.Component.weekOfMonth, Calendar.Component.day, Calendar.Component.hour, Calendar.Component.minute, Calendar.Component.second) }
        return text((calendar ?: Calendar.current).dateComponents(units, from, to))
    }

    /** The time the components add up to, in the allowed units: 125 seconds are `02:05`. Null when none is set. */
    fun string(from: DateComponents): String? {
        if (Calendar.Component.entries.none { from.value(it) != null }) return null
        val start = Date(0)
        return string(start, (calendar ?: Calendar.current).date(from, start) ?: return null)
    }

    private fun text(from: DateComponents): String? {
        val order = listOf(Calendar.Component.year, Calendar.Component.month, Calendar.Component.weekOfYear, Calendar.Component.weekOfMonth, Calendar.Component.day, Calendar.Component.hour, Calendar.Component.minute, Calendar.Component.second)
        val all = order.filter { allowedUnits.isEmpty() || it in allowedUnits }.mapNotNull { unit -> from.value(unit)?.let { unit to it } }
        if (all.isEmpty()) return null
        val positional = unitsStyle == UnitsStyle.positional
        val rules = zeroFormattingBehavior.flatMap {
            when (it) {
                ZeroFormattingBehavior.default -> if (positional) listOf(ZeroFormattingBehavior.dropLeading) else ALL_ZEROS
                ZeroFormattingBehavior.dropAll -> ALL_ZEROS
                else -> listOf(it)
            }
        }
        val (first, last) = all.indexOfFirst { it.second != 0 } to all.indexOfLast { it.second != 0 }
        var shown = all.filterIndexed { index, part ->
            part.second != 0 || !(first < 0 && rules.any { it in ALL_ZEROS } || index < first && ZeroFormattingBehavior.dropLeading in rules
                || index in (first + 1) until last && ZeroFormattingBehavior.dropMiddle in rules || first >= 0 && index > last && ZeroFormattingBehavior.dropTrailing in rules)
        }.ifEmpty { listOf(all.last()) }
        if (maximumUnitCount > 0) shown = shown.take(maximumUnitCount)
        val locale = java.util.Locale.getDefault()
        if (positional) {
            val padded = ZeroFormattingBehavior.pad in zeroFormattingBehavior
            return shown.mapIndexed { index, (_, value) -> if (index > 0 || padded) "%02d".format(locale, if (index > 0) Math.abs(value) else value) else "%d".format(locale, value) }.joinToString(":")
        }
        val language = languageOf(locale)
        val number = android.icu.text.NumberFormat.getInstance(locale)
        if (unitsStyle == UnitsStyle.abbreviated) (DURATION_UNITS[language + "_" + locale.country] ?: DURATION_UNITS[language])?.let { row ->
            val units = row.split("|")
            return shown.joinToString(when (language) { "ja", "zh" -> ""; "nb" -> ", "; else -> " " }) { (unit, value) -> number.format(value) + units[placeOf(unit)].split("/").let { if (Math.abs(value) == 1) it.first() else it.last() } }
        }
        val width = when (unitsStyle) {
            UnitsStyle.abbreviated -> android.icu.text.MeasureFormat.FormatWidth.NARROW
            UnitsStyle.short, UnitsStyle.brief -> android.icu.text.MeasureFormat.FormatWidth.SHORT
            else -> android.icu.text.MeasureFormat.FormatWidth.WIDE
        }
        val format = android.icu.text.MeasureFormat.getInstance(locale, width)
        val measures = shown.map { (unit, value) -> android.icu.util.Measure(value, measured(unit)) }
        // iOS has no space between a number and its Japanese or Chinese unit, no full stop after the French short month, and `und` between two German whole words
        fun written(of: List<android.icu.util.Measure>): String = format.formatMeasures(*of.toTypedArray()).let {
            when (language) {
                "ja" -> Regex("""(?<=\d)[ \u00a0](?=\D)""").replace(it, "")
                "zh" -> Regex("""[ \u00a0]""").replace(it, "")
                "fr" -> if (width == android.icu.text.MeasureFormat.FormatWidth.WIDE) it else Regex("""(?<=[\s\u00a0\u202f])m\.""").replace(it, "m")
                else -> it
            }
        }
        if (unitsStyle == UnitsStyle.brief) return measures.joinToString(if (language == "ja" || language == "zh") "" else " ") { one -> written(listOf(one)).let { if (language in BRIEF_WITHOUT_SPACE) it.replace(" ", "") else it } }
        val text = if (language == "de" && measures.size == 2 && width == android.icu.text.MeasureFormat.FormatWidth.WIDE) measures.joinToString(" und ") { written(listOf(it)) } else written(measures)
        if (unitsStyle != UnitsStyle.spellOut) return text
        val words = spelledOut(android.icu.util.ULocale.forLocale(locale))
        return shown.fold(text to 0) { (written, from), (_, value) ->
            val digits = number.format(value)
            val at = written.indexOf(digits, from)
            if (at < 0) written to from else words.format(value.toLong()).let { written.replaceRange(at, at + digits.length, it) to at + it.length }
        }.first
    }

    private fun measured(unit: Calendar.Component): android.icu.util.MeasureUnit = when (unit) {
        Calendar.Component.year -> android.icu.util.MeasureUnit.YEAR
        Calendar.Component.month -> android.icu.util.MeasureUnit.MONTH
        Calendar.Component.weekOfYear, Calendar.Component.weekOfMonth -> android.icu.util.MeasureUnit.WEEK
        Calendar.Component.day -> android.icu.util.MeasureUnit.DAY
        Calendar.Component.hour -> android.icu.util.MeasureUnit.HOUR
        Calendar.Component.minute -> android.icu.util.MeasureUnit.MINUTE
        else -> android.icu.util.MeasureUnit.SECOND
    }

    /** The unit's place in a row of [DURATION_UNITS]. */
    private fun placeOf(unit: Calendar.Component): Int = when (unit) {
        Calendar.Component.year -> 0
        Calendar.Component.month -> 1
        Calendar.Component.weekOfYear, Calendar.Component.weekOfMonth -> 2
        Calendar.Component.day -> 3
        Calendar.Component.hour -> 4
        Calendar.Component.minute -> 5
        else -> 6
    }

    companion object {
        /** The languages whose brief durations iOS writes without the space before the unit: `1hr 30min`, but `1 h 30 min` in French. */
        private val BRIEF_WITHOUT_SPACE = setOf("en", "de", "pt", "pl", "vi", "th", "ar")
        private val ALL_ZEROS = listOf(ZeroFormattingBehavior.dropLeading, ZeroFormattingBehavior.dropMiddle, ZeroFormattingBehavior.dropTrailing)
    }
}

/** A date style of Swift's `formatted(_:)`: the parts of the date to show, in the language's own order, or the time since the date. Each call gives a new style. */
class OneNativeDateStyle private constructor(private val parts: Map<Char, String>, private val language: java.util.Locale?, private val zone: java.util.TimeZone?, private val relative: Pair<Boolean, RelativeDateTimeFormatter.UnitsStyle>?,
    private val iso: Boolean = false) {
    /** Shows the part whose Unicode pattern letters are [letters]: `MMM` is `Nov`, `MMMM` is `November`. */
    fun show(letters: String): OneNativeDateStyle = OneNativeDateStyle(parts + ((if (letters.first() == 'J') 'j' else letters.first()) to letters), language, zone, relative)

    fun locale(value: java.util.Locale): OneNativeDateStyle = OneNativeDateStyle(parts, value, zone, relative)
    fun timeZone(value: java.util.TimeZone?): OneNativeDateStyle = OneNativeDateStyle(parts, language, value, relative)

    fun text(date: Date): String {
        val locale = language ?: java.util.Locale.getDefault()
        if (iso) return ISO8601DateFormatter().string(date)
        relative?.let { (named, width) -> return sinceText(date, Date(), named, width, language) }
        val skeleton = parts.values.joinToString("").ifEmpty { "yMdjmm" }
        return written(date, skeleton, locale, digits = true)
    }

    private fun written(date: Date, skeleton: String, locale: java.util.Locale, digits: Boolean): String =
        android.icu.text.SimpleDateFormat(patternOf(skeleton, locale, digits), locale).also { it.timeZone = icuZone(zone) }.format(date)

    /**
     * The time from [from] to [to], as Swift's `.interval` style and `(a..<b).formatted(date:time:)` write it (remaining-issues 245): ICU's interval format of the same parts, which leaves out what both
     * dates share (`13 – 15 Nov 2026`).
     */
    fun interval(from: Date, to: Date): String {
        val locale = language ?: java.util.Locale.getDefault()
        val skeleton = parts.values.joinToString("").ifEmpty { "yMdjmm" }
        val format = android.icu.text.DateIntervalFormat.getInstance(skeleton, locale).also { it.timeZone = icuZone(zone) }
        // two days with their times: each is written whole, a date and its time joined as iOS joins them, and the hour as the language writes it
        if (skeleton.any { it in "jJ" } && skeleton.any { it in "yMd" } && !Calendar().also { it.timeZone = zone }.isDate(from, to))
            return format.dateIntervalInfo.fallbackIntervalPattern.replace("{0}", written(from, skeleton, locale, digits = false)).replace("{1}", written(to, skeleton, locale, digits = false))
        return format.format(android.icu.util.DateInterval(from.time, to.time))
    }

    companion object {
        fun parts(): OneNativeDateStyle = OneNativeDateStyle(emptyMap(), null, null, null)

        /** `.iso8601`: `2026-11-13T14:30:45Z`. */
        fun iso8601(): OneNativeDateStyle = OneNativeDateStyle(emptyMap(), null, null, null, iso = true)

        /** `.relative(presentation:unitsStyle:)`. */
        fun relative(named: Boolean, width: RelativeDateTimeFormatter.UnitsStyle): OneNativeDateStyle = OneNativeDateStyle(emptyMap(), null, null, named to width)

        /**
         * The time from [now] to [date], as Swift's relative style counts it: hours, minutes and seconds are rounded; from a day on, the days, weeks, months and years the calendar changed in between are counted
         * (11 pm yesterday is `2 days ago` once 24 hours have passed).
         */
        internal fun sinceText(date: Date, now: Date, named: Boolean, width: RelativeDateTimeFormatter.UnitsStyle, language: java.util.Locale?): String {
            val seconds = Math.round((date.time - now.time) / 1000.0)
            val sign = if (seconds < 0) -1 else 1
            fun whole(unit: Long): Int = (sign * ((Math.abs(seconds) + unit / 2) / unit)).toInt()
            val (part, offset) = when {
                Math.abs(seconds) < 60 -> Calendar.Component.second to seconds.toInt()
                Math.abs(seconds) < 3570 -> Calendar.Component.minute to whole(60)
                Math.abs(seconds) < 84600 -> Calendar.Component.hour to whole(3600)
                Math.abs(seconds) < 86400 -> Calendar.Component.day to sign
                else -> {
                    val calendar = Calendar.current
                    val (unit, _) = largest(calendar.dateComponents(RELATIVE_PARTS, now, date))
                    val interval = calendar.dateInterval(unit, now)!!
                    largest(calendar.dateComponents(RELATIVE_PARTS.filter { it <= unit }, if (sign > 0) interval.start else Date(interval.end.time - 1), date))
                }
            }
            return relativeText(part, offset, named, width, language)
        }
    }
}

fun Date.formatted(style: OneNativeDateStyle): String = style.text(this)

/**
 * Swift's `.verbatim(_:locale:timeZone:calendar:)` (remaining-issues 245): the date written with a fixed Unicode pattern (`yyyy-MM-dd`), not in the language's own order. Without a locale the names
 * and digits are those of `en_US_POSIX`, as on iOS.
 */
class OneNativeVerbatimStyle(private val pattern: String, private val zone: java.util.TimeZone?, private val language: java.util.Locale? = null) {
    fun text(date: Date): String {
        val locale = language ?: java.util.Locale.forLanguageTag("en-US-u-va-posix")
        return android.icu.text.SimpleDateFormat(pattern, locale).also { it.timeZone = icuZone(zone) }.format(date)
    }
}

fun Date.formatted(style: OneNativeVerbatimStyle): String = style.text(this)

/** The numeric date and the time, as Swift's `formatted()` without a style writes it. */
fun Date.formatted(): String = OneNativeDateStyle.parts().text(this)

@Suppress("FunctionName")
fun Date.ISO8601Format(): String = OneNativeDateStyle.iso8601().text(this)
