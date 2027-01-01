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

