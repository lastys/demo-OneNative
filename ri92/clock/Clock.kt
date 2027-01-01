package a

import java.time.DayOfWeek
import java.time.Duration
import java.time.LocalDate
import java.time.LocalDateTime
import java.time.LocalTime
import java.time.format.DateTimeFormatter
import java.time.format.TextStyle
import java.time.temporal.ChronoUnit
import java.util.Locale

data class Day(val date: LocalDate) {
    val epoch: Long get() = date.toEpochDay()
    val weekday: Int get() = date.dayOfWeek.value
    val dayOfYear: Int get() = date.dayOfYear
    val days: Int get() = date.lengthOfMonth()
    val isLeap: Boolean get() = date.isLeapYear
    val text: String get() = date.toString()
    val nextMonth: LocalDate get() = date.plusMonths(1)
    val monthEnd: LocalDate get() = date.withDayOfMonth(date.lengthOfMonth()).plusMonths(3)
    val lastYear: LocalDate get() = date.minusYears(1)
    val weeksAgo: LocalDate get() = date.minusWeeks(6)
    val isWeekend: Boolean get() = date.dayOfWeek == DayOfWeek.SATURDAY || date.dayOfWeek == DayOfWeek.SUNDAY
    val noon: LocalDateTime get() = date.atTime(12, 0)
    val monthsSince: Long get() = ChronoUnit.MONTHS.between(LocalDate.of(2000, 1, 31), date)
    val daysSince: Long get() = ChronoUnit.DAYS.between(LocalDate.of(2000, 1, 31), date)
}

data class Hour(val time: LocalTime) {
    val seconds: Int get() = time.toSecondOfDay()
    val text: String get() = time.toString()
    val later: LocalTime get() = time.plusMinutes(95)
    val earlier: LocalTime get() = time.minusHours(13)
    val half: LocalTime get() = time.plusSeconds(-30)
    val isMorning: Boolean get() = time.isBefore(LocalTime.NOON)
    val hoursToMidnight: Long get() = Duration.between(time, LocalTime.MAX).toHours()
    val tillNoon: String get() = Duration.between(time, LocalTime.NOON).toString()
}

data class Night(val start: LocalDateTime, val end: LocalDateTime) {
    val minutes: Long get() = Duration.between(start, end).toMinutes()
    val duration: String get() = Duration.between(start, end).toString()
    val hours: Long get() = ChronoUnit.HOURS.between(start, end)
    val middle: LocalDateTime get() = start.plusSeconds(Duration.between(start, end).dividedBy(2).seconds)
    val day: LocalDate get() = start.toLocalDate()
    val clock: LocalTime get() = end.toLocalTime()
    val isBefore: Boolean get() = start < end
    val text: String get() = start.toString()
}

data class Label(val at: LocalDateTime) {
    val long: String get() = at.format(DateTimeFormatter.ofPattern("EEEE, d MMMM yyyy", Locale.US))
    val short: String get() = at.format(DateTimeFormatter.ofPattern("EEE dd MMM yy 'at' h:mm a", Locale.US))
    val clock: String get() = at.toLocalTime().format(DateTimeFormatter.ofPattern("HH:mm:ss"))
    val iso: String get() = at.format(DateTimeFormatter.ISO_LOCAL_DATE_TIME)
    val isoDate: String get() = at.toLocalDate().format(DateTimeFormatter.ISO_LOCAL_DATE)
    val day: String get() = at.dayOfWeek.getDisplayName(TextStyle.SHORT, Locale.US)
    val narrow: String get() = at.dayOfWeek.getDisplayName(TextStyle.NARROW, Locale.US)
    val month: String get() = at.month.getDisplayName(TextStyle.FULL, Locale.US)
    val monthName: String get() = at.month.name
    val back: LocalDateTime get() = LocalDateTime.parse(at.toString())
    val time: LocalTime get() = LocalTime.parse(at.toLocalTime().toString())
    val tomorrow: LocalDateTime get() = at.plusDays(1).withHour(7).withMinute(30)
    val monday: Int get() = at.dayOfWeek.plus(3).value
}
