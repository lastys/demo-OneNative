// onenative:generated-runtime
package com.onenative.ri245formatting.screens

/** Swift's `ByteCountFormatter`: whole bytes and kilobytes, one decimal of a megabyte, two of anything larger (remaining-issues 140, 230). */
class ByteCountFormatter {
    enum class Units { useAll, useBytes, useKB, useMB, useGB, useTB, usePB }

    enum class CountStyle(val step: Double) { file(1000.0), decimal(1000.0), memory(1024.0), binary(1024.0) }

    var allowedUnits: List<Units> = listOf(Units.useAll)
    var countStyle = CountStyle.file
    var includesUnit = true
    var includesCount = true
    var isAdaptive = true
    var allowsNonnumericFormatting = true
    var zeroPadsFractionDigits = false

    fun string(fromByteCount: Number): String {
        val names = listOf("bytes", "KB", "MB", "GB", "TB", "PB")
        val bytes = fromByteCount.toLong()
        val allowed = allowedUnits.map { it.ordinal - 1 }.takeIf { it.isNotEmpty() && -1 !in it }?.sorted() ?: names.indices.toList()
        val unit = allowed.lastOrNull { Math.abs(bytes.toDouble()) >= Math.pow(countStyle.step, it.toDouble()) } ?: allowed.first()
        val name = if (unit == 0 && bytes == 1L) "byte" else names[unit]
        if (bytes == 0L && allowsNonnumericFormatting) return if (!includesUnit) "Zero" else if (!includesCount) name else "Zero " + if (allowed.size == names.size) "KB" else name
        val format = android.icu.text.NumberFormat.getNumberInstance(java.util.Locale.getDefault())
        format.maximumFractionDigits = if (!isAdaptive && unit > 0) 2 else if (unit < 2) 0 else if (unit == 2) 1 else 2
        if (zeroPadsFractionDigits) format.minimumFractionDigits = format.maximumFractionDigits
        format.setRoundingMode(java.math.RoundingMode.HALF_UP.ordinal)
        return listOfNotNull(format.format(bytes / Math.pow(countStyle.step, unit.toDouble())).takeIf { includesCount }, name.takeIf { includesUnit }).joinToString(" ")
    }

    companion object {
        fun string(fromByteCount: Number, countStyle: CountStyle): String = ByteCountFormatter().also { it.countStyle = countStyle }.string(fromByteCount)
    }
}

/** `.byteCount(style:)` of Swift's `formatted(_:)`: kilobytes are the smallest unit of a file, and written `kB`. */
class OneNativeByteStyle(private val style: ByteCountFormatter.CountStyle, private val spellsOutZero: Boolean, private val language: java.util.Locale? = null) {
    /** `.locale(_:)` (remaining-issues 245). */
    fun locale(value: java.util.Locale): OneNativeByteStyle = OneNativeByteStyle(style, spellsOutZero, value)

    fun text(value: Number): String {
        val locale = language ?: java.util.Locale.getDefault()
        val bytes = Math.abs(value.toLong())
        if (bytes == 0L && spellsOutZero) return if (locale.language == "en") "Zero kB" else "0 kB"
        val step = style.step
        // the largest count of each unit that is not yet written in the next one
        val largest = if (step == 1000.0) listOf(998L, 999_498L, 999_949_999L, 999_994_999_999L, 999_994_999_999_999L) else listOf(1022L, 1_048_062L, 1_073_689_395L, 1_099_506_259_066L, 1_125_894_409_284_485L)
        val unit = largest.count { bytes > it }
        val numbers = android.icu.text.NumberFormat.getNumberInstance(locale)
        numbers.maximumFractionDigits = if (unit < 2) 0 else unit.coerceAtMost(3) - 1
        // Android's short name of a byte is `byte` in every language and for every count
        if (unit == 0 && locale.language == "en") return numbers.format(value) + if (bytes == 1L) " byte" else " bytes"
        if (unit == 0 && locale.language == "km") return numbers.format(value) + " \u1794\u17c3"
        val units = listOf(android.icu.util.MeasureUnit.BYTE, android.icu.util.MeasureUnit.KILOBYTE, android.icu.util.MeasureUnit.MEGABYTE, android.icu.util.MeasureUnit.GIGABYTE, android.icu.util.MeasureUnit.TERABYTE, android.icu.util.MeasureUnit.PETABYTE)
        val format = android.icu.text.MeasureFormat.getInstance(locale, android.icu.text.MeasureFormat.FormatWidth.SHORT, numbers)
        return format.formatMeasures(android.icu.util.Measure(value.toLong() / Math.pow(step, unit.toDouble()), units[unit]))
    }
}

fun Number.formatted(style: OneNativeByteStyle): String = style.text(this)
