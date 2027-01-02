// onenative:generated-runtime
package com.onenative.jetlagged.screens

/** Swift's `String(value)` (remaining-issues 128). */
fun String(value: Int): String = value.toString()

fun String(value: Long): String = value.toString()

fun String(value: Boolean): String = value.toString()

fun String(value: String): String = value

fun String(value: Double): String = swiftText(value.toString(), 18014398509481984.0)

fun String(value: Float): String = swiftText(value.toString(), 33554432.0)

/** [text] of a number as Swift writes it: `100000000.0`, where Kotlin has `1.0E8`, and `1e-05` for `1.0E-5`. From [longest] on Swift counts in powers of ten too. */
private fun swiftText(text: String, longest: Double): String {
    val value = text.toDouble()
    if (value.isNaN()) return "nan"
    if (value.isInfinite()) return if (value > 0) "inf" else "-inf"
    if (value == 0.0) return text
    val number = java.math.BigDecimal(text).stripTrailingZeros()
    val power = number.precision() - number.scale() - 1
    if (power >= -4 && kotlin.math.abs(value) <= longest) return number.toPlainString().let { if ('.' in it) it else "$it.0" }
    val digits = number.unscaledValue().abs().toString()
    return (if (value < 0) "-" else "") + digits.take(1) + (if (digits.length > 1) "." + digits.drop(1) else "") +
        "e" + (if (power < 0) "-" else "+") + kotlin.math.abs(power).toString().padStart(2, '0')
}
