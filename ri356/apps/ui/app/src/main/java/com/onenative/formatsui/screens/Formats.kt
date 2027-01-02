package com.onenative.formatsui.screens

val Double.twoDigits: String
    get() = "%.2f".format(java.util.Locale.ROOT, this)
fun Double.digits(n: Int): String {
    return "%.${n}f".format(java.util.Locale.ROOT, this)
}

data class Price(val amount: Double, val seats: Int, val unit: String = "km") {
    val start = "%.3f".format(java.util.Locale.ROOT, 0.5)
    val twoDigits: String
        get() = "%.2f".format(java.util.Locale.ROOT, amount)
    val padded: String
        get() = "%05d".format(java.util.Locale.ROOT, seats)
    val clock: String
        get() = "%02d:%02d".format(java.util.Locale.ROOT, seats / 60, seats % 60)
    val signed: String
        get() = "%+.1f|%8.2f|%-8.2f|".format(java.util.Locale.ROOT, amount, amount, amount)
    val hex: String
        get() = listOf(10, 200).map { "%02x".format(java.util.Locale.ROOT, it) }.joinToString("")
    val nested: String
        get() = "a ${"%.1f".format(java.util.Locale.ROOT, amount)} b"
    val noLanguage: String
        get() = "%.2f".format(java.util.Locale.ROOT, amount)
    val written: String
        get() = "%.2f and %d".format(java.util.Locale.ROOT, amount, seats)
    val german: String
        get() = "%.2f".format(java.util.Locale.forLanguageTag("de-DE"), amount)
    val american: String
        get() = "%.2f".format(java.util.Locale.forLanguageTag("en-US"), amount)
    val posix: String
        get() = "%.2f".format(java.util.Locale.forLanguageTag("en-US-POSIX"), amount)
    val phone: String
        get() = "%.2f".format(java.util.Locale.getDefault(), amount)
    val phoneToo: String
        get() = "%.2f".format(java.util.Locale.getDefault(), amount)
    val localized: String
        get() = "%.2f for %d".format(java.util.Locale.getDefault(), amount, seats)
    fun write(format: String, language: String): String {
        return format.format(java.util.Locale.forLanguageTag(language.replace('_', '-')), amount)
    }
    fun link(): String {
        val size = "%.1f".format(java.util.Locale.ROOT, amount)
        return "https://example.com/?size=" + size
    }
}

class Report {
    fun lines(): List<String> {
        val price = Price(amount = 234.56, seats = 642)
        val small = Price(amount = -2.5, seats = 7)
        var out: List<String> = emptyList()
        for (p in listOf(price, small)) {
            out += listOf(p.twoDigits, p.padded, p.clock, p.signed, p.hex, p.nested, p.noLanguage, p.written, p.start)
            out += listOf(p.german, p.american, p.posix, p.phone, p.phoneToo, p.localized, p.write("%.1f", "fr_FR"), p.link())
            out += p.amount.twoDigits
            out += p.amount.digits(1)
        }
        return out
    }
}

