import Foundation

// java.time in Swift (OneNative, remaining-issues 92): a date or a time of day with no time zone, as the Kotlin has it. The names and the order of the arguments are Java's.
// A value Java answers with a DateTimeException (an hour 25, the 30th of February) stops the app here.

private func floorDiv(_ a: Int64, _ b: Int64) -> Int64 {
    let q = a / b
    return a % b != 0 && (a < 0) != (b < 0) ? q - 1 : q
}

private func floorMod(_ a: Int64, _ b: Int64) -> Int64 { a - floorDiv(a, b) * b }

private func padded(_ value: Int, _ width: Int) -> String {
    let digits = String(abs(value))
    return (value < 0 ? "-" : "") + String(repeating: "0", count: max(0, width - digits.count)) + digits
}

/// The languages `java.util.Locale` has a name for.
extension Locale {
    static let US = Locale(identifier: "en_US")
    static let UK = Locale(identifier: "en_GB")
    static let CANADA = Locale(identifier: "en_CA")
    static let ENGLISH = Locale(identifier: "en")
    static let FRANCE = Locale(identifier: "fr_FR")
    static let FRENCH = Locale(identifier: "fr")
    static let GERMANY = Locale(identifier: "de_DE")
    static let GERMAN = Locale(identifier: "de")
    static let ITALY = Locale(identifier: "it_IT")
    static let ITALIAN = Locale(identifier: "it")
    static let JAPAN = Locale(identifier: "ja_JP")
    static let JAPANESE = Locale(identifier: "ja")
    static let KOREA = Locale(identifier: "ko_KR")
    static let KOREAN = Locale(identifier: "ko")
    static let CHINA = Locale(identifier: "zh_CN")
    static let CHINESE = Locale(identifier: "zh")
    static let ROOT = Locale(identifier: "en_US_POSIX")
    static func getDefault() -> Locale { .current }
}

/// `FULL` is Monday, `SHORT` is Mon, `NARROW` is M (Java's `java.time.format.TextStyle`).
enum DisplayStyle {
    case FULL, FULL_STANDALONE, SHORT, SHORT_STANDALONE, NARROW, NARROW_STANDALONE
}

enum DayOfWeek: Int, CaseIterable, Comparable {
    case MONDAY = 1, TUESDAY, WEDNESDAY, THURSDAY, FRIDAY, SATURDAY, SUNDAY

    static func of(_ value: Int) -> DayOfWeek { DayOfWeek(rawValue: value)! }
    static func < (a: DayOfWeek, b: DayOfWeek) -> Bool { a.rawValue < b.rawValue }

    /// 1 for Monday to 7 for Sunday.
    var value: Int { rawValue }
    var ordinal: Int { rawValue - 1 }
    var name: String { String(describing: self) }

    func plus(_ days: Int64) -> DayOfWeek { .of(Int(floorMod(Int64(ordinal) + days, 7)) + 1) }
    func minus(_ days: Int64) -> DayOfWeek { plus(-days) }

    func getDisplayName(_ style: DisplayStyle, _ locale: Locale = .current) -> String {
        var calendar = Calendar(identifier: .gregorian)
        calendar.locale = locale
        let sundayFirst = rawValue % 7
        switch style {
        case .FULL: return calendar.weekdaySymbols[sundayFirst]
        case .FULL_STANDALONE: return calendar.standaloneWeekdaySymbols[sundayFirst]
        case .SHORT: return calendar.shortWeekdaySymbols[sundayFirst]
        case .SHORT_STANDALONE: return calendar.shortStandaloneWeekdaySymbols[sundayFirst]
        case .NARROW: return calendar.veryShortWeekdaySymbols[sundayFirst]
        case .NARROW_STANDALONE: return calendar.veryShortStandaloneWeekdaySymbols[sundayFirst]
        }
    }
}

enum Month: Int, CaseIterable, Comparable {
    case JANUARY = 1, FEBRUARY, MARCH, APRIL, MAY, JUNE, JULY, AUGUST, SEPTEMBER, OCTOBER, NOVEMBER, DECEMBER

    static func of(_ value: Int) -> Month { Month(rawValue: value)! }
    static func < (a: Month, b: Month) -> Bool { a.rawValue < b.rawValue }

    /// 1 for January to 12 for December.
    var value: Int { rawValue }
    var ordinal: Int { rawValue - 1 }
    var name: String { String(describing: self) }

    func plus(_ months: Int64) -> Month { .of(Int(floorMod(Int64(ordinal) + months, 12)) + 1) }
    func minus(_ months: Int64) -> Month { plus(-months) }

    func length(_ leapYear: Bool) -> Int {
        switch self {
        case .FEBRUARY: return leapYear ? 29 : 28
        case .APRIL, .JUNE, .SEPTEMBER, .NOVEMBER: return 30
        default: return 31
        }
    }

    func getDisplayName(_ style: DisplayStyle, _ locale: Locale = .current) -> String {
        var calendar = Calendar(identifier: .gregorian)
        calendar.locale = locale
        switch style {
        case .FULL: return calendar.monthSymbols[ordinal]
        case .FULL_STANDALONE: return calendar.standaloneMonthSymbols[ordinal]
        case .SHORT: return calendar.shortMonthSymbols[ordinal]
        case .SHORT_STANDALONE: return calendar.shortStandaloneMonthSymbols[ordinal]
        case .NARROW: return calendar.veryShortMonthSymbols[ordinal]
        case .NARROW_STANDALONE: return calendar.veryShortStandaloneMonthSymbols[ordinal]
        }
    }
}

/// A number of a month, or the month itself (`LocalDate.of(2024, 5, 1)`, `LocalDate.of(2024, Month.MAY, 1)`).
protocol MonthOfYear {
    var monthNumber: Int { get }
}

extension Int: MonthOfYear {
    var monthNumber: Int { self }
}

extension Month: MonthOfYear {
    var monthNumber: Int { rawValue }
}

struct LocalTime: Hashable, Comparable, CustomStringConvertible {
    let hour: Int
    let minute: Int
    let second: Int
    let nano: Int

    static let MIDNIGHT = LocalTime.of(0, 0)
    static let NOON = LocalTime.of(12, 0)
    static let MIN = LocalTime.of(0, 0)
    static let MAX = LocalTime.of(23, 59, 59, 999_999_999)

    static func of(_ hour: Int, _ minute: Int, _ second: Int = 0, _ nano: Int = 0) -> LocalTime {
        precondition((0..<24).contains(hour) && (0..<60).contains(minute) && (0..<60).contains(second) && (0..<1_000_000_000).contains(nano), "not a time of day: \(hour):\(minute):\(second)")
        return LocalTime(hour: hour, minute: minute, second: second, nano: nano)
    }

    static func ofSecondOfDay(_ second: Int64) -> LocalTime { ofNanoOfDay(second * 1_000_000_000) }

    static func ofNanoOfDay(_ nanos: Int64) -> LocalTime {
        let seconds = Int(nanos / 1_000_000_000)
        return .of(seconds / 3600, seconds / 60 % 60, seconds % 60, Int(nanos % 1_000_000_000))
    }

    static func now() -> LocalTime { LocalDateTime.now().toLocalTime() }

    /// `10:15`, `10:15:30` or `10:15:30.123`.
    static func parse(_ text: String) -> LocalTime {
        let parts = text.split(separator: ":").map(String.init)
        let seconds = parts.count > 2 ? parts[2].split(separator: ".").map(String.init) : ["0"]
        let fraction = seconds.count > 1 ? seconds[1].padding(toLength: 9, withPad: "0", startingAt: 0) : "0"
        return .of(Int(parts[0])!, Int(parts[1])!, Int(seconds[0])!, Int(fraction)!)
    }

    static func < (a: LocalTime, b: LocalTime) -> Bool { a.toNanoOfDay() < b.toNanoOfDay() }

    func toSecondOfDay() -> Int { hour * 3600 + minute * 60 + second }
    func toNanoOfDay() -> Int64 { Int64(toSecondOfDay()) * 1_000_000_000 + Int64(nano) }

    /// Goes round midnight, as Java's does.
    func plusNanos(_ nanos: Int64) -> LocalTime { .ofNanoOfDay(floorMod(toNanoOfDay() + nanos % 86_400_000_000_000, 86_400_000_000_000)) }
    func plusSeconds(_ seconds: Int64) -> LocalTime { plusNanos(seconds % 86_400 * 1_000_000_000) }
    func plusMinutes(_ minutes: Int64) -> LocalTime { plusSeconds(minutes % 1440 * 60) }
    func plusHours(_ hours: Int64) -> LocalTime { plusSeconds(hours % 24 * 3600) }
    func minusSeconds(_ seconds: Int64) -> LocalTime { plusSeconds(-seconds) }
    func minusMinutes(_ minutes: Int64) -> LocalTime { plusMinutes(-minutes) }
    func minusHours(_ hours: Int64) -> LocalTime { plusHours(-hours) }

    func withHour(_ hour: Int) -> LocalTime { .of(hour, minute, second, nano) }
    func withMinute(_ minute: Int) -> LocalTime { .of(hour, minute, second, nano) }
    func withSecond(_ second: Int) -> LocalTime { .of(hour, minute, second, nano) }
    func withNano(_ nano: Int) -> LocalTime { .of(hour, minute, second, nano) }

    func isBefore(_ other: LocalTime) -> Bool { self < other }
    func isAfter(_ other: LocalTime) -> Bool { self > other }
    func compareTo(_ other: LocalTime) -> Int { self < other ? -1 : self == other ? 0 : 1 }
    func atDate(_ date: LocalDate) -> LocalDateTime { .of(date, self) }
    func format(_ formatter: DateTimeFormatter) -> String { formatter.format(atDate(.ofEpochDay(0))) }

    var description: String {
        var text = padded(hour, 2) + ":" + padded(minute, 2)
        if second > 0 || nano > 0 { text += ":" + padded(second, 2) }
        if nano > 0 { text += "." + (nano % 1_000_000 == 0 ? padded(nano / 1_000_000, 3) : nano % 1000 == 0 ? padded(nano / 1000, 6) : padded(nano, 9)) }
        return text
    }

    func toString() -> String { description }
}

struct LocalDate: Hashable, Comparable, CustomStringConvertible {
    let year: Int
    let monthValue: Int
    let dayOfMonth: Int

    static func of(_ year: Int, _ month: MonthOfYear, _ day: Int) -> LocalDate {
        precondition((1...12).contains(month.monthNumber) && day >= 1 && day <= Month.of(month.monthNumber).length(isLeap(year)), "not a date: \(year)-\(month.monthNumber)-\(day)")
        return LocalDate(year: year, monthValue: month.monthNumber, dayOfMonth: day)
    }

    /// The days since 1970-01-01, in the proleptic Gregorian calendar.
    static func ofEpochDay(_ epochDay: Int64) -> LocalDate {
        let z = epochDay + 719_468
        let era = floorDiv(z, 146_097)
        let dayOfEra = z - era * 146_097
        let yearOfEra = (dayOfEra - dayOfEra / 1460 + dayOfEra / 36_524 - dayOfEra / 146_096) / 365
        let dayOfYear = dayOfEra - (365 * yearOfEra + yearOfEra / 4 - yearOfEra / 100)
        let shifted = (5 * dayOfYear + 2) / 153
        let month = shifted < 10 ? shifted + 3 : shifted - 9
        let year = yearOfEra + era * 400 + (month <= 2 ? 1 : 0)
        return LocalDate(year: Int(year), monthValue: Int(month), dayOfMonth: Int(dayOfYear - (153 * shifted + 2) / 5 + 1))
    }

    static func now() -> LocalDate { LocalDateTime.now().toLocalDate() }

    /// `2007-12-03`.
    static func parse(_ text: String) -> LocalDate {
        let parts = text.split(separator: "-").map { Int($0)! }
        return .of(parts[0], parts[1], parts[2])
    }

    private static func isLeap(_ year: Int) -> Bool { year % 4 == 0 && (year % 100 != 0 || year % 400 == 0) }

    static func < (a: LocalDate, b: LocalDate) -> Bool { a.toEpochDay() < b.toEpochDay() }

    func toEpochDay() -> Int64 {
        let y = Int64(monthValue <= 2 ? year - 1 : year)
        let era = floorDiv(y, 400)
        let yearOfEra = y - era * 400
        let shifted = Int64(monthValue > 2 ? monthValue - 3 : monthValue + 9)
        let dayOfYear = (153 * shifted + 2) / 5 + Int64(dayOfMonth) - 1
        return era * 146_097 + yearOfEra * 365 + yearOfEra / 4 - yearOfEra / 100 + dayOfYear - 719_468
    }

    var month: Month { .of(monthValue) }
    var isLeapYear: Bool { LocalDate.isLeap(year) }
    var dayOfWeek: DayOfWeek { .of(Int(floorMod(toEpochDay() + 3, 7)) + 1) }
    var dayOfYear: Int { Int(toEpochDay() - LocalDate(year: year, monthValue: 1, dayOfMonth: 1).toEpochDay()) + 1 }
    func lengthOfMonth() -> Int { month.length(isLeapYear) }
    func lengthOfYear() -> Int { isLeapYear ? 366 : 365 }

    func plusDays(_ days: Int64) -> LocalDate { .ofEpochDay(toEpochDay() + days) }
    func plusWeeks(_ weeks: Int64) -> LocalDate { plusDays(weeks * 7) }

    /// The same day of the month, or its last one where the month is shorter.
    func plusMonths(_ months: Int64) -> LocalDate {
        let count = Int64(year) * 12 + Int64(monthValue - 1) + months
        let (y, m) = (Int(floorDiv(count, 12)), Int(floorMod(count, 12)) + 1)
        return .of(y, m, min(dayOfMonth, Month.of(m).length(LocalDate.isLeap(y))))
    }

    func plusYears(_ years: Int64) -> LocalDate { plusMonths(years * 12) }
    func minusDays(_ days: Int64) -> LocalDate { plusDays(-days) }
    func minusWeeks(_ weeks: Int64) -> LocalDate { plusWeeks(-weeks) }
    func minusMonths(_ months: Int64) -> LocalDate { plusMonths(-months) }
    func minusYears(_ years: Int64) -> LocalDate { plusYears(-years) }

    func withDayOfMonth(_ day: Int) -> LocalDate { .of(year, monthValue, day) }
    func withMonth(_ month: Int) -> LocalDate { .of(year, month, min(dayOfMonth, Month.of(month).length(isLeapYear))) }
    func withYear(_ year: Int) -> LocalDate { .of(year, monthValue, min(dayOfMonth, month.length(LocalDate.isLeap(year)))) }

    func isBefore(_ other: LocalDate) -> Bool { self < other }
    func isAfter(_ other: LocalDate) -> Bool { self > other }
    func isEqual(_ other: LocalDate) -> Bool { self == other }
    func compareTo(_ other: LocalDate) -> Int { self < other ? -1 : self == other ? 0 : 1 }

    func atStartOfDay() -> LocalDateTime { .of(self, .MIDNIGHT) }
    func atTime(_ time: LocalTime) -> LocalDateTime { .of(self, time) }
    func atTime(_ hour: Int, _ minute: Int) -> LocalDateTime { .of(self, .of(hour, minute)) }
    func format(_ formatter: DateTimeFormatter) -> String { formatter.format(atStartOfDay()) }

    var description: String { padded(year, 4) + "-" + padded(monthValue, 2) + "-" + padded(dayOfMonth, 2) }
    func toString() -> String { description }
}

struct LocalDateTime: Hashable, Comparable, CustomStringConvertible {
    private let date: LocalDate
    private let time: LocalTime

    private init(date: LocalDate, time: LocalTime) {
        self.date = date
        self.time = time
    }

    static func of(_ date: LocalDate, _ time: LocalTime) -> LocalDateTime { LocalDateTime(date: date, time: time) }

    static func of(_ year: Int, _ month: MonthOfYear, _ day: Int, _ hour: Int, _ minute: Int, _ second: Int = 0, _ nano: Int = 0) -> LocalDateTime {
        LocalDateTime(date: .of(year, month, day), time: .of(hour, minute, second, nano))
    }

    /// The date and time on the device's clock, in its time zone.
    static func now() -> LocalDateTime {
        let now = Date()
        let local = now.timeIntervalSince1970 + Double(TimeZone.current.secondsFromGMT(for: now))
        let seconds = Int64(local.rounded(.down))
        let nano = min(999_999, Int((local - Double(seconds)) * 1_000_000)) * 1000
        return ofEpochSecond(seconds, nano)
    }

    fileprivate static func ofEpochSecond(_ second: Int64, _ nano: Int) -> LocalDateTime {
        LocalDateTime(date: .ofEpochDay(floorDiv(second, 86_400)), time: .ofNanoOfDay(floorMod(second, 86_400) * 1_000_000_000 + Int64(nano)))
    }

    /// `2007-12-03T10:15:30`.
    static func parse(_ text: String) -> LocalDateTime {
        let parts = text.split(separator: "T").map(String.init)
        return LocalDateTime(date: .parse(parts[0]), time: .parse(parts[1]))
    }

    static func < (a: LocalDateTime, b: LocalDateTime) -> Bool { a.date == b.date ? a.time < b.time : a.date < b.date }

    /// The seconds since 1970-01-01T00:00, without a time zone.
    fileprivate var epochSecond: Int64 { date.toEpochDay() * 86_400 + Int64(time.toSecondOfDay()) }

    var year: Int { date.year }
    var month: Month { date.month }
    var monthValue: Int { date.monthValue }
    var dayOfMonth: Int { date.dayOfMonth }
    var dayOfWeek: DayOfWeek { date.dayOfWeek }
    var dayOfYear: Int { date.dayOfYear }
    var hour: Int { time.hour }
    var minute: Int { time.minute }
    var second: Int { time.second }
    var nano: Int { time.nano }

    func toLocalDate() -> LocalDate { date }
    func toLocalTime() -> LocalTime { time }

    func plusDays(_ days: Int64) -> LocalDateTime { .of(date.plusDays(days), time) }
    func plusWeeks(_ weeks: Int64) -> LocalDateTime { .of(date.plusWeeks(weeks), time) }
    func plusMonths(_ months: Int64) -> LocalDateTime { .of(date.plusMonths(months), time) }
    func plusYears(_ years: Int64) -> LocalDateTime { .of(date.plusYears(years), time) }
    func plusSeconds(_ seconds: Int64) -> LocalDateTime { .ofEpochSecond(epochSecond + seconds, nano) }
    func plusMinutes(_ minutes: Int64) -> LocalDateTime { plusSeconds(minutes * 60) }
    func plusHours(_ hours: Int64) -> LocalDateTime { plusSeconds(hours * 3600) }
    func minusDays(_ days: Int64) -> LocalDateTime { plusDays(-days) }
    func minusWeeks(_ weeks: Int64) -> LocalDateTime { plusWeeks(-weeks) }
    func minusMonths(_ months: Int64) -> LocalDateTime { plusMonths(-months) }
    func minusYears(_ years: Int64) -> LocalDateTime { plusYears(-years) }
    func minusSeconds(_ seconds: Int64) -> LocalDateTime { plusSeconds(-seconds) }
    func minusMinutes(_ minutes: Int64) -> LocalDateTime { plusMinutes(-minutes) }
    func minusHours(_ hours: Int64) -> LocalDateTime { plusHours(-hours) }

    func withDayOfMonth(_ day: Int) -> LocalDateTime { .of(date.withDayOfMonth(day), time) }
    func withMonth(_ month: Int) -> LocalDateTime { .of(date.withMonth(month), time) }
    func withYear(_ year: Int) -> LocalDateTime { .of(date.withYear(year), time) }
    func withHour(_ hour: Int) -> LocalDateTime { .of(date, time.withHour(hour)) }
    func withMinute(_ minute: Int) -> LocalDateTime { .of(date, time.withMinute(minute)) }
    func withSecond(_ second: Int) -> LocalDateTime { .of(date, time.withSecond(second)) }
    func withNano(_ nano: Int) -> LocalDateTime { .of(date, time.withNano(nano)) }

    func isBefore(_ other: LocalDateTime) -> Bool { self < other }
    func isAfter(_ other: LocalDateTime) -> Bool { self > other }
    func isEqual(_ other: LocalDateTime) -> Bool { self == other }
    func compareTo(_ other: LocalDateTime) -> Int { self < other ? -1 : self == other ? 0 : 1 }
    func format(_ formatter: DateTimeFormatter) -> String { formatter.format(self) }

    var description: String { date.description + "T" + time.description }
    func toString() -> String { description }
}

/// What a `Duration` or a `ChronoUnit` can be measured between.
protocol TimePoint {
    var nanosOfDay: Int64 { get }
    var epochDay: Int64 { get }
    /// The seconds of the whole, for a length of time.
    var wholeSeconds: Int64 { get }
}

extension LocalTime: TimePoint {
    var nanosOfDay: Int64 { toNanoOfDay() }
    var epochDay: Int64 { 0 }
    var wholeSeconds: Int64 { Int64(toSecondOfDay()) }
}

extension LocalDate: TimePoint {
    var nanosOfDay: Int64 { 0 }
    var epochDay: Int64 { toEpochDay() }
    var wholeSeconds: Int64 { toEpochDay() * 86_400 }
}

extension LocalDateTime: TimePoint {
    var nanosOfDay: Int64 { time.toNanoOfDay() }
    var epochDay: Int64 { date.toEpochDay() }
    var wholeSeconds: Int64 { epochSecond }
}

/// Java's `Duration`: whole seconds, and nanoseconds from 0 to 999,999,999 on top. (Swift has a `Duration` of its own, which is `Swift.Duration` in this app.)
struct Duration: Hashable, Comparable, CustomStringConvertible {
    let seconds: Int64
    let nano: Int

    static let ZERO = Duration(seconds: 0, nano: 0)

    private static func make(_ seconds: Int64, _ nanos: Int64) -> Duration {
        Duration(seconds: seconds + floorDiv(nanos, 1_000_000_000), nano: Int(floorMod(nanos, 1_000_000_000)))
    }

    static func between<Point: TimePoint>(_ start: Point, _ end: Point) -> Duration {
        make(end.wholeSeconds - start.wholeSeconds, end.nanosOfDay % 1_000_000_000 - start.nanosOfDay % 1_000_000_000)
    }

    static func ofDays(_ days: Int64) -> Duration { make(days * 86_400, 0) }
    static func ofHours(_ hours: Int64) -> Duration { make(hours * 3600, 0) }
    static func ofMinutes(_ minutes: Int64) -> Duration { make(minutes * 60, 0) }
    static func ofSeconds(_ seconds: Int64) -> Duration { make(seconds, 0) }
    static func ofMillis(_ millis: Int64) -> Duration { make(floorDiv(millis, 1000), floorMod(millis, 1000) * 1_000_000) }
    static func ofNanos(_ nanos: Int64) -> Duration { make(0, nanos) }

    static func < (a: Duration, b: Duration) -> Bool { a.seconds == b.seconds ? a.nano < b.nano : a.seconds < b.seconds }

    var isZero: Bool { seconds == 0 && nano == 0 }
    var isNegative: Bool { seconds < 0 }

    /// The whole seconds towards zero, which is what Java's larger units are counted from.
    private var secondsTowardsZero: Int64 { seconds < 0 && nano > 0 ? seconds + 1 : seconds }

    // Java counts days, hours and minutes from the stored seconds (`-90.5 s` is `-91 s + 0.5 s`).
    func toDays() -> Int64 { seconds / 86_400 }
    func toHours() -> Int64 { seconds / 3600 }
    func toMinutes() -> Int64 { seconds / 60 }
    func toSeconds() -> Int64 { seconds }
    func toMillis() -> Int64 { toNanos() / 1_000_000 }
    func toNanos() -> Int64 { secondsTowardsZero * 1_000_000_000 + Int64(seconds < 0 && nano > 0 ? nano - 1_000_000_000 : nano) }

    func plus(_ other: Duration) -> Duration { .make(seconds + other.seconds, Int64(nano + other.nano)) }
    func minus(_ other: Duration) -> Duration { .make(seconds - other.seconds, Int64(nano - other.nano)) }
    func plusSeconds(_ seconds: Int64) -> Duration { plus(.ofSeconds(seconds)) }
    func plusMinutes(_ minutes: Int64) -> Duration { plus(.ofMinutes(minutes)) }
    func plusHours(_ hours: Int64) -> Duration { plus(.ofHours(hours)) }
    func plusMillis(_ millis: Int64) -> Duration { plus(.ofMillis(millis)) }
    func multipliedBy(_ factor: Int64) -> Duration { .make(seconds * factor, Int64(nano) * factor) }
    func dividedBy(_ divisor: Int64) -> Duration { .ofNanos(toNanos() / divisor) }
    func negated() -> Duration { .make(-seconds, -Int64(nano)) }
    func abs() -> Duration { isNegative ? negated() : self }
    func compareTo(_ other: Duration) -> Int { self < other ? -1 : self == other ? 0 : 1 }

    /// ISO 8601, as Java writes it: `PT8H6M12.345S`.
    var description: String {
        if isZero { return "PT0S" }
        let whole = secondsTowardsZero
        let (hours, minutes, rest) = (whole / 3600, whole % 3600 / 60, whole % 60)
        var text = "PT" + (hours != 0 ? "\(hours)H" : "") + (minutes != 0 ? "\(minutes)M" : "")
        if rest == 0 && nano == 0 { return text }
        let fraction = seconds < 0 && nano > 0 ? 1_000_000_000 - nano : nano
        text += seconds < 0 && rest == 0 && fraction > 0 ? "-0" : "\(rest)"
        if fraction > 0 {
            var digits = padded(fraction, 9)
            while digits.hasSuffix("0") { digits.removeLast() }
            text += "." + digits
        }
        return text + "S"
    }

    func toString() -> String { description }
}

enum ChronoUnit {
    case NANOS, MICROS, MILLIS, SECONDS, MINUTES, HOURS, HALF_DAYS, DAYS, WEEKS, MONTHS, YEARS

    /// The whole units from `start` to `end`, towards zero.
    func between<Point: TimePoint>(_ start: Point, _ end: Point) -> Int64 {
        switch self {
        case .NANOS: return ChronoUnit.nanosBetween(start, end)
        case .MICROS: return ChronoUnit.nanosBetween(start, end) / 1000
        case .MILLIS: return ChronoUnit.nanosBetween(start, end) / 1_000_000
        case .SECONDS: return ChronoUnit.nanosBetween(start, end) / 1_000_000_000
        case .MINUTES: return ChronoUnit.nanosBetween(start, end) / 60_000_000_000
        case .HOURS: return ChronoUnit.nanosBetween(start, end) / 3_600_000_000_000
        case .HALF_DAYS: return ChronoUnit.nanosBetween(start, end) / 43_200_000_000_000
        case .DAYS: return ChronoUnit.daysBetween(start, end)
        case .WEEKS: return ChronoUnit.daysBetween(start, end) / 7
        case .MONTHS: return ChronoUnit.monthsBetween(start, end)
        case .YEARS: return ChronoUnit.monthsBetween(start, end) / 12
        }
    }

    private static func nanosBetween<Point: TimePoint>(_ start: Point, _ end: Point) -> Int64 {
        (end.epochDay - start.epochDay) * 86_400_000_000_000 + end.nanosOfDay - start.nanosOfDay
    }

    private static func daysBetween<Point: TimePoint>(_ start: Point, _ end: Point) -> Int64 {
        let days = end.epochDay - start.epochDay
        if days > 0 && end.nanosOfDay < start.nanosOfDay { return days - 1 }
        if days < 0 && end.nanosOfDay > start.nanosOfDay { return days + 1 }
        return days
    }

    private static func monthsBetween<Point: TimePoint>(_ start: Point, _ end: Point) -> Int64 {
        let first = LocalDate.ofEpochDay(start.epochDay)
        let last = LocalDate.ofEpochDay(start.epochDay + daysBetween(start, end))
        func packed(_ date: LocalDate) -> Int64 { (Int64(date.year) * 12 + Int64(date.monthValue - 1)) * 32 + Int64(date.dayOfMonth) }
        return (packed(last) - packed(first)) / 32
    }
}

/// Java's `DateTimeFormatter`, for a pattern of the letters Foundation has too (`yyyy-MM-dd`, `EEE d MMM`, `h:mm a`).
struct DateTimeFormatter {
    private let pattern: String?
    private let locale: Locale
    private let iso: ((LocalDateTime) -> String)?

    static let ISO_LOCAL_DATE = DateTimeFormatter(pattern: nil, locale: .current, iso: { $0.toLocalDate().description })
    static let ISO_LOCAL_TIME = DateTimeFormatter(pattern: nil, locale: .current, iso: { isoTime($0.toLocalTime()) })
    static let ISO_LOCAL_DATE_TIME = DateTimeFormatter(pattern: nil, locale: .current, iso: { $0.toLocalDate().description + "T" + isoTime($0.toLocalTime()) })

    /// The seconds are always written, and the fraction without its last zeros.
    private static func isoTime(_ time: LocalTime) -> String {
        var text = padded(time.hour, 2) + ":" + padded(time.minute, 2) + ":" + padded(time.second, 2)
        if time.nano > 0 {
            var digits = padded(time.nano, 9)
            while digits.hasSuffix("0") { digits.removeLast() }
            text += "." + digits
        }
        return text
    }

    static func ofPattern(_ pattern: String, _ locale: Locale = .current) -> DateTimeFormatter {
        // Java's `u` is the year Foundation writes `y`; what stands between quotes is text
        var (foundation, quoted) = ("", false)
        for letter in pattern {
            if letter == "'" { quoted.toggle() }
            foundation.append(letter == "u" && !quoted ? "y" : letter)
        }
        return DateTimeFormatter(pattern: foundation, locale: locale, iso: nil)
    }

    func withLocale(_ locale: Locale) -> DateTimeFormatter { DateTimeFormatter(pattern: pattern, locale: locale, iso: iso) }

    func format(_ value: LocalDateTime) -> String {
        if let iso { return iso(value) }
        let formatter = DateFormatter()
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.locale = locale
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        formatter.dateFormat = pattern
        return formatter.string(from: Date(timeIntervalSince1970: Double(value.wholeSeconds) + Double(value.nano) / 1_000_000_000))
    }

    func format(_ value: LocalDate) -> String { format(value.atStartOfDay()) }
    func format(_ value: LocalTime) -> String { format(value.atDate(.ofEpochDay(0))) }
}
