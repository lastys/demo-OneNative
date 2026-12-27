// onenative:generated-runtime
package com.onenative.ri245formatting.screens

/*
 * Swift's `Measurement`, its units, `MeasurementFormatter` and `.formatted(.measurement(...))` (remaining-issues 230). The text is made by ICU (`android.icu`), as Foundation's is, in the device's language.
 */

/** A unit of a [Measurement]: [toBase] and [offset] make its values those of the base unit of its kind. */
open class Dimension(val symbol: String, val toBase: Double, val offset: Double = 0.0, internal val icu: android.icu.util.MeasureUnit? = null)

class UnitLength(symbol: String, toBase: Double, icu: android.icu.util.MeasureUnit? = null) : Dimension(symbol, toBase, 0.0, icu) {
    companion object {
        val kilometers = UnitLength("km", 1000.0, android.icu.util.MeasureUnit.KILOMETER)
        val meters = UnitLength("m", 1.0, android.icu.util.MeasureUnit.METER)
        val decimeters = UnitLength("dm", 0.1, android.icu.util.MeasureUnit.DECIMETER)
        val centimeters = UnitLength("cm", 0.01, android.icu.util.MeasureUnit.CENTIMETER)
        val millimeters = UnitLength("mm", 0.001, android.icu.util.MeasureUnit.MILLIMETER)
        val miles = UnitLength("mi", 1609.344, android.icu.util.MeasureUnit.MILE)
        val yards = UnitLength("yd", 0.9144, android.icu.util.MeasureUnit.YARD)
        val feet = UnitLength("ft", 0.3048, android.icu.util.MeasureUnit.FOOT)
        val inches = UnitLength("in", 0.0254, android.icu.util.MeasureUnit.INCH)
        val nauticalMiles = UnitLength("NM", 1852.0, android.icu.util.MeasureUnit.NAUTICAL_MILE)
    }
}

class UnitMass(symbol: String, toBase: Double, icu: android.icu.util.MeasureUnit? = null) : Dimension(symbol, toBase, 0.0, icu) {
    companion object {
        val kilograms = UnitMass("kg", 1.0, android.icu.util.MeasureUnit.KILOGRAM)
        val grams = UnitMass("g", 0.001, android.icu.util.MeasureUnit.GRAM)
        val milligrams = UnitMass("mg", 0.000001, android.icu.util.MeasureUnit.MILLIGRAM)
        val metricTons = UnitMass("t", 1000.0, android.icu.util.MeasureUnit.METRIC_TON)
        val pounds = UnitMass("lb", 0.45359237, android.icu.util.MeasureUnit.POUND)
        val ounces = UnitMass("oz", 0.028349523125, android.icu.util.MeasureUnit.OUNCE)
        val stones = UnitMass("st", 6.35029318, android.icu.util.MeasureUnit.STONE)
    }
}

class UnitTemperature(symbol: String, toBase: Double, offset: Double, icu: android.icu.util.MeasureUnit? = null) : Dimension(symbol, toBase, offset, icu) {
    companion object {
        val kelvin = UnitTemperature("K", 1.0, 0.0, android.icu.util.MeasureUnit.KELVIN)
        val celsius = UnitTemperature("°C", 1.0, 273.15, android.icu.util.MeasureUnit.CELSIUS)
        val fahrenheit = UnitTemperature("°F", 5.0 / 9.0, 459.67 * 5.0 / 9.0, android.icu.util.MeasureUnit.FAHRENHEIT)
    }
}

class UnitSpeed(symbol: String, toBase: Double, icu: android.icu.util.MeasureUnit? = null) : Dimension(symbol, toBase, 0.0, icu) {
    companion object {
        val metersPerSecond = UnitSpeed("m/s", 1.0, android.icu.util.MeasureUnit.METER_PER_SECOND)
        val kilometersPerHour = UnitSpeed("km/h", 1.0 / 3.6, android.icu.util.MeasureUnit.KILOMETER_PER_HOUR)
        val milesPerHour = UnitSpeed("mph", 0.44704, android.icu.util.MeasureUnit.MILE_PER_HOUR)
        val knots = UnitSpeed("kn", 1852.0 / 3600.0, android.icu.util.MeasureUnit.KNOT)
    }
}

class UnitDuration(symbol: String, toBase: Double, icu: android.icu.util.MeasureUnit? = null) : Dimension(symbol, toBase, 0.0, icu) {
    companion object {
        val hours = UnitDuration("hr", 3600.0, android.icu.util.MeasureUnit.HOUR)
        val minutes = UnitDuration("min", 60.0, android.icu.util.MeasureUnit.MINUTE)
        val seconds = UnitDuration("s", 1.0, android.icu.util.MeasureUnit.SECOND)
        val milliseconds = UnitDuration("ms", 0.001, android.icu.util.MeasureUnit.MILLISECOND)
    }
}

class UnitVolume(symbol: String, toBase: Double, icu: android.icu.util.MeasureUnit? = null) : Dimension(symbol, toBase, 0.0, icu) {
    companion object {
        val liters = UnitVolume("L", 1.0, android.icu.util.MeasureUnit.LITER)
        val milliliters = UnitVolume("mL", 0.001, android.icu.util.MeasureUnit.MILLILITER)
        val cubicMeters = UnitVolume("m³", 1000.0, android.icu.util.MeasureUnit.CUBIC_METER)
        val gallons = UnitVolume("gal", 3.785411784, android.icu.util.MeasureUnit.GALLON)
        val pints = UnitVolume("pt", 0.473176473, android.icu.util.MeasureUnit.PINT)
        val cups = UnitVolume("cup", 0.24, android.icu.util.MeasureUnit.CUP)
        val fluidOunces = UnitVolume("fl oz", 0.0295735295625, android.icu.util.MeasureUnit.FLUID_OUNCE)
        val tablespoons = UnitVolume("tbsp", 0.01478676478125, android.icu.util.MeasureUnit.TABLESPOON)
        val teaspoons = UnitVolume("tsp", 0.00492892159375, android.icu.util.MeasureUnit.TEASPOON)
    }
}

class UnitEnergy(symbol: String, toBase: Double, icu: android.icu.util.MeasureUnit? = null) : Dimension(symbol, toBase, 0.0, icu) {
    companion object {
        val joules = UnitEnergy("J", 1.0, android.icu.util.MeasureUnit.JOULE)
        val kilojoules = UnitEnergy("kJ", 1000.0, android.icu.util.MeasureUnit.KILOJOULE)
        val calories = UnitEnergy("cal", 4.184, android.icu.util.MeasureUnit.CALORIE)
        val kilocalories = UnitEnergy("kCal", 4184.0, android.icu.util.MeasureUnit.KILOCALORIE)
        val kilowattHours = UnitEnergy("kWh", 3600000.0, android.icu.util.MeasureUnit.KILOWATT_HOUR)
    }
}

class UnitPressure(symbol: String, toBase: Double, icu: android.icu.util.MeasureUnit? = null) : Dimension(symbol, toBase, 0.0, icu) {
    companion object {
        val hectopascals = UnitPressure("hPa", 100.0, android.icu.util.MeasureUnit.HECTOPASCAL)
        val millibars = UnitPressure("mbar", 100.0, android.icu.util.MeasureUnit.MILLIBAR)
        val inchesOfMercury = UnitPressure("inHg", 3386.39, android.icu.util.MeasureUnit.INCH_HG)
        val poundsForcePerSquareInch = UnitPressure("psi", 6894.76, android.icu.util.MeasureUnit.POUND_PER_SQUARE_INCH)
    }
}

data class Measurement<U : Dimension>(var value: Double, val unit: U) : Comparable<Measurement<U>> {
    constructor(value: Number, unit: U) : this(value.toDouble(), unit)

    private val inBase: Double get() = value * unit.toBase + unit.offset

    fun converted(to: U): Measurement<U> = if (to === unit) this else Measurement((inBase - to.offset) / to.toBase, to)

    override fun compareTo(other: Measurement<U>): Int = inBase.compareTo(other.inBase)
    operator fun plus(other: Measurement<U>): Measurement<U> = Measurement(value + other.converted(unit).value, unit)
    operator fun minus(other: Measurement<U>): Measurement<U> = Measurement(value - other.converted(unit).value, unit)
    operator fun times(by: Double): Measurement<U> = Measurement(value * by, unit)
    operator fun div(by: Double): Measurement<U> = Measurement(value / by, unit)
}

/** The measurement in the unit people of the region use for one of its size: 1,500 m is a part of a mile in the United States and 1.5 km in Germany. */
private fun natural(measurement: Measurement<*>, region: String): Measurement<*> {
    val american = region in setOf("US", "LR")
    fun <U : Dimension> best(value: Measurement<U>, units: List<Pair<U, Double>>): Measurement<U> =
        units.firstOrNull { (unit, least) -> Math.abs(value.converted(unit).value) >= least }.let { value.converted((it ?: units.last()).first) }

    @Suppress("UNCHECKED_CAST")
    return when (measurement.unit) {
        is UnitLength -> best(measurement as Measurement<UnitLength>, if (american || region == "GB") listOf(UnitLength.miles to 0.1, UnitLength.feet to 1.0, UnitLength.inches to 0.0)
            else listOf(UnitLength.kilometers to 1.0, UnitLength.meters to 1.0, UnitLength.centimeters to 0.0))
        is UnitMass -> best(measurement as Measurement<UnitMass>, if (american) listOf(UnitMass.pounds to 1.0, UnitMass.ounces to 0.0) else listOf(UnitMass.kilograms to 1.0, UnitMass.grams to 0.0))
        is UnitTemperature -> (measurement as Measurement<UnitTemperature>).converted(if (american || region in setOf("BS", "BZ", "KY", "PW")) UnitTemperature.fahrenheit else UnitTemperature.celsius)
        is UnitSpeed -> (measurement as Measurement<UnitSpeed>).converted(if (american || region == "GB") UnitSpeed.milesPerHour else UnitSpeed.kilometersPerHour)
        else -> measurement
    }
}

private fun measureText(measurement: Measurement<*>, width: android.icu.text.MeasureFormat.FormatWidth, numbers: android.icu.text.NumberFormat, locale: java.util.Locale): String {
    val unit = measurement.unit.icu ?: return "${numbers.format(measurement.value)} ${measurement.unit.symbol}"
    return android.icu.text.MeasureFormat.getInstance(locale, width, numbers).formatMeasures(android.icu.util.Measure(measurement.value, unit))
}

/** Swift's `MeasurementFormatter`: in the region's own unit, unless [unitOptions] asks for the one given. */
class MeasurementFormatter {
    enum class UnitOptions { providedUnit, naturalScale, temperatureWithoutUnit }

    enum class UnitStyle { short, medium, long }

    var unitOptions: List<UnitOptions> = emptyList()
    var unitStyle = UnitStyle.medium
    var locale: java.util.Locale = java.util.Locale.getDefault()
    var numberFormatter = NumberFormatter().also { it.numberStyle = NumberFormatter.Style.decimal }

    fun string(from: Measurement<*>): String {
        val shown = if (UnitOptions.providedUnit in unitOptions) from else natural(from, locale.country)
        val numbers = android.icu.text.NumberFormat.getNumberInstance(locale)
        numberFormatter.maximumFractionDigits?.let { numbers.maximumFractionDigits = it }
        numberFormatter.minimumFractionDigits?.let { numbers.minimumFractionDigits = it }
        if (UnitOptions.temperatureWithoutUnit in unitOptions && shown.unit is UnitTemperature) return numbers.format(shown.value) + "°"
        return measureText(shown, when (unitStyle) {
            UnitStyle.short -> android.icu.text.MeasureFormat.FormatWidth.NARROW
            UnitStyle.medium -> android.icu.text.MeasureFormat.FormatWidth.SHORT
            UnitStyle.long -> android.icu.text.MeasureFormat.FormatWidth.WIDE
        }, numbers, locale)
    }

    fun string(from: Dimension): String = from.symbol
}

/** `.measurement(width:usage:)` of Swift's `formatted(_:)`. */
class OneNativeMeasureStyle(private val style: MeasurementFormatter.UnitStyle, private val provided: Boolean) {
    fun text(measurement: Measurement<*>): String {
        val shown = if (provided) measurement else natural(measurement, java.util.Locale.getDefault().country)
        val formatter = MeasurementFormatter()
        formatter.unitStyle = style
        formatter.unitOptions = listOf(MeasurementFormatter.UnitOptions.providedUnit)
        formatter.numberFormatter.maximumFractionDigits = if (provided) 6 else if (Math.abs(shown.value) >= 10) 0 else if (Math.abs(shown.value) >= 1) 1 else 2
        return formatter.string(shown)
    }
}

fun Measurement<*>.formatted(style: OneNativeMeasureStyle): String = style.text(this)

fun Measurement<*>.formatted(): String = OneNativeMeasureStyle(MeasurementFormatter.UnitStyle.medium, false).text(this)
