import Foundation

struct Day: Hashable {
    let date: LocalDate

    // from Day.epoch
    var epoch: Int64 {
        return self.date.toEpochDay()
    }

    // from Day.weekday
    var weekday: Int {
        return self.date.dayOfWeek.value
    }

    // from Day.dayOfYear
    var dayOfYear: Int {
        return self.date.dayOfYear
    }

    // from Day.days
    var days: Int {
        return self.date.lengthOfMonth()
    }

    // from Day.isLeap
    var isLeap: Bool {
        return self.date.isLeapYear
    }

    // from Day.text
    var text: String {
        return String(describing: self.date)
    }

    // from Day.nextMonth
    var nextMonth: LocalDate {
        return self.date.plusMonths(1)
    }

    // from Day.monthEnd
    var monthEnd: LocalDate {
        return self.date.withDayOfMonth(self.date.lengthOfMonth()).plusMonths(3)
    }

    // from Day.lastYear
    var lastYear: LocalDate {
        return self.date.minusYears(1)
    }

    // from Day.weeksAgo
    var weeksAgo: LocalDate {
        return self.date.minusWeeks(6)
    }

    // from Day.isWeekend
    var isWeekend: Bool {
        return self.date.dayOfWeek == DayOfWeek.SATURDAY || self.date.dayOfWeek == DayOfWeek.SUNDAY
    }

    // from Day.noon
    var noon: LocalDateTime {
        return self.date.atTime(12, 0)
    }

    // from Day.monthsSince
    var monthsSince: Int64 {
        return ChronoUnit.MONTHS.between(LocalDate.of(2000, 1, 31), self.date)
    }

    // from Day.daysSince
    var daysSince: Int64 {
        return ChronoUnit.DAYS.between(LocalDate.of(2000, 1, 31), self.date)
    }
}

struct Hour: Hashable {
    let time: LocalTime

    // from Hour.seconds
    var seconds: Int {
        return self.time.toSecondOfDay()
    }

    // from Hour.text
    var text: String {
        return String(describing: self.time)
    }

    // from Hour.later
    var later: LocalTime {
        return self.time.plusMinutes(95)
    }

    // from Hour.earlier
    var earlier: LocalTime {
        return self.time.minusHours(13)
    }

    // from Hour.half
    var half: LocalTime {
        return self.time.plusSeconds(-30)
    }

    // from Hour.isMorning
    var isMorning: Bool {
        return self.time.isBefore(LocalTime.NOON)
    }

    // from Hour.hoursToMidnight
    var hoursToMidnight: Int64 {
        return Duration.between(self.time, LocalTime.MAX).toHours()
    }

    // from Hour.tillNoon
    var tillNoon: String {
        Duration.between(time, LocalTime.NOON).toString()
    }
}

struct Night: Hashable {
    let start: LocalDateTime
    let end: LocalDateTime

    // from Night.minutes
    var minutes: Int64 {
        return Duration.between(self.start, self.end).toMinutes()
    }

    // from Night.duration
    var duration: String {
        Duration.between(start, end).toString()
    }

    // from Night.hours
    var hours: Int64 {
        return ChronoUnit.HOURS.between(self.start, self.end)
    }

    // from Night.middle
    var middle: LocalDateTime {
        return self.start.plusSeconds(Duration.between(self.start, self.end).dividedBy(2).seconds)
    }

    // from Night.day
    var day: LocalDate {
        return self.start.toLocalDate()
    }

    // from Night.clock
    var clock: LocalTime {
        return self.end.toLocalTime()
    }

    // from Night.isBefore
    var isBefore: Bool {
        return self.start < self.end
    }

    // from Night.text
    var text: String {
        return String(describing: self.start)
    }
}

struct Label: Hashable {
    let at: LocalDateTime

    // from Label.long
    var long: String {
        at.format(DateTimeFormatter.ofPattern("EEEE, d MMMM yyyy", Locale.US))
    }

    // from Label.short
    var short: String {
        at.format(DateTimeFormatter.ofPattern("EEE dd MMM yy 'at' h:mm a", Locale.US))
    }

    // from Label.clock
    var clock: String {
        return self.at.toLocalTime().format(DateTimeFormatter.ofPattern("HH:mm:ss"))
    }

    // from Label.iso
    var iso: String {
        return self.at.format(DateTimeFormatter.ISO_LOCAL_DATE_TIME)
    }

    // from Label.isoDate
    var isoDate: String {
        return self.at.toLocalDate().format(DateTimeFormatter.ISO_LOCAL_DATE)
    }

    // from Label.day
    var day: String {
        at.dayOfWeek.getDisplayName(DisplayStyle.SHORT, Locale.US)
    }

    // from Label.narrow
    var narrow: String {
        at.dayOfWeek.getDisplayName(DisplayStyle.NARROW, Locale.US)
    }

    // from Label.month
    var month: String {
        at.month.getDisplayName(DisplayStyle.FULL, Locale.US)
    }

    // from Label.monthName
    var monthName: String {
        return self.at.month.name
    }

    // from Label.back
    var back: LocalDateTime {
        return LocalDateTime.parse(String(describing: self.at))
    }

    // from Label.time
    var time: LocalTime {
        return LocalTime.parse(self.at.toLocalTime().toString())
    }

    // from Label.tomorrow
    var tomorrow: LocalDateTime {
        return self.at.plusDays(1).withHour(7).withMinute(30)
    }

    // from Label.monday
    var monday: Int {
        return self.at.dayOfWeek.plus(3).value
    }
}

