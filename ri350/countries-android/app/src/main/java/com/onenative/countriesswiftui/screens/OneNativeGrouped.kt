// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

/** A whole number as SwiftUI writes it in a `Text`: with the digit groups of the device's language (`43,851,043`, in German `43.851.043`). Anything else is its own text. */
fun oneNativeGrouped(value: Any?): String = when (value) {
    is Int, is Long, is Short, is Byte -> android.icu.text.NumberFormat.getIntegerInstance(java.util.Locale.getDefault()).format((value as Number).toLong())
    else -> value.toString()
}
