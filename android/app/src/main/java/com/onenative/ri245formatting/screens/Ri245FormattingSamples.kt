package com.onenative.ri245formatting.screens

data class Ri245Sample(val id: String, val text: String)

enum class Ri245Samples {
    ;

    companion object {
        val languages = listOf("en_US", "km_KH", "de_DE")
        val moment = java.util.Date(1_794_580_245 * 1000L)
        val threeDaysEarlier = java.util.Date(1_794_321_045 * 1000L)
        fun code(language: String): String {
            return language.take(2)
        }
        fun all(): List<Ri245Sample> {
            var rows: List<Ri245Sample> = emptyList()
            for (language in languages) {
                val locale = java.util.Locale.forLanguageTag(language.replace('_', '-'))
                val short = code(language)
                rows += Ri245Sample(id = "1a ${short} currency", text = currency(1234.5, locale))
                rows += Ri245Sample(id = "1b ${short} relative", text = relative(locale))
                rows += Ri245Sample(id = "1c ${short} words", text = words(42, locale))
                rows += Ri245Sample(id = "1d ${short} ordinal", text = ordinal(3, locale))
                rows += Ri245Sample(id = "1e ${short} zone +7", text = inZone(25200, locale))
                rows += Ri245Sample(id = "2a ${short} measure", text = distance(1500.0, locale))
                rows += Ri245Sample(id = "2b ${short} relative short", text = relativeShort(locale))
                rows += Ri245Sample(id = "2c ${short} narrow style", text = threeDaysEarlier.formatted(OneNativeDateStyle.relative(false, RelativeDateTimeFormatter.UnitsStyle.abbreviated).locale(locale)))
                rows += Ri245Sample(id = "2d ${short} bytes", text = bytes(1_536_000, locale))
                rows += Ri245Sample(id = "5a ${short} list", text = listOf("Kep", "Kampot", "Takeo").formatted(OneNativeListStyle("and", "standard").locale(locale)))
                rows += Ri245Sample(id = "5b ${short} interval", text = OneNativeDateStyle.parts().show("d").show("MMMM").locale(locale).interval(threeDaysEarlier, moment))
            }
            rows += Ri245Sample(id = "2e zero pad", text = durationPadded(3605.0))
            rows += Ri245Sample(id = "2f zero drop all", text = durationDropAll(3605.0))
            rows += Ri245Sample(id = "2g zero default", text = durationDefault(3605.0))
            rows += Ri245Sample(id = "5c verbatim", text = moment.formatted(OneNativeVerbatimStyle("y-MM-dd HH:mm", timeZoneOffset(0))))
            return rows
        }
        fun currency(value: Double, locale: java.util.Locale): String {
            val formatter = NumberFormatter()
            formatter.numberStyle = NumberFormatter.Style.currency
            formatter.currencyCode = "USD"
            formatter.locale = locale
            return formatter.string(from = value) ?: ""
        }
        fun relative(locale: java.util.Locale): String {
            val formatter = RelativeDateTimeFormatter()
            formatter.unitsStyle = RelativeDateTimeFormatter.UnitsStyle.full
            formatter.locale = locale
            return formatter.localizedString(threeDaysEarlier, relativeTo = moment)
        }
        fun relativeShort(locale: java.util.Locale): String {
            val formatter = RelativeDateTimeFormatter()
            formatter.unitsStyle = RelativeDateTimeFormatter.UnitsStyle.abbreviated
            formatter.locale = locale
            return formatter.localizedString(threeDaysEarlier, relativeTo = moment)
        }
        fun words(value: Int, locale: java.util.Locale): String {
            val formatter = NumberFormatter()
            formatter.numberStyle = NumberFormatter.Style.spellOut
            formatter.locale = locale
            return formatter.string(from = value) ?: ""
        }
        fun ordinal(value: Int, locale: java.util.Locale): String {
            val formatter = NumberFormatter()
            formatter.numberStyle = NumberFormatter.Style.ordinal
            formatter.locale = locale
            return formatter.string(from = value) ?: ""
        }
        fun inZone(seconds: Int, locale: java.util.Locale): String {
            val formatter = DateFormatter()
            formatter.dateStyle = DateFormatter.Style.medium
            formatter.timeStyle = DateFormatter.Style.short
            formatter.timeZone = timeZoneOffset(seconds)
            formatter.locale = locale
            return formatter.string(from = moment)
        }
        fun distance(meters: Double, locale: java.util.Locale): String {
            val formatter = MeasurementFormatter()
            formatter.unitOptions = listOf(MeasurementFormatter.UnitOptions.naturalScale)
            formatter.unitStyle = MeasurementFormatter.UnitStyle.short
            formatter.locale = locale
            return formatter.string(from = Measurement(value = meters, unit = UnitLength.meters))
        }
        fun bytes(count: Long, locale: java.util.Locale): String {
            val formatter = ByteCountFormatter()
            formatter.countStyle = ByteCountFormatter.CountStyle.file
            return formatter.string(fromByteCount = count) + " / " + count.formatted(OneNativeByteStyle(ByteCountFormatter.CountStyle.file, true).locale(locale))
        }
        fun durationPadded(seconds: Double): String {
            val formatter = DateComponentsFormatter()
            formatter.allowedUnits = listOf(Calendar.Component.hour, Calendar.Component.minute, Calendar.Component.second)
            formatter.unitsStyle = DateComponentsFormatter.UnitsStyle.positional
            formatter.zeroFormattingBehavior = listOf(DateComponentsFormatter.ZeroFormattingBehavior.pad)
            return formatter.string(from = seconds) ?: ""
        }
        fun durationDropAll(seconds: Double): String {
            val formatter = DateComponentsFormatter()
            formatter.allowedUnits = listOf(Calendar.Component.hour, Calendar.Component.minute, Calendar.Component.second)
            formatter.unitsStyle = DateComponentsFormatter.UnitsStyle.positional
            formatter.zeroFormattingBehavior = listOf(DateComponentsFormatter.ZeroFormattingBehavior.dropAll)
            return formatter.string(from = seconds) ?: ""
        }
        fun durationDefault(seconds: Double): String {
            val formatter = DateComponentsFormatter()
            formatter.allowedUnits = listOf(Calendar.Component.hour, Calendar.Component.minute, Calendar.Component.second)
            formatter.unitsStyle = DateComponentsFormatter.UnitsStyle.positional
            formatter.zeroFormattingBehavior = listOf(DateComponentsFormatter.ZeroFormattingBehavior.default)
            return formatter.string(from = seconds) ?: ""
        }
    }
}

