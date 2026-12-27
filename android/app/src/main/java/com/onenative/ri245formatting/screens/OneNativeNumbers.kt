// onenative:generated-runtime
package com.onenative.ri245formatting.screens

/*
 * Swift's `Decimal`, `NumberFormatter` and the number styles of `formatted(_:)` (remaining-issues 230). The text is made by ICU (`android.icu`), as Foundation's is, in the device's language.
 */

/** Swift's `Decimal`. A value is kept without trailing zeros, so `1.50 == 1.5` as in Swift; make one with [decimalOf] or [decimalText]. */
typealias Decimal = java.math.BigDecimal

private val DECIMAL_LARGEST = java.math.BigInteger.ONE.shiftLeft(128) - java.math.BigInteger.ONE

/** `Locale(identifier:)`: `en_US`, `en-US` and `en_US_POSIX` name the same languages as in Swift. */
fun localeNamed(identifier: String): java.util.Locale = java.util.Locale.forLanguageTag(identifier.replace("_POSIX", "-u-va-posix").replace('_', '-'))

fun localeCurrent(): java.util.Locale = java.util.Locale.getDefault()

/** `Locale.current.currency?.identifier`: the currency of the device's region, or null for a language without a region. */
fun localeCurrencyCode(): String? = android.icu.util.Currency.getInstance(java.util.Locale.getDefault())?.currencyCode

/** The value as `Decimal` keeps it: a whole number of at most 128 bits and a power of ten, with no trailing zeros. */
private fun kept(value: java.math.BigDecimal): java.math.BigDecimal {
    var fitted = value
    while (fitted.unscaledValue().abs() > DECIMAL_LARGEST) fitted = value.setScale(fitted.scale() - 1, java.math.RoundingMode.HALF_UP)
    val short = fitted.stripTrailingZeros()
    return if (short.scale() < 0) short.setScale(0) else short
}

/** `Decimal(5)`, `Decimal(0.1)`: a floating number is the digits it is written with. */
fun decimalOf(value: Number): Decimal = kept(value as? java.math.BigDecimal ?: java.math.BigDecimal(value.toString()))

private val DECIMAL_START = Regex("""^\s*[+-]?(\d+\.?\d*|\.\d+)([eE][+-]?\d+)?""")

/** `Decimal(string:)`: the number at the start of [text], or null when it does not start with one. */
fun decimalText(text: String): Decimal? = DECIMAL_START.find(text)?.let { kept(java.math.BigDecimal(it.value.trim().removePrefix("+"))) }

operator fun Decimal.plus(other: Decimal): Decimal = kept(add(other))
operator fun Decimal.minus(other: Decimal): Decimal = kept(subtract(other))
operator fun Decimal.times(other: Decimal): Decimal = kept(multiply(other))
operator fun Decimal.unaryMinus(): Decimal = negate()

/** Swift's division: 38 digits after the first number's own, and the rest is cut off. (Swift's `x / 0` is not a number; here it throws.) */
operator fun Decimal.div(other: Decimal): Decimal {
    val (over, under) = stripTrailingZeros() to other.stripTrailingZeros()
    val digits = over.unscaledValue().multiply(java.math.BigInteger.TEN.pow(38)).divide(under.unscaledValue())
    return kept(java.math.BigDecimal(digits, over.scale() - under.scale() + 38))
}

// A number written in the code (`price * 2`, `total > 1000`) is a `Decimal` beside one.
operator fun Decimal.plus(other: Number): Decimal = this + decimalOf(other)
operator fun Decimal.minus(other: Number): Decimal = this - decimalOf(other)
operator fun Decimal.times(other: Number): Decimal = this * decimalOf(other)
operator fun Decimal.div(other: Number): Decimal = this / decimalOf(other)
operator fun Decimal.compareTo(other: Number): Int = compareTo(decimalOf(other))
operator fun Number.plus(other: Decimal): Decimal = decimalOf(this) + other
operator fun Number.minus(other: Decimal): Decimal = decimalOf(this) - other
operator fun Number.times(other: Decimal): Decimal = decimalOf(this) * other
operator fun Number.div(other: Decimal): Decimal = decimalOf(this) / other
operator fun Number.compareTo(other: Decimal): Int = decimalOf(this).compareTo(other)

/** What `NSNumber` and `NSDecimalNumber` give. */
val Number.doubleValue: Double get() = toDouble()
val Number.floatValue: Float get() = toFloat()
val Number.intValue: Int get() = toInt()
val Number.int64Value: Long get() = toLong()
val Number.decimalValue: Decimal get() = decimalOf(this)

/** Swift's `NumberFormatter`. What is not set follows the style and the language. */
open class NumberFormatter {
    /** Not an enum: `ordinal` is a style, and a name every Kotlin enum has already. */
    class Style private constructor() {
        companion object {
            val none = Style()
            val decimal = Style()
            val percent = Style()
            val currency = Style()
            val currencyISOCode = Style()
            val currencyPlural = Style()
            val currencyAccounting = Style()
            val scientific = Style()
            val spellOut = Style()
            val ordinal = Style()
        }
    }

    enum class RoundingMode { up, down, ceiling, floor, halfUp, halfDown, halfEven }

    var numberStyle = Style.none
    var locale: java.util.Locale? = null
    var roundingMode = RoundingMode.halfEven
    var minimumFractionDigits: Int? = null
    var maximumFractionDigits: Int? = null
    var minimumIntegerDigits: Int? = null
    var maximumIntegerDigits: Int? = null
    var usesSignificantDigits = false
    var minimumSignificantDigits: Int? = null
        set(value) { field = value; usesSignificantDigits = true }
    var maximumSignificantDigits: Int? = null
        set(value) { field = value; usesSignificantDigits = true }
    var usesGroupingSeparator: Boolean? = null
    var groupingSize: Int? = null
    var alwaysShowsDecimalSeparator = false
    var multiplier: Number? = null
    var currencyCode: String? = null
    var currencySymbol: String? = null
    var internationalCurrencySymbol: String? = null
    var percentSymbol: String? = null
    var groupingSeparator: String? = null
    var decimalSeparator: String? = null
    var minusSign: String? = null
    var plusSign: String? = null
    var positivePrefix: String? = null
    var positiveSuffix: String? = null
    var negativePrefix: String? = null
    var negativeSuffix: String? = null
    var positiveFormat: String? = null
    var zeroSymbol: String? = null
    var nilSymbol: String? = null
    var isLenient = false
    var generatesDecimalNumbers = false

    /** The class behind these (`RuleBasedNumberFormat`) is not in the SDK, and a message's `spellout` and `ordinal` are. */
    private fun inWords(style: String, language: java.util.Locale) = android.icu.text.MessageFormat("{0,$style}", language).formats[0] as android.icu.text.NumberFormat

    private fun formatter(): android.icu.text.NumberFormat {
        val language = locale ?: java.util.Locale.getDefault()
        val made = when (numberStyle) {
            Style.none, Style.decimal -> android.icu.text.NumberFormat.getNumberInstance(language)
            Style.percent -> android.icu.text.NumberFormat.getPercentInstance(language)
            Style.currency -> android.icu.text.NumberFormat.getCurrencyInstance(language)
            Style.currencyISOCode -> android.icu.text.NumberFormat.getInstance(language, android.icu.text.NumberFormat.ISOCURRENCYSTYLE)
            Style.currencyPlural -> android.icu.text.NumberFormat.getInstance(language, android.icu.text.NumberFormat.PLURALCURRENCYSTYLE)
            Style.currencyAccounting -> android.icu.text.NumberFormat.getInstance(language, android.icu.text.NumberFormat.ACCOUNTINGCURRENCYSTYLE)
            Style.scientific -> android.icu.text.NumberFormat.getScientificInstance(language)
            Style.spellOut -> return inWords("spellout", language)
            else -> return inWords("ordinal", language)
        }
        if (numberStyle == Style.none) {
            made.maximumFractionDigits = 0
            made.isGroupingUsed = false
        }
        made.setRoundingMode(java.math.RoundingMode.valueOf(when (roundingMode) {
            RoundingMode.up -> "UP"
            RoundingMode.down -> "DOWN"
            RoundingMode.ceiling -> "CEILING"
            RoundingMode.floor -> "FLOOR"
            RoundingMode.halfUp -> "HALF_UP"
            RoundingMode.halfDown -> "HALF_DOWN"
            RoundingMode.halfEven -> "HALF_EVEN"
        }).ordinal)
        currencyCode?.let { made.currency = android.icu.util.Currency.getInstance(it) }
        minimumFractionDigits?.let { made.minimumFractionDigits = it }
        maximumFractionDigits?.let { made.maximumFractionDigits = it }
        minimumIntegerDigits?.let { made.minimumIntegerDigits = it }
        maximumIntegerDigits?.let { made.maximumIntegerDigits = it }
        usesGroupingSeparator?.let { made.isGroupingUsed = it }
        if (made is android.icu.text.DecimalFormat) {
            if (usesSignificantDigits) {
                made.setSignificantDigitsUsed(true)
                minimumSignificantDigits?.let { made.minimumSignificantDigits = it }
                maximumSignificantDigits?.let { made.maximumSignificantDigits = it }
            }
            positiveFormat?.let { made.applyPattern(it) }
            groupingSize?.let { made.groupingSize = it }
            multiplier?.let { made.multiplier = it.toInt() }
            made.isDecimalSeparatorAlwaysShown = alwaysShowsDecimalSeparator
            val symbols = made.decimalFormatSymbols
            currencySymbol?.let { symbols.currencySymbol = it }
            internationalCurrencySymbol?.let { symbols.internationalCurrencySymbol = it }
            percentSymbol?.firstOrNull()?.let { symbols.percent = it }
            groupingSeparator?.firstOrNull()?.let { symbols.groupingSeparator = it; symbols.monetaryGroupingSeparator = it }
            decimalSeparator?.firstOrNull()?.let { symbols.decimalSeparator = it; symbols.monetaryDecimalSeparator = it }
            minusSign?.firstOrNull()?.let { symbols.minusSign = it }
            plusSign?.firstOrNull()?.let { symbols.plusSign = it }
            made.decimalFormatSymbols = symbols
            positivePrefix?.let { made.positivePrefix = it }
            positiveSuffix?.let { made.positiveSuffix = it }
            negativePrefix?.let { made.negativePrefix = it }
            negativeSuffix?.let { made.negativeSuffix = it }
        }
        return made
    }

    open fun string(from: Number?): String? = when {
        from == null -> nilSymbol
        zeroSymbol != null && from.toDouble() == 0.0 -> zeroSymbol
        else -> formatter().format(from)
    }

    /** Null when [from] is not a number in this format. */
    open fun number(from: String): Number? {
        val text = from.trim()
        val position = java.text.ParsePosition(0)
        val value = formatter().parse(text, position) ?: return null
        if (position.index < text.length && !isLenient && numberStyle != Style.decimal) return null
        return if (generatesDecimalNumbers) decimalOf(value.toDouble()) else value
    }

    companion object {
        fun localizedString(from: Number, number: Style): String = NumberFormatter().also { it.numberStyle = number }.string(from).orEmpty()
    }
}

/** A number style of Swift's `formatted(_:)`: `.number`, `.percent` or `.currency(code:)`, with what is chosen after it. Each call gives a new style. */
class OneNativeNumberStyle private constructor(private val kind: Kind, private val code: String?, private val choices: List<(android.icu.text.NumberFormat) -> Unit>) {
    private enum class Kind { number, percent, currency, currencyCode, currencyName, compact, scientific }

    private var language: java.util.Locale? = null
    private var alwaysSigned = false
    private var neverSigned = false
    private var scale: Double? = null
    private var increment: Double? = null

    private fun with(kind: Kind = this.kind, choice: ((android.icu.text.NumberFormat) -> Unit)? = null, change: OneNativeNumberStyle.() -> Unit = {}): OneNativeNumberStyle {
        val next = OneNativeNumberStyle(kind, code, if (choice == null) choices else choices + choice)
        next.language = language
        next.alwaysSigned = alwaysSigned
        next.neverSigned = neverSigned
        next.scale = scale
        next.increment = increment
        next.change()
        return next
    }

    /** Digits after the decimal separator; a [most] below 0 is no limit. */
    fun fraction(least: Int, most: Int): OneNativeNumberStyle = with(choice = {
        it.maximumFractionDigits = if (most < 0) 340 else most
        it.minimumFractionDigits = least
    })

    fun integer(least: Int, most: Int): OneNativeNumberStyle = with(choice = {
        if (most >= 0) it.maximumIntegerDigits = most
        it.minimumIntegerDigits = least
        if (kind != Kind.currency) it.maximumFractionDigits = 6
    })

    fun significant(least: Int, most: Int): OneNativeNumberStyle = with(choice = {
        if (it is android.icu.text.DecimalFormat) {
            it.setSignificantDigitsUsed(true)
            it.maximumSignificantDigits = if (most < 0) 100 else most
            it.minimumSignificantDigits = least
        }
    })

    fun grouping(used: Boolean): OneNativeNumberStyle = with(choice = { it.isGroupingUsed = used })
    fun decimalSeparator(always: Boolean): OneNativeNumberStyle = with(choice = { if (it is android.icu.text.DecimalFormat) it.isDecimalSeparatorAlwaysShown = always })
    fun sign(always: Boolean): OneNativeNumberStyle = with { alwaysSigned = always; neverSigned = !always }
    fun rounded(mode: String): OneNativeNumberStyle = with(choice = { it.setRoundingMode(java.math.RoundingMode.valueOf(mode).ordinal) })
    fun rounded(mode: String, increment: Double): OneNativeNumberStyle = rounded(mode).with { this.increment = increment }
    fun scale(by: Double): OneNativeNumberStyle = with { scale = by }
    fun compact(): OneNativeNumberStyle = with(Kind.compact)
    fun scientific(): OneNativeNumberStyle = with(Kind.scientific)
    fun currencyCode(): OneNativeNumberStyle = with(Kind.currencyCode)
    fun currencyName(): OneNativeNumberStyle = with(Kind.currencyName)
    fun locale(value: java.util.Locale): OneNativeNumberStyle = with { language = value }

    private fun formatter(): android.icu.text.NumberFormat {
        val locale = language ?: java.util.Locale.getDefault()
        val made = when (kind) {
            Kind.number -> android.icu.text.NumberFormat.getNumberInstance(locale)
            Kind.percent -> android.icu.text.NumberFormat.getPercentInstance(locale)
            Kind.currency -> android.icu.text.NumberFormat.getCurrencyInstance(locale)
            Kind.currencyCode -> android.icu.text.NumberFormat.getInstance(locale, android.icu.text.NumberFormat.ISOCURRENCYSTYLE)
            Kind.currencyName -> android.icu.text.NumberFormat.getInstance(locale, android.icu.text.NumberFormat.PLURALCURRENCYSTYLE)
            Kind.compact -> android.icu.text.CompactDecimalFormat.getInstance(locale, android.icu.text.CompactDecimalFormat.CompactStyle.SHORT)
            Kind.scientific -> android.icu.text.NumberFormat.getScientificInstance(locale)
        }
        if (kind == Kind.number || kind == Kind.percent) made.maximumFractionDigits = 6
        if (code != null && kind != Kind.compact) made.currency = android.icu.util.Currency.getInstance(code)
        made.setRoundingMode(java.math.RoundingMode.HALF_EVEN.ordinal)
        choices.forEach { it(made) }
        return made
    }

    fun text(value: Number): String {
        val scaled = when {
            scale != null -> decimalOf(value) * decimalOf(scale!!)
            // a whole number is already the percentage: `45.formatted(.percent)` is 45%
            kind == Kind.percent && (value is Int || value is Long || value is Short || value is Byte) -> java.math.BigDecimal(value.toLong()).movePointLeft(2)
            else -> value
        }
        val formatter = formatter()
        val number = increment?.let { step ->
            val steps = decimalOf(scaled).divide(decimalOf(step), 0, java.math.RoundingMode.valueOf(java.math.RoundingMode.entries[formatter.roundingMode].name))
            decimalOf(steps) * decimalOf(step)
        } ?: scaled
        val text = formatter.format(if (neverSigned && number.toDouble() < 0) decimalOf(number).abs() else number)
        val plus = (formatter as? android.icu.text.DecimalFormat)?.decimalFormatSymbols?.plusSign ?: '+'
        return if (alwaysSigned && number.toDouble() >= 0) "$plus$text" else text
    }

    /** The number [text] says in this format, or null: what a `TextField(value:format:)` reads. */
    fun value(text: String): Double? {
        val trimmed = text.trim()
        for (parser in listOf(formatter(), android.icu.text.NumberFormat.getNumberInstance(language ?: java.util.Locale.getDefault()))) {
            val position = java.text.ParsePosition(0)
            val number = parser.parse(trimmed, position)
            if (number != null && position.index == trimmed.length) return if (kind == Kind.percent && parser is android.icu.text.DecimalFormat && parser.multiplier != 100) number.toDouble() / 100 else number.toDouble()
        }
        return null
    }

    companion object {
        fun number(): OneNativeNumberStyle = OneNativeNumberStyle(Kind.number, null, emptyList())
        fun percent(): OneNativeNumberStyle = OneNativeNumberStyle(Kind.percent, null, emptyList())
        fun currency(code: String): OneNativeNumberStyle = OneNativeNumberStyle(Kind.currency, code, emptyList())
    }
}

fun Number.formatted(style: OneNativeNumberStyle): String = style.text(this)

/** The number as Swift's `formatted()` without a style writes it. */
fun Number.formatted(): String = OneNativeNumberStyle.number().text(this)
