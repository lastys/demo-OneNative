package com.onenative.formatskit.screens

import com.onenative.formatskit.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

val Double.twoDigits: String
    get() = swiftFormat("%.2f", this)
fun Double.digits(n: Int): String {
    return swiftFormat("%.${n}f", this)
}

data class Price(val amount: Double, val seats: Int, val unit: String = "km") {
    val start = swiftFormat("%.3f", 0.5)
    val twoDigits: String
        get() = swiftFormat("%.2f", amount)
    val padded: String
        get() = swiftFormat("%05d", seats)
    val clock: String
        get() = swiftFormat("%02d:%02d", seats / 60, seats % 60)
    val signed: String
        get() = swiftFormat("%+.1f|%8.2f|%-8.2f|", amount, amount, amount)
    val hex: String
        get() = listOf(10, 200).map { swiftFormat("%02x", it) }.joinToString("")
    val nested: String
        get() = "a ${swiftFormat("%.1f", amount)} b"
    val noLanguage: String
        get() = swiftFormat("%.2f", amount)
    val written: String
        get() = swiftFormat("%.2f and %d", amount, seats)
    val german: String
        get() = swiftFormat(java.util.Locale.forLanguageTag("de-DE"), "%.2f", amount)
    val american: String
        get() = swiftFormat(java.util.Locale.forLanguageTag("en-US"), "%.2f", amount)
    val posix: String
        get() = swiftFormat(java.util.Locale.forLanguageTag("en-US-POSIX"), "%.2f", amount)
    val phone: String
        get() = swiftFormat(java.util.Locale.getDefault(), "%.2f", amount)
    val phoneToo: String
        get() = swiftFormat(java.util.Locale.getDefault(), "%.2f", amount)
    val localized: String
        get() = swiftFormat(java.util.Locale.getDefault(), "%.2f for %d", amount, seats)
    fun write(format: String, language: String): String {
        return swiftFormat(java.util.Locale.forLanguageTag(language.replace('_', '-')), format, amount)
    }
    fun link(): String {
        val size = swiftFormat("%.1f", amount)
        return "https://example.com/?size=" + size
    }
}

class Report {
    fun lines(): List<String> {
        val price = Price(amount = 234.56, seats = 642)
        val small = Price(amount = -2.5, seats = 7)
        var out: MutableList<String> = mutableListOf()
        for (p in listOf(price, small)) {
            out.addAll(listOf(p.twoDigits, p.padded, p.clock, p.signed, p.hex, p.nested, p.noLanguage, p.written, p.start))
            out.addAll(listOf(p.german, p.american, p.posix, p.phone, p.phoneToo, p.localized, p.write("%.1f", "fr_FR"), p.link()))
            out.add(p.amount.twoDigits)
            out.add(p.amount.digits(1))
        }
        return out
    }
}

