import java.io.File
import java.util.Date
import java.util.Locale

// OneNative remaining-issues 357: what the converted app's date formatters write, in the lines probe.swift prints, for each language of languages.txt.
private fun shown(text: String) = buildString { var i = 0; while (i < text.length) { val c = text.codePointAt(i); if (c in 32..126) append(c.toChar()) else append("\\u{" + c.toString(16) + "}"); i += Character.charCount(c) } }

private val SKELETONS = listOf("MMMd", "MMMMd", "yMMMd", "yMMMMd", "yMMMMEEEEd", "yMd", "Md", "yMMMM", "MMMEd", "EEEEMMMMd", "jm", "jms", "j", "Hm", "hm", "HHmm", "yMMMdjm", "yMdjm", "yMMMMdjm", "yMMMMEEEEdjm", "MMMdHm", "Ejm", "EEEEjm", "MMMEdjm")
private val PARTS = listOf("j", "j m", "j m s", "m s", "m", "jj mm", "J m", "JJ mm", "j mm", "jj", "jj m", "JJ mm ss", "j m z", "y", "MMMM y", "MMM y", "M y", "M yy", "MMM", "MMMM", "M", "MM", "d", "dd",
    "d MMM", "d MMMM", "d MMM y", "d MMMM y", "M d", "MM dd", "MM dd y", "EEE", "EEEE", "EEEE d", "EEE d", "EEE d MMM", "EEEE d MMM", "EEEE d MMMM", "EEE d MMM y", "EEEE d MMMM y", "EEEE d MMM y",
    "EEE j m", "EEEE j m", "EEE d j m", "d MMM j m", "d MMMM j m", "EEE d MMM y j m", "M d j m", "EEEE d MMMM j m", "y MMM d jj mm", "y M d JJ mm", "QQQ y", "G y", "w")

fun main(args: Array<String>) {
    java.util.TimeZone.setDefault(java.util.TimeZone.getTimeZone("America/New_York"))
    File(args[1]).bufferedWriter().use { out -> for (language in File(args[0]).readText().trim().split(" ")) write(language) { out.write("$language:$it\n") } }
}

private fun write(language: String, put: (String) -> Unit) {
    Locale.setDefault(Locale.forLanguageTag(language.replace('_', '-')))
    put("#icu\t${android.icu.util.VersionInfo.ICU_VERSION}")
    fun line(form: String, value: Any, write: () -> String?) = put("$form\t$value\t" + shown(try { write() ?: "nil" } catch (e: Throwable) { "!" + e.javaClass.simpleName }))
    fun tell(name: String, write: () -> String?) = put("#$name\t" + shown(try { write() ?: "nil" } catch (e: Throwable) { "!" + e.javaClass.simpleName }))
    val moments = listOf(1794598245000L, 1835442309000L, 0L, 1798779600000L, 1783180800000L)

    for (dateStyle in DateFormatter.Style.entries) for (timeStyle in DateFormatter.Style.entries) if (dateStyle != DateFormatter.Style.none || timeStyle != DateFormatter.Style.none) {
        val f = DateFormatter().also { it.dateStyle = dateStyle; it.timeStyle = timeStyle }
        tell("formatter.$dateStyle.$timeStyle") { f.dateFormat }
        for (m in moments) line("formatter.$dateStyle.$timeStyle", m) { f.string(Date(m)) }
    }
    val generator = android.icu.text.DateTimePatternGenerator.getInstance(Locale.getDefault())
    tell("between") { generator.dateTimeFormat }
    for (template in SKELETONS) {
        val f = DateFormatter().also { it.setLocalizedDateFormatFromTemplate(template) }
        tell("template.$template") { f.dateFormat }
        for (m in moments) line("template.$template", m) { f.string(Date(m)) }
    }

    java.util.TimeZone.setDefault(java.util.TimeZone.getTimeZone("GMT"))   // Swift's format styles are in the device's zone, which is GMT on a simulator; NSTimeZone.default does not change it
    val days = listOf("omitted" to "", "numeric" to "y M d", "abbreviated" to "y MMM d", "long" to "y MMMM d", "complete" to "y MMMM d EEEE")
    val times = listOf("omitted" to "", "shortened" to "j mm", "standard" to "j mm ss", "complete" to "j mm ss z")
    fun style(letters: String) = letters.split(" ").filter { it.isNotEmpty() }.fold(OneNativeDateStyle.parts()) { made, part -> made.show(part) }
    for (m in moments) {
        line("formatted", m) { Date(m).formatted() }
        for ((d, day) in days) for ((t, time) in times) if (d != "omitted" || t != "omitted") line("formatted.$d.$t", m) { Date(m).formatted(style("$day $time")) }
    }
    for (part in PARTS) {
        tell("parts.$part") { generator.getBestPattern(part.replace(" ", "")) }
        for (m in moments) line("parts.$part", m) { Date(m).formatted(style(part)) }
    }
    for ((name, a, b) in listOf(Triple("day", 1835442309000L, 1835472309000L), Triple("days", 1835442309000L, 1835615109000L), Triple("years", 1794598245000L, 1835442309000L), Triple("early", 1798779600000L, 1798786800000L), Triple("early days", 1798779600000L, 1798959900000L))) {
        line("interval", name) { OneNativeDateStyle.parts().interval(Date(a), Date(b)) }
        for ((d, day) in days) for ((t, time) in times.take(3)) if (d != "omitted" || t != "omitted") line("interval.$d.$t", name) { style("$day $time").interval(Date(a), Date(b)) }
    }

    java.util.TimeZone.setDefault(java.util.TimeZone.getTimeZone("America/New_York"))
    val units = listOf<Pair<Calendar.Component, (Int) -> DateComponents>>(Calendar.Component.year to { DateComponents(year = it) }, Calendar.Component.month to { DateComponents(month = it) }, Calendar.Component.weekOfMonth to { DateComponents(weekOfMonth = it) },
        Calendar.Component.day to { DateComponents(day = it) }, Calendar.Component.hour to { DateComponents(hour = it) }, Calendar.Component.minute to { DateComponents(minute = it) }, Calendar.Component.second to { DateComponents(second = it) })
    val (hour, minute, second) = Triple(Calendar.Component.hour, Calendar.Component.minute, Calendar.Component.second)
    for (style in DateComponentsFormatter.UnitsStyle.entries) {
        for ((unit, made) in units) for (value in listOf(0, 1, 2, 3, 5, 16, 1234)) if (value != 1234 || unit == hour)
            line("span.$style.$unit", value) { DateComponentsFormatter().also { it.allowedUnits = listOf(unit); it.unitsStyle = style }.string(made(value)) }
        for ((name, set) in listOf("hm" to listOf(hour, minute), "dhm" to listOf(Calendar.Component.day, hour, minute), "hms" to listOf(hour, minute, second), "ms" to listOf(minute, second)))
            for (seconds in listOf(0, 45, 960, 3600, 5400, 3725, 90061, 183900)) line("span.$style.$name", seconds) { DateComponentsFormatter().also { it.allowedUnits = set; it.unitsStyle = style }.string(seconds.toDouble()) }
        if (style != DateComponentsFormatter.UnitsStyle.positional) line("span.$style.ymd", "dates") { DateComponentsFormatter().also { it.allowedUnits = listOf(Calendar.Component.year, Calendar.Component.month, Calendar.Component.day); it.unitsStyle = style }.string(Date(moments[0]), Date(moments[1])) }
    }

    for (width in RelativeDateTimeFormatter.UnitsStyle.entries) for (named in RelativeDateTimeFormatter.DateTimeStyle.entries) {
        for ((unit, made) in units) for (value in listOf(-5, -3, -2, -1, 0, 1, 2, 3, 5))
            line("relative.$width.$named.$unit", value) { RelativeDateTimeFormatter().also { it.unitsStyle = width; it.dateTimeStyle = named }.localizedString(made(value)) }
        for (seconds in listOf(-34560000, -3024000, -864000, -172800, -86400, -10800, -90, -5, 60, 7200, 86400, 172800, 691200, 3024000, 34560000))
            line("since.$width.$named", seconds) { Date(System.currentTimeMillis() + seconds * 1000L + if (seconds > 0) 300 else -300).formatted(OneNativeDateStyle.relative(named == RelativeDateTimeFormatter.DateTimeStyle.named, width)) }
    }
}
