import java.io.File

// OneNative remaining-issues 355: the text Kotlin makes of each row of bytes in cases.txt: `<row>\t<swiftUtf8>\t<swiftUtf8OrNull>\t<decodeToString()>\t<decodeToString(throwOnInvalidSequence = true)>`, each text as UTF-16 in hex.
private fun shown(text: String?) = text?.let { t -> "=" + t.map { "%04x".format(it.code) }.joinToString("") } ?: "nil"

fun main(args: Array<String>) {
    val out = StringBuilder()
    for (row in File(args[0]).readLines()) {
        val bytes = row.chunked(2).map { it.toInt(16).toByte() }.toByteArray()
        val strict = try { bytes.decodeToString(throwOnInvalidSequence = true) } catch (e: CharacterCodingException) { null }
        out.append(listOf(row, shown(swiftUtf8(bytes)), shown(swiftUtf8OrNull(bytes)), shown(bytes.decodeToString()), shown(strict)).joinToString("\t")).append('\n')
    }
    File(args[1]).writeText(out.toString())
}
