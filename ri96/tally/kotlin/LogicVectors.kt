// Remaining-issues 31: logic parity vectors, written by `OneNative logic`. Compile with the project's own Kotlin files that need no Android.
package onenative.logic

import com.onenative.tally.screens.Level
import com.onenative.tally.screens.TallyModel

fun onenativeQuote(s: String): String {
    val r = StringBuilder("\"")
    var i = 0
    while (i < s.length) {
        val cp = s.codePointAt(i)
        when {
            cp == '"'.code -> r.append("\\\"")
            cp == '\\'.code -> r.append("\\\\")
            cp < 0x20 || cp > 0x7E -> r.append("\\u{").append(Integer.toHexString(cp).uppercase()).append("}")
            else -> r.appendCodePoint(cp)
        }
        i += Character.charCount(cp)
    }
    return r.append("\"").toString()
}
fun onenativeDouble(d: Double): String = "double:" + java.lang.Long.toHexString(d.toRawBits()).padStart(16, '0')
fun onenativeDate(d: java.util.Date): String = "date:" + d.time
fun onenativeDate(d: java.time.Instant): String = "date:" + d.toEpochMilli()
fun onenativeDate(d: java.time.LocalDateTime): String = "date:" + d.atZone(java.time.ZoneId.systemDefault()).toInstant().toEpochMilli()
fun onenativeDate(d: java.time.ZonedDateTime): String = "date:" + d.toInstant().toEpochMilli()
fun onenativeDate(d: java.time.OffsetDateTime): String = "date:" + d.toInstant().toEpochMilli()
fun onenativeEmit(id: String, property: String, value: () -> String) {
    val text = try { value() } catch (e: Throwable) { "!error " + e.javaClass.name }
    println(id + "." + property + " = " + text)
    System.out.flush()
}


val onenativeVectors: List<Pair<String, () -> Unit>> = listOf(
    "Level#0" to {
        val v: Level = Level.low
        onenativeEmit("Level#0", "self") { ("case:" + (v).name) }
        onenativeEmit("Level#0", "rawValue") { (v.rawValue).toString() }
    },
    "Level#1" to {
        val v: Level = Level.high
        onenativeEmit("Level#1", "self") { ("case:" + (v).name) }
        onenativeEmit("Level#1", "rawValue") { (v.rawValue).toString() }
    },
    "TallyModel#0" to {
        val v = TallyModel()
        onenativeEmit("TallyModel#0", "0.init.total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#0", "0.init.names") { ((v.names.value).joinToString(", ", "[", "]") { x0 -> onenativeQuote(x0) }) }
        onenativeEmit("TallyModel#0", "0.init.level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#0", "0.init.summary") { onenativeQuote(v.summary) }
        v.add("Hello")
        onenativeEmit("TallyModel#0", "1.add(_:).total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#0", "1.add(_:).names") { ((v.names.value).joinToString(", ", "[", "]") { x1 -> onenativeQuote(x1) }) }
        onenativeEmit("TallyModel#0", "1.add(_:).level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#0", "1.add(_:).summary") { onenativeQuote(v.summary) }
        v.clear()
        onenativeEmit("TallyModel#0", "2.clear().total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#0", "2.clear().names") { ((v.names.value).joinToString(", ", "[", "]") { x2 -> onenativeQuote(x2) }) }
        onenativeEmit("TallyModel#0", "2.clear().level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#0", "2.clear().summary") { onenativeQuote(v.summary) }
    },
    "TallyModel#1" to {
        val v = TallyModel()
        onenativeEmit("TallyModel#1", "0.init.total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#1", "0.init.names") { ((v.names.value).joinToString(", ", "[", "]") { x3 -> onenativeQuote(x3) }) }
        onenativeEmit("TallyModel#1", "0.init.level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#1", "0.init.summary") { onenativeQuote(v.summary) }
        v.add("")
        onenativeEmit("TallyModel#1", "1.add(_:).total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#1", "1.add(_:).names") { ((v.names.value).joinToString(", ", "[", "]") { x4 -> onenativeQuote(x4) }) }
        onenativeEmit("TallyModel#1", "1.add(_:).level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#1", "1.add(_:).summary") { onenativeQuote(v.summary) }
    },
    "TallyModel#2" to {
        val v = TallyModel()
        onenativeEmit("TallyModel#2", "0.init.total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#2", "0.init.names") { ((v.names.value).joinToString(", ", "[", "]") { x5 -> onenativeQuote(x5) }) }
        onenativeEmit("TallyModel#2", "0.init.level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#2", "0.init.summary") { onenativeQuote(v.summary) }
        v.add("https://example.com/a/b/")
        onenativeEmit("TallyModel#2", "1.add(_:).total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#2", "1.add(_:).names") { ((v.names.value).joinToString(", ", "[", "]") { x6 -> onenativeQuote(x6) }) }
        onenativeEmit("TallyModel#2", "1.add(_:).level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#2", "1.add(_:).summary") { onenativeQuote(v.summary) }
    },
    "TallyModel#3" to {
        val v = TallyModel()
        onenativeEmit("TallyModel#3", "0.init.total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#3", "0.init.names") { ((v.names.value).joinToString(", ", "[", "]") { x7 -> onenativeQuote(x7) }) }
        onenativeEmit("TallyModel#3", "0.init.level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#3", "0.init.summary") { onenativeQuote(v.summary) }
        v.add("  padded text  ")
        onenativeEmit("TallyModel#3", "1.add(_:).total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#3", "1.add(_:).names") { ((v.names.value).joinToString(", ", "[", "]") { x8 -> onenativeQuote(x8) }) }
        onenativeEmit("TallyModel#3", "1.add(_:).level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#3", "1.add(_:).summary") { onenativeQuote(v.summary) }
    },
    "TallyModel#4" to {
        val v = TallyModel()
        onenativeEmit("TallyModel#4", "0.init.total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#4", "0.init.names") { ((v.names.value).joinToString(", ", "[", "]") { x9 -> onenativeQuote(x9) }) }
        onenativeEmit("TallyModel#4", "0.init.level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#4", "0.init.summary") { onenativeQuote(v.summary) }
        v.add("\u00DCn\u00EFc\u00F6d\u00E9")
        onenativeEmit("TallyModel#4", "1.add(_:).total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#4", "1.add(_:).names") { ((v.names.value).joinToString(", ", "[", "]") { x10 -> onenativeQuote(x10) }) }
        onenativeEmit("TallyModel#4", "1.add(_:).level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#4", "1.add(_:).summary") { onenativeQuote(v.summary) }
    },
    "TallyModel#5" to {
        val v = TallyModel()
        onenativeEmit("TallyModel#5", "0.init.total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#5", "0.init.names") { ((v.names.value).joinToString(", ", "[", "]") { x11 -> onenativeQuote(x11) }) }
        onenativeEmit("TallyModel#5", "0.init.level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#5", "0.init.summary") { onenativeQuote(v.summary) }
        v.add("\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4D\uD83C\uDFFD")
        onenativeEmit("TallyModel#5", "1.add(_:).total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#5", "1.add(_:).names") { ((v.names.value).joinToString(", ", "[", "]") { x12 -> onenativeQuote(x12) }) }
        onenativeEmit("TallyModel#5", "1.add(_:).level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#5", "1.add(_:).summary") { onenativeQuote(v.summary) }
    },
    "TallyModel#6" to {
        val v = TallyModel()
        onenativeEmit("TallyModel#6", "0.init.total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#6", "0.init.names") { ((v.names.value).joinToString(", ", "[", "]") { x13 -> onenativeQuote(x13) }) }
        onenativeEmit("TallyModel#6", "0.init.level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#6", "0.init.summary") { onenativeQuote(v.summary) }
        v.add("Hello")
        onenativeEmit("TallyModel#6", "1.add(_:).total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#6", "1.add(_:).names") { ((v.names.value).joinToString(", ", "[", "]") { x14 -> onenativeQuote(x14) }) }
        onenativeEmit("TallyModel#6", "1.add(_:).level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#6", "1.add(_:).summary") { onenativeQuote(v.summary) }
        v.clear()
        onenativeEmit("TallyModel#6", "2.clear().total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#6", "2.clear().names") { ((v.names.value).joinToString(", ", "[", "]") { x15 -> onenativeQuote(x15) }) }
        onenativeEmit("TallyModel#6", "2.clear().level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#6", "2.clear().summary") { onenativeQuote(v.summary) }
        v.add("Hello")
        onenativeEmit("TallyModel#6", "3.add(_:).total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#6", "3.add(_:).names") { ((v.names.value).joinToString(", ", "[", "]") { x16 -> onenativeQuote(x16) }) }
        onenativeEmit("TallyModel#6", "3.add(_:).level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#6", "3.add(_:).summary") { onenativeQuote(v.summary) }
        v.clear()
        onenativeEmit("TallyModel#6", "4.clear().total") { (v.total.value).toString() }
        onenativeEmit("TallyModel#6", "4.clear().names") { ((v.names.value).joinToString(", ", "[", "]") { x17 -> onenativeQuote(x17) }) }
        onenativeEmit("TallyModel#6", "4.clear().level") { ("case:" + (v.level.value).name) }
        onenativeEmit("TallyModel#6", "4.clear().summary") { onenativeQuote(v.summary) }
    },
)

fun main(args: Array<String>) {
    val at = args.indexOf("--from")
    val from = if (at >= 0 && at + 1 < args.size) args[at + 1].toInt() else 0
    println("@language " + java.util.Locale.getDefault() + " " + java.util.TimeZone.getDefault().id)
    for ((index, vector) in onenativeVectors.withIndex()) {
        if (index < from) continue
        println("@" + index + " " + vector.first)
        System.out.flush()
        try { vector.second() } catch (e: Throwable) { println("@error " + e.javaClass.name) }
    }
    println("@end")
}
