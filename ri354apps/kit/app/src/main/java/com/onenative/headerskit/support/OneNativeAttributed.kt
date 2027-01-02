// onenative:generated-runtime
package com.onenative.headerskit.support

/*
 * Swift's `.attributed` format styles (remaining-issues 245): the same text as the style without it, as an `AnnotatedString`, which `Text` shows. Swift marks the parts of the text (the number, the
 * currency, the month) with attributes a view can style; those marks are not kept.
 */

typealias AttributedString = androidx.compose.ui.text.AnnotatedString

class OneNativeAttributedStyle(internal val write: (Any) -> String)

fun OneNativeNumberStyle.attributed(): OneNativeAttributedStyle = OneNativeAttributedStyle { text(it as Number) }
fun OneNativeDateStyle.attributed(): OneNativeAttributedStyle = OneNativeAttributedStyle { text(it as java.util.Date) }

fun Any.formatted(style: OneNativeAttributedStyle): AttributedString = AttributedString(style.write(this))
