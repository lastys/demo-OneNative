/** Swift's `String(data:encoding: .utf8)`: null for bytes that are no UTF-8 text. */
fun swiftUtf8OrNull(bytes: ByteArray): String? = try {
    bytes.decodeToString(throwOnInvalidSequence = true)
} catch (e: CharacterCodingException) {
    null
}

/** Swift's `String(decoding:as: UTF8.self)`: what is no UTF-8 is U+FFFD, one for each part that a letter could not go on from. */
fun swiftUtf8(bytes: ByteArray): String {
    swiftUtf8OrNull(bytes)?.let { return it }
    val text = StringBuilder(bytes.size)
    var at = 0
    while (at < bytes.size) {
        val first = bytes[at].toInt() and 0xFF
        val more = when (first) { in 0x00..0x7F -> 0; in 0xC2..0xDF -> 1; in 0xE0..0xEF -> 2; in 0xF0..0xF4 -> 3; else -> -1 }
        var least = when (first) { 0xE0 -> 0xA0; 0xF0 -> 0x90; else -> 0x80 }
        var most = when (first) { 0xED -> 0x9F; 0xF4 -> 0x8F; else -> 0xBF }
        var code = if (more > 0) first and (0x3F shr more) else first
        var taken = 1
        while (taken <= more && at + taken < bytes.size) {
            val next = bytes[at + taken].toInt() and 0xFF
            if (next !in least..most) break
            code = (code shl 6) or (next and 0x3F)
            least = 0x80
            most = 0xBF
            taken++
        }
        text.appendCodePoint(if (taken == more + 1) code else 0xFFFD)
        at += taken
    }
    return text.toString()
}
