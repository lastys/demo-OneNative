package texts

data class MeetingText(val date: java.util.Date) {
    val short: String
        get() = styled(DateFormatter.Style.short, DateFormatter.Style.none)
    val long: String
        get() = this.styled(DateFormatter.Style.long, DateFormatter.Style.short)
    fun styled(day: DateFormatter.Style, time: DateFormatter.Style): String {
        val f = DateFormatter()
        f.dateStyle = day
        f.timeStyle = time
        return f.string(from = date)
    }
    fun picked(big: Boolean): String {
        return styled(if (big) DateFormatter.Style.full else DateFormatter.Style.medium, DateFormatter.Style.none)
    }
}

data class Money(val amount: Double) {
    val price: String
        get() = text(style = NumberFormatter.Style.currency)
    val percent: String
        get() = text(style = NumberFormatter.Style.percent, rounding = NumberFormatter.RoundingMode.down)
    fun text(style: NumberFormatter.Style, rounding: NumberFormatter.RoundingMode = NumberFormatter.RoundingMode.halfEven): String {
        val f = NumberFormatter()
        f.numberStyle = style
        f.roundingMode = rounding
        return f.string(from = amount) ?: ""
    }
}

val java.util.Date.tomorrow: java.util.Date
    get() = adding(1, Calendar.Component.day)
val java.util.Date.monthDay: Int
    get() = parts(listOf(Calendar.Component.month, Calendar.Component.day).toSet()).day ?: 0
fun java.util.Date.adding(n: Int, part: Calendar.Component): java.util.Date {
    return Calendar.current.date(byAdding = part, value = n, to = this) ?: this
}
fun java.util.Date.parts(set: Set<Calendar.Component>): DateComponents {
    return Calendar.current.dateComponents(set, from = this)
}
fun java.util.Date.text(style: DateFormatter.Style): String {
    return dateText(this, style = style, time = DateFormatter.Style.short)
}

enum class Spans {
    ;

    companion object {
        fun span(seconds: Double, style: DateComponentsFormatter.UnitsStyle): String {
            val f = DateComponentsFormatter()
            f.unitsStyle = style
            f.allowedUnits = listOf(Calendar.Component.hour, Calendar.Component.minute)
            return f.string(from = seconds) ?: ""
        }
        fun ago(d: java.util.Date, style: RelativeDateTimeFormatter.UnitsStyle, named: RelativeDateTimeFormatter.DateTimeStyle): String {
            val f = RelativeDateTimeFormatter()
            f.unitsStyle = style
            f.dateTimeStyle = named
            return f.localizedString(d, relativeTo = d.adding(3, Calendar.Component.day))
        }
        fun size(n: Long, style: ByteCountFormatter.CountStyle): String {
            return ByteCountFormatter.string(fromByteCount = n, countStyle = style)
        }
    }
}

data class Use(val `when`: java.util.Date) {
    val a: String
        get() = `when`.text(DateFormatter.Style.long)
    val b: java.util.Date
        get() = `when`.adding(2, Calendar.Component.month)
    val c: String
        get() = Spans.span(5400.0, DateComponentsFormatter.UnitsStyle.abbreviated)
    val d: String
        get() = Spans.span(5400.0, DateComponentsFormatter.UnitsStyle.full)
    val e: String
        get() = Spans.ago(`when`, style = RelativeDateTimeFormatter.UnitsStyle.short, named = RelativeDateTimeFormatter.DateTimeStyle.named)
    val g: String
        get() = Spans.size(2000, ByteCountFormatter.CountStyle.file)
    val h: String
        get() = dateText(`when`, style = DateFormatter.Style.short)
    val i: String
        get() = Money(amount = 3.0).text(style = NumberFormatter.Style.decimal)
}

data class Setup(val style: DateFormatter.Style, val part: Calendar.Component) {
    companion object {
        val brief = Setup(style = DateFormatter.Style.short, part = Calendar.Component.day)
        val monthly = Setup(style = DateFormatter.Style.long, part = Calendar.Component.month)
        fun named(n: String): Setup {
            return Setup(style = if (n == "x") DateFormatter.Style.full else DateFormatter.Style.none, part = Calendar.Component.year)
        }
    }
}

data class Member(val style: DateFormatter.Style = DateFormatter.Style.medium, val width: MeasurementFormatter.UnitStyle) {
    companion object {
        val one = Member(style = DateFormatter.Style.short, width = MeasurementFormatter.UnitStyle.long)
        val two = Member(width = MeasurementFormatter.UnitStyle.short)
    }
}

fun dateText(day: java.util.Date, style: DateFormatter.Style = DateFormatter.Style.medium, time: DateFormatter.Style = DateFormatter.Style.none): String {
    val f = DateFormatter()
    f.dateStyle = style
    f.timeStyle = time
    return f.string(from = day)
}

