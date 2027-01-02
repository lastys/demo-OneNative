import java.util.Locale
fun swiftFormat(format: String, vararg arguments: Any?): String = swiftFormat(Locale.ROOT, format, *arguments)

/** Swift's `String(format: f, locale: l, a, b)`, and `String.localizedStringWithFormat(f, a, b)` in the phone's language. Without a locale a number is written as no language does: `2.50` on a German phone too. */
fun swiftFormat(locale: Locale?, format: String, vararg arguments: Any?): String = String.format(locale, swiftFormatToJvm(format), *arguments)

private val swiftSpecifier = Regex("""%%|%(\d+\$)?([-#+ 0,]*\d*(?:\.\d+)?)(?:ll|l|hh|h|z|q)?([@dDiuUxXoOfFeEgGcCsS])|%""")

/** A `%` before anything else is no specifier: Foundation writes only what is after it (`"%?"` is `?`), where Java's formatter throws. */
internal fun swiftFormatToJvm(format: String): String = swiftSpecifier.replace(format) { m ->
    if (m.value == "%%") return@replace "%%"
    val conv = when (val c = m.groupValues[3]) { "" -> return@replace ""; "@", "S" -> "s"; "D", "i", "u", "U" -> "d"; "O" -> "o"; "C" -> "c"; else -> c }
    "%" + m.groupValues[1] + m.groupValues[2] + conv
}
