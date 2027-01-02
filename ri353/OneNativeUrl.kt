package com.demo.screens

/**
 * Swift's `URL(string:)`, as an iPhone has it from iOS 17 on (remaining-issues 26 and 353): a `Uri`, where a part with something a URL cannot hold (a space, `Ü`, a second `#`) is
 * percent-encoded, and a host that is not ASCII is written as `xn--…`. Null where Swift's is nil (an empty text, a space in the host, a port that is no number); `Uri.parse` takes anything.
 */
fun swiftUrl(string: String): android.net.Uri? = SwiftUrlText.encoded(string)?.let { android.net.Uri.parse(it) }

private object SwiftUrlText {
    // what a part keeps, beside letters, digits and the escapes of a part that is valid as it is
    private const val USER = "-._~!$&'()*+,;="
    private const val HOST = USER
    private const val PATH = "$USER:@/"
    private const val QUERY = "$PATH?"
    private val percentEncodedHosts = setOf("tel", "telemergencycall", "telprompt", "callto", "facetime", "facetime-prompt", "facetime-audio", "facetime-audio-prompt", "imap", "pop",
        "addressbook", "contact", "phasset", "http+unix", "https+unix", "ws+unix", "wss+unix")

    /** The text of the URL, or null when it makes none. */
    fun encoded(text: String): String? {
        if (text.isEmpty()) return null
        val delimiter = text.indexOfFirst { it in ":/?#[]@" }
        val scheme = if (delimiter >= 0 && text[delimiter] == ':') text.substring(0, delimiter) else null
        if (!scheme.isNullOrEmpty() && (scheme[0] in "0123456789+-." || !scheme.all { isPlain(it.code, "+-.") })) return null
        var rest = if (scheme == null) text else text.substring(delimiter + 1)
        var authority: String? = null
        if (rest.startsWith("//")) {
            val end = rest.indexOfAny(charArrayOf('/', '?', '#'), 2).let { if (it < 0) rest.length else it }
            authority = "//" + (authority(rest.substring(2, end), scheme?.lowercase(java.util.Locale.ROOT)) ?: return null)
            rest = rest.substring(end)
        }
        val hash = rest.indexOf('#').let { if (it < 0) rest.length else it }
        val question = rest.substring(0, hash).indexOf('?').let { if (it < 0) hash else it }
        val path = rest.substring(0, question)
        val firstSlash = path.indexOf('/').let { if (it < 0) path.length else it }
        val url = (if (scheme == null) "" else "$scheme:") + (authority ?: "") +
            (if (isValid(path, PATH)) path else escaped(path.substring(0, firstSlash), PATH.replace(":", "")) + escaped(path.substring(firstSlash), PATH)) +
            (if (question < hash) "?" + valid(rest.substring(question + 1, hash), QUERY) else "") +
            (if (hash == rest.length) "" else (if (scheme == null || authority != null || rest.startsWith("/")) "#" else "%23") + valid(rest.substring(hash + 1), QUERY))   // `tel:*#06#` has no fragment
        // Swift writes the URL anew when a part was encoded, and an empty port goes then
        return if (url == text || authority?.endsWith(":") != true) url else url.replaceFirst(authority, authority.dropLast(1))
    }

    /** `user:password@host:port`. */
    private fun authority(text: String, scheme: String?): String? {
        val at = text.lastIndexOf('@')
        val names = if (at < 0) emptyList() else text.substring(0, at).split(":", limit = 2)
        val login = names.withIndex().joinToString(":") { (i, name) -> valid(name, if (i == 0) USER else "$USER:") } + (if (at < 0) "" else "@")
        val address = text.substring(at + 1)
        val bracket = if (address.startsWith("[")) address.indexOf(']') else -1
        val colon = address.indexOf(':', bracket + 1).let { if (it < 0) address.length else it }
        if (bracket >= 0 && colon != bracket + 1) return null
        if (scheme != "addressbook" && address.drop(colon + 1).any { it !in '0'..'9' }) return null
        val name = address.substring(0, colon)
        val host = when {
            bracket >= 0 -> literal(name)
            isValid(name, HOST) -> name
            scheme in percentEncodedHosts -> escaped(name, HOST)
            else -> ascii(name)
        }
        return if (host == null) null else login + host + address.substring(colon)
    }

    /** An IPv6 address in its brackets: only the zone, from a `%` on, is encoded. */
    private fun literal(host: String): String? {
        val percent = host.indexOf('%').let { if (it < 0) host.length - 1 else it }
        val zone = host.substring(percent, host.length - 1)
        if (!host.substring(1, percent).all { isPlain(it.code, "$USER:") }) return null
        return if (zone.isEmpty() || zone.startsWith("%25") && isValid(zone.drop(3), "-._~")) host else host.substring(0, percent) + escaped(zone, "-._~") + "]"
    }

    /** A host name as DNS has it (`bücher.de` is `xn--bcher-kva.de`), or null for one that DNS cannot have. */
    private fun ascii(host: String): String? {
        val (name, read) = StringBuilder() to android.icu.text.IDNA.Info()
        val options = android.icu.text.IDNA.CHECK_BIDI or android.icu.text.IDNA.CHECK_CONTEXTJ or android.icu.text.IDNA.NONTRANSITIONAL_TO_ASCII
        android.icu.text.IDNA.getUTS46Instance(options).nameToASCII(host, name, read)
        return if (read.hasErrors() || !isValid(name.toString(), HOST)) null else name.toString()
    }

    private fun valid(part: String, allowed: String): String = if (isValid(part, allowed)) part else escaped(part, allowed)

    private fun isValid(part: String, allowed: String): Boolean =
        part.indices.all { i -> isPlain(part[i].code, allowed) || part[i] == '%' && i + 2 < part.length && isHex(part[i + 1]) && isHex(part[i + 2]) }

    /** The part with every character outside [allowed], a `%` too, as `%XX` of its UTF-8 bytes. */
    private fun escaped(part: String, allowed: String): String = buildString {
        for (byte in part.toByteArray(Charsets.UTF_8)) {
            val code = byte.toInt() and 0xFF
            if (isPlain(code, allowed)) append(code.toChar()) else append('%').append("0123456789ABCDEF"[code shr 4]).append("0123456789ABCDEF"[code and 15])
        }
    }

    private fun isPlain(code: Int, others: String): Boolean = code < 128 && (code.toChar() in 'a'..'z' || code.toChar() in 'A'..'Z' || code.toChar() in '0'..'9' || code.toChar() in others)
    private fun isHex(digit: Char): Boolean = digit in '0'..'9' || digit in 'a'..'f' || digit in 'A'..'F'
}
