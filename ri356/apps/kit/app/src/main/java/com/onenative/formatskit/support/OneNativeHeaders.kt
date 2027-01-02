// onenative:generated-runtime
package com.onenative.formatskit.support

/**
 * A header's value as URLSession sends it (remaining-issues 354): the text up to the first character that Latin-1 does not have, so `Ünï` is all sent, `Visal’s iPhone` is `Visal` and an emoji is nothing.
 * An accent that is a character of its own is joined to its letter first. Here `é` leaves as UTF-8 (two bytes), where URLSession writes Latin-1 (one): OkHttp and HttpURLConnection write only UTF-8.
 */
internal fun sentHeaderValue(value: String): String = buildString {
    var at = 0
    while (at < value.length && value[at].code <= 0xFF) {
        if (at + 1 < value.length && value[at + 1] in joinedAccents) {
            var letter = value[at++].toString()
            while (at < value.length && value[at] in joinedAccents) {
                letter = java.text.Normalizer.normalize(letter + value[at], java.text.Normalizer.Form.NFC).takeIf { it.length == 1 } ?: break
                at++
            }
            if (value[at - 1] !in joinedAccents || letter[0].code > 0xFF) break   // no such letter, or none of Latin-1 (an `a` with a line over it)
            append(letter)
        } else append(value[at++])
    }
}

private const val joinedAccents = "\u0300\u0301\u0302\u0303\u0304\u0306\u0307\u0308\u030A\u030B\u030C\u030F\u0311\u031B\u0327\u0328"

/** Whether URLSession takes the text as a header's value: a line break is refused (the header stays as it was), unless a space or a tab follows it (remaining-issues 354). */
internal fun isHeaderValue(value: String): Boolean = value.replace(foldedLine, "").none { it == '\r' || it == '\n' }

private val foldedLine = Regex("\r\n[ \t]")
