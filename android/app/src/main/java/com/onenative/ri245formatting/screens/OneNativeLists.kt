// onenative:generated-runtime
package com.onenative.ri245formatting.screens

/*
 * Swift's `.list(type:width:)` and `.list(memberStyle:type:width:)` styles (remaining-issues 245). The text is made by ICU's `ListFormatter`, as Foundation's is, in the device's language.
 */

/** A list style of Swift's `formatted(_:)`: the items joined with the language's own `and` or `or`. [members] writes each item first, as `memberStyle` does. */
class OneNativeListStyle(private val type: String, private val width: String, private val language: java.util.Locale? = null, private val members: ((Any?) -> String)? = null) {
    fun locale(value: java.util.Locale): OneNativeListStyle = OneNativeListStyle(type, width, value, members)

    /** `memberStyle:`: how each item is written before the items are joined. */
    fun members(write: (Any?) -> String): OneNativeListStyle = OneNativeListStyle(type, width, language, write)

    fun text(items: Iterable<*>): String {
        val locale = language ?: java.util.Locale.getDefault()
        val written = items.map { members?.invoke(it) ?: it.toString() }
        val formatter = if (android.os.Build.VERSION.SDK_INT >= 33) android.icu.text.ListFormatter.getInstance(locale,
            if (type == "or") android.icu.text.ListFormatter.Type.OR else android.icu.text.ListFormatter.Type.AND,
            when (width) { "short" -> android.icu.text.ListFormatter.Width.SHORT; "narrow" -> android.icu.text.ListFormatter.Width.NARROW; else -> android.icu.text.ListFormatter.Width.WIDE })
        // before Android 13 ICU gives the language's wide `and` list only: an `or` list, or a short or narrow one, is written as that one there
        else android.icu.text.ListFormatter.getInstance(locale)
        return formatter.format(written)
    }
}

fun Iterable<*>.formatted(style: OneNativeListStyle): String = style.text(this)
fun Array<*>.formatted(style: OneNativeListStyle): String = style.text(this.asIterable())
