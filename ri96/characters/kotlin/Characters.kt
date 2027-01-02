// remaining-issues 96: as main.swift, with the functions of OneNativeTextCharacters.kt.
fun show(s: String): String = buildString { var i = 0; while (i < s.length) { val c = s.codePointAt(i); if (c in 32..126) append(c.toChar()) else append("\\u{" + Integer.toHexString(c).uppercase() + "}"); i += Character.charCount(c) } }

object Characters {
    @JvmStatic fun main(args: Array<String>) {
        val texts = listOf(
            "family" to "\uD83D\uDC68\u200D\uD83D\uDC69\u200D\uD83D\uDC67\u200D\uD83D\uDC66!",
            "flags" to "\uD83C\uDDF0\uD83C\uDDED\uD83C\uDDEB\uD83C\uDDF7",
            "combining" to "e\u0301a\u0323\u0302",
            "crlf" to "a\u000D\u000Ab\u000A",
            "khmer" to "\u1780\u17D2\u179A\u17BB\u1798",
            "khmer2" to "\u179F\u17BD\u179F\u17D2\u178F\u17B8",
            "keycap" to "1\uFE0F\u20E32",
            "heart" to "\u2764\uFE0Fa",
            "hangul" to "\u1112\u1161\u11ABx",
            "thai" to "\u0E01\u0E33",
            "devanagari" to "\u0928\u092E\u0938\u094D\u0924\u0947",
            "tones" to "\uD83D\uDC4D\uD83C\uDFFD\uD83D\uDC4B\uD83C\uDFFF",
            "health" to "\uD83E\uDDD1\uD83C\uDFFD\u200D\u2695\uFE0F",
            "tag" to "\uD83C\uDFF4\uDB40\uDC67\uDB40\uDC62\uDB40\uDC73\uDB40\uDC63\uDB40\uDC74\uDB40\uDC7F",
            "copyright" to "\u00A9\uFE0F\u00AE",
            "zwnj" to "a\u200Cb",
        )
        for ((i, entry) in texts.withIndex()) {
            val (name, text) = entry
            println("Characters.$name#$i.count = ${text.count()}")
            println("Characters.$name#$i.units = ${text.length}")
            println("Characters.$name#$i.first = ${show(text.take(1))}")
            println("Characters.$name#$i.rest = ${show(text.drop(1))}")
            println("Characters.$name#$i.last = ${show(text.takeLast(1))}")
            println("Characters.$name#$i.cut = ${show(text.dropLast(1))}")
        }
    }
}
