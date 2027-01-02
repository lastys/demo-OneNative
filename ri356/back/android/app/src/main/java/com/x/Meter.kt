package com.x

import java.util.Locale

data class Meter(val amount: Double, val seats: Int) {
    val a: String get() = String.format(Locale.US, "%.2f", amount)
    val b: String get() = "%.2f".format(Locale.US, amount)
    val c: String get() = "%.2f".format(amount)
    val d: String get() = String.format("%.2f", amount)
    val e: String get() = "%.2f".format(Locale.ROOT, amount)
    val f: String get() = "%.2f".format(java.util.Locale.getDefault(), amount)
    val g: String get() = String.format(Locale.GERMANY, "%.2f and %d", amount, seats)
    val h: String get() = String.format(null, "%.2f", amount)
    val i: String get() = "a ${"%.1f".format(Locale.US, amount)} b"
    val j: String get() = "%.2f".format(Locale.forLanguageTag("de-DE"), amount)
    fun k(format: String): String = format.format(Locale.US, amount)
    fun l(format: String): String { return String.format(Locale.US, format, amount, seats) }
    fun n(): String { val t = String.format(Locale.ENGLISH, "%02d:%02d", seats / 60, seats % 60); return t }
}

val Double.twoDigits: String get() = "%.2f".format(Locale.ROOT, this)
