// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

/** A whole number as SwiftUI writes it in a `Text`: with the digit groups of the device's language (`43,851,043`, in German `43.851.043`). Anything else is its own text. */
fun oneNativeGrouped(value: Any?): String {
    if (value !is Int && value !is Long && value !is Short && value !is Byte) return value.toString()
    val (number, language) = (value as Number).toLong() to java.util.Locale.getDefault()
    // from Android 11 on also a language that groups from five digits only, as on iOS: 1234 and 12.345 in Spanish
    return if (android.os.Build.VERSION.SDK_INT >= 30) android.icu.number.NumberFormatter.withLocale(language).format(number).toString()
    else android.icu.text.NumberFormat.getIntegerInstance(language).format(number)
}
