import java.io.File
import java.util.Locale

// OneNative remaining-issues 356: what the converted app's calls write for the rows of cases.txt, in the lines probe.swift prints.
private fun shown(text: String) = buildString { var i = 0; while (i < text.length) { val c = text.codePointAt(i); if (c in 32..126) append(c.toChar()) else append("\\u{" + c.toString(16) + "}"); i += Character.charCount(c) } }

fun main(args: Array<String>) {
    val out = StringBuilder()
    val named = listOf("en_US", "en_US_POSIX", "de_DE", "de_CH", "de_AT", "fr_FR", "fr_CH", "es_ES", "pl_PL", "pt_PT", "it_IT", "ru_RU", "sv_SE", "ja_JP", "km_KH", "hi_IN", "en_IN", "ar_EG", "ar_AE", "fa_IR", "th_TH")
    val rows = File(args[0]).readLines().map { it.split("\t") }
    fun line(variant: String, row: List<String>, write: (Array<Any>) -> String) {
        val value: Array<Any> = if (row[2].isEmpty()) arrayOf() else arrayOf(when (row[0]) { "d" -> row[2].replace("inf", "Infinity").replace("nan", "NaN").toDouble(); "i" -> row[2].toInt(); else -> row[2] })
        out.append((listOf(variant) + row + shown(try { write(value) } catch (e: Exception) { "!" + e.javaClass.simpleName })).joinToString("\t")).append('\n')
    }
    for (language in listOf("en_US", "de_DE", "fr_FR", "ar_EG", "hi_IN")) {
        Locale.setDefault(Locale.forLanguageTag(language.replace('_', '-')))
        for (row in rows) {
            val format = swiftFormatToJvm(row[1])
            line("$language:before", row) { format.format(*it) }
            line("$language:none", row) { format.format(java.util.Locale.ROOT, *it) }
            line("$language:library", row) { swiftFormat(row[1], *it) }
            line("$language:current", row) { format.format(java.util.Locale.getDefault(), *it) }
        }
    }
    for (row in rows) for (name in named) line("named:$name", row) { swiftFormatToJvm(row[1]).format(java.util.Locale.forLanguageTag(name.replace('_', '-')), *it) }
    File(args[1]).writeText(out.toString())
}
