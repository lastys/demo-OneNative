// Remaining-issues 31: logic parity vectors, written by `OneNative logic`. Compile with the project's own Foundation-only files.
import Foundation

func onenativeQuote(_ s: String) -> String {
    var r = "\""
    for u in s.unicodeScalars {
        if u == "\"" { r += "\\\"" } else if u == "\\" { r += "\\\\" }
        else if u.value < 0x20 || u.value > 0x7E { r += "\\u{" + String(u.value, radix: 16, uppercase: true) + "}" }
        else { r.unicodeScalars.append(u) }
    }
    return r + "\""
}
func onenativeDouble(_ d: Double) -> String {
    let bits = String(d.bitPattern, radix: 16)
    return "double:" + String(repeating: "0", count: 16 - bits.count) + bits
}
func onenativeDate(_ d: Date) -> String { "date:" + String(Int64((d.timeIntervalSince1970 * 1000).rounded())) };  func onenativeLocal(_ ms: Int64) -> LocalDateTime { let s = Int64((Double(ms) / 1000).rounded(.down)); let c = Calendar(identifier: .gregorian).dateComponents([.year, .month, .day, .hour, .minute, .second], from: Date(timeIntervalSince1970: Double(s))); return LocalDateTime.of(c.year!, c.month!, c.day!, c.hour!, c.minute!, c.second!, Int(ms - s * 1000) * 1_000_000) };  func onenativeLocalDate(_ d: LocalDateTime) -> String { "date:" + String(Int64(Calendar(identifier: .gregorian).date(from: DateComponents(year: d.year, month: d.monthValue, day: d.dayOfMonth, hour: d.hour, minute: d.minute, second: d.second))!.timeIntervalSince1970) * 1000 + Int64(d.nano / 1_000_000)) }
// FileHandle writes at once (no buffer), so what a vector printed before a trap is kept, without the C runtime's `stdout`, which is spelled differently on Windows.
func onenativePrint(_ line: String) {
    FileHandle.standardOutput.write((line + "\n").data(using: .utf8)!)
}
func onenativeEmit(_ id: String, _ property: String, _ value: () -> String) {
    onenativePrint(id + "." + property + " = " + value())
}

func onenativeDescribe_Day(_ v: Day) -> String {
    var parts: [String] = []
    parts.append("date=" + (v.date).toString())
    parts.append("dayOfYear=" + String(v.dayOfYear))
    parts.append("days=" + String(v.days))
    parts.append("daysSince=" + String(v.daysSince))
    parts.append("epoch=" + String(v.epoch))
    parts.append("isLeap=" + String(v.isLeap))
    parts.append("isWeekend=" + String(v.isWeekend))
    parts.append("lastYear=" + (v.lastYear).toString())
    parts.append("monthEnd=" + (v.monthEnd).toString())
    parts.append("monthsSince=" + String(v.monthsSince))
    parts.append("nextMonth=" + (v.nextMonth).toString())
    parts.append("noon=" + onenativeLocalDate(v.noon))
    parts.append("text=" + onenativeQuote(v.text))
    parts.append("weekday=" + String(v.weekday))
    parts.append("weeksAgo=" + (v.weeksAgo).toString())
    return "{" + parts.joined(separator: ", ") + "}"
}
func onenativeDescribe_Hour(_ v: Hour) -> String {
    var parts: [String] = []
    parts.append("earlier=" + (v.earlier).toString())
    parts.append("half=" + (v.half).toString())
    parts.append("hoursToMidnight=" + String(v.hoursToMidnight))
    parts.append("isMorning=" + String(v.isMorning))
    parts.append("later=" + (v.later).toString())
    parts.append("seconds=" + String(v.seconds))
    parts.append("text=" + onenativeQuote(v.text))
    parts.append("tillNoon=" + onenativeQuote(v.tillNoon))
    parts.append("time=" + (v.time).toString())
    return "{" + parts.joined(separator: ", ") + "}"
}
func onenativeDescribe_Night(_ v: Night) -> String {
    var parts: [String] = []
    parts.append("clock=" + (v.clock).toString())
    parts.append("day=" + (v.day).toString())
    parts.append("duration=" + onenativeQuote(v.duration))
    parts.append("end=" + onenativeLocalDate(v.end))
    parts.append("hours=" + String(v.hours))
    parts.append("isBefore=" + String(v.isBefore))
    parts.append("middle=" + onenativeLocalDate(v.middle))
    parts.append("minutes=" + String(v.minutes))
    parts.append("start=" + onenativeLocalDate(v.start))
    parts.append("text=" + onenativeQuote(v.text))
    return "{" + parts.joined(separator: ", ") + "}"
}

let onenativeVectors: [(String, () -> Void)] = [
    ("Day#0", {
        let v: Day = Day(date: LocalDate.of(2026, 11, 13))
        onenativeEmit("Day#0", "date") { (v.date).toString() }
        onenativeEmit("Day#0", "epoch") { String(v.epoch) }
        onenativeEmit("Day#0", "weekday") { String(v.weekday) }
        onenativeEmit("Day#0", "dayOfYear") { String(v.dayOfYear) }
        onenativeEmit("Day#0", "days") { String(v.days) }
        onenativeEmit("Day#0", "isLeap") { String(v.isLeap) }
        onenativeEmit("Day#0", "text") { onenativeQuote(v.text) }
        onenativeEmit("Day#0", "nextMonth") { (v.nextMonth).toString() }
        onenativeEmit("Day#0", "monthEnd") { (v.monthEnd).toString() }
        onenativeEmit("Day#0", "lastYear") { (v.lastYear).toString() }
        onenativeEmit("Day#0", "weeksAgo") { (v.weeksAgo).toString() }
        onenativeEmit("Day#0", "isWeekend") { String(v.isWeekend) }
        onenativeEmit("Day#0", "noon") { onenativeLocalDate(v.noon) }
        onenativeEmit("Day#0", "monthsSince") { String(v.monthsSince) }
        onenativeEmit("Day#0", "daysSince") { String(v.daysSince) }
    }),
    ("Day#1", {
        let v: Day = Day(date: LocalDate.of(1970, 1, 1))
        onenativeEmit("Day#1", "date") { (v.date).toString() }
        onenativeEmit("Day#1", "epoch") { String(v.epoch) }
        onenativeEmit("Day#1", "weekday") { String(v.weekday) }
        onenativeEmit("Day#1", "dayOfYear") { String(v.dayOfYear) }
        onenativeEmit("Day#1", "days") { String(v.days) }
        onenativeEmit("Day#1", "isLeap") { String(v.isLeap) }
        onenativeEmit("Day#1", "text") { onenativeQuote(v.text) }
        onenativeEmit("Day#1", "nextMonth") { (v.nextMonth).toString() }
        onenativeEmit("Day#1", "monthEnd") { (v.monthEnd).toString() }
        onenativeEmit("Day#1", "lastYear") { (v.lastYear).toString() }
        onenativeEmit("Day#1", "weeksAgo") { (v.weeksAgo).toString() }
        onenativeEmit("Day#1", "isWeekend") { String(v.isWeekend) }
        onenativeEmit("Day#1", "noon") { onenativeLocalDate(v.noon) }
        onenativeEmit("Day#1", "monthsSince") { String(v.monthsSince) }
        onenativeEmit("Day#1", "daysSince") { String(v.daysSince) }
    }),
    ("Day#2", {
        let v: Day = Day(date: LocalDate.of(2026, 12, 31))
        onenativeEmit("Day#2", "date") { (v.date).toString() }
        onenativeEmit("Day#2", "epoch") { String(v.epoch) }
        onenativeEmit("Day#2", "weekday") { String(v.weekday) }
        onenativeEmit("Day#2", "dayOfYear") { String(v.dayOfYear) }
        onenativeEmit("Day#2", "days") { String(v.days) }
        onenativeEmit("Day#2", "isLeap") { String(v.isLeap) }
        onenativeEmit("Day#2", "text") { onenativeQuote(v.text) }
        onenativeEmit("Day#2", "nextMonth") { (v.nextMonth).toString() }
        onenativeEmit("Day#2", "monthEnd") { (v.monthEnd).toString() }
        onenativeEmit("Day#2", "lastYear") { (v.lastYear).toString() }
        onenativeEmit("Day#2", "weeksAgo") { (v.weeksAgo).toString() }
        onenativeEmit("Day#2", "isWeekend") { String(v.isWeekend) }
        onenativeEmit("Day#2", "noon") { onenativeLocalDate(v.noon) }
        onenativeEmit("Day#2", "monthsSince") { String(v.monthsSince) }
        onenativeEmit("Day#2", "daysSince") { String(v.daysSince) }
    }),
    ("Day#3", {
        let v: Day = Day(date: LocalDate.of(2028, 2, 29))
        onenativeEmit("Day#3", "date") { (v.date).toString() }
        onenativeEmit("Day#3", "epoch") { String(v.epoch) }
        onenativeEmit("Day#3", "weekday") { String(v.weekday) }
        onenativeEmit("Day#3", "dayOfYear") { String(v.dayOfYear) }
        onenativeEmit("Day#3", "days") { String(v.days) }
        onenativeEmit("Day#3", "isLeap") { String(v.isLeap) }
        onenativeEmit("Day#3", "text") { onenativeQuote(v.text) }
        onenativeEmit("Day#3", "nextMonth") { (v.nextMonth).toString() }
        onenativeEmit("Day#3", "monthEnd") { (v.monthEnd).toString() }
        onenativeEmit("Day#3", "lastYear") { (v.lastYear).toString() }
        onenativeEmit("Day#3", "weeksAgo") { (v.weeksAgo).toString() }
        onenativeEmit("Day#3", "isWeekend") { String(v.isWeekend) }
        onenativeEmit("Day#3", "noon") { onenativeLocalDate(v.noon) }
        onenativeEmit("Day#3", "monthsSince") { String(v.monthsSince) }
        onenativeEmit("Day#3", "daysSince") { String(v.daysSince) }
    }),
    ("Day#4", {
        let v: Day = Day(date: LocalDate.of(1969, 7, 20))
        onenativeEmit("Day#4", "date") { (v.date).toString() }
        onenativeEmit("Day#4", "epoch") { String(v.epoch) }
        onenativeEmit("Day#4", "weekday") { String(v.weekday) }
        onenativeEmit("Day#4", "dayOfYear") { String(v.dayOfYear) }
        onenativeEmit("Day#4", "days") { String(v.days) }
        onenativeEmit("Day#4", "isLeap") { String(v.isLeap) }
        onenativeEmit("Day#4", "text") { onenativeQuote(v.text) }
        onenativeEmit("Day#4", "nextMonth") { (v.nextMonth).toString() }
        onenativeEmit("Day#4", "monthEnd") { (v.monthEnd).toString() }
        onenativeEmit("Day#4", "lastYear") { (v.lastYear).toString() }
        onenativeEmit("Day#4", "weeksAgo") { (v.weeksAgo).toString() }
        onenativeEmit("Day#4", "isWeekend") { String(v.isWeekend) }
        onenativeEmit("Day#4", "noon") { onenativeLocalDate(v.noon) }
        onenativeEmit("Day#4", "monthsSince") { String(v.monthsSince) }
        onenativeEmit("Day#4", "daysSince") { String(v.daysSince) }
    }),
    ("Hour#0", {
        let v: Hour = Hour(time: LocalTime.of(14, 30, 45, 0))
        onenativeEmit("Hour#0", "time") { (v.time).toString() }
        onenativeEmit("Hour#0", "seconds") { String(v.seconds) }
        onenativeEmit("Hour#0", "text") { onenativeQuote(v.text) }
        onenativeEmit("Hour#0", "later") { (v.later).toString() }
        onenativeEmit("Hour#0", "earlier") { (v.earlier).toString() }
        onenativeEmit("Hour#0", "half") { (v.half).toString() }
        onenativeEmit("Hour#0", "isMorning") { String(v.isMorning) }
        onenativeEmit("Hour#0", "hoursToMidnight") { String(v.hoursToMidnight) }
        onenativeEmit("Hour#0", "tillNoon") { onenativeQuote(v.tillNoon) }
    }),
    ("Hour#1", {
        let v: Hour = Hour(time: LocalTime.of(0, 0, 0, 0))
        onenativeEmit("Hour#1", "time") { (v.time).toString() }
        onenativeEmit("Hour#1", "seconds") { String(v.seconds) }
        onenativeEmit("Hour#1", "text") { onenativeQuote(v.text) }
        onenativeEmit("Hour#1", "later") { (v.later).toString() }
        onenativeEmit("Hour#1", "earlier") { (v.earlier).toString() }
        onenativeEmit("Hour#1", "half") { (v.half).toString() }
        onenativeEmit("Hour#1", "isMorning") { String(v.isMorning) }
        onenativeEmit("Hour#1", "hoursToMidnight") { String(v.hoursToMidnight) }
        onenativeEmit("Hour#1", "tillNoon") { onenativeQuote(v.tillNoon) }
    }),
    ("Hour#2", {
        let v: Hour = Hour(time: LocalTime.of(23, 59, 59, 500000000))
        onenativeEmit("Hour#2", "time") { (v.time).toString() }
        onenativeEmit("Hour#2", "seconds") { String(v.seconds) }
        onenativeEmit("Hour#2", "text") { onenativeQuote(v.text) }
        onenativeEmit("Hour#2", "later") { (v.later).toString() }
        onenativeEmit("Hour#2", "earlier") { (v.earlier).toString() }
        onenativeEmit("Hour#2", "half") { (v.half).toString() }
        onenativeEmit("Hour#2", "isMorning") { String(v.isMorning) }
        onenativeEmit("Hour#2", "hoursToMidnight") { String(v.hoursToMidnight) }
        onenativeEmit("Hour#2", "tillNoon") { onenativeQuote(v.tillNoon) }
    }),
    ("Hour#3", {
        let v: Hour = Hour(time: LocalTime.of(8, 5, 0, 0))
        onenativeEmit("Hour#3", "time") { (v.time).toString() }
        onenativeEmit("Hour#3", "seconds") { String(v.seconds) }
        onenativeEmit("Hour#3", "text") { onenativeQuote(v.text) }
        onenativeEmit("Hour#3", "later") { (v.later).toString() }
        onenativeEmit("Hour#3", "earlier") { (v.earlier).toString() }
        onenativeEmit("Hour#3", "half") { (v.half).toString() }
        onenativeEmit("Hour#3", "isMorning") { String(v.isMorning) }
        onenativeEmit("Hour#3", "hoursToMidnight") { String(v.hoursToMidnight) }
        onenativeEmit("Hour#3", "tillNoon") { onenativeQuote(v.tillNoon) }
    }),
    ("Hour#4", {
        let v: Hour = Hour(time: LocalTime.of(12, 0, 0, 0))
        onenativeEmit("Hour#4", "time") { (v.time).toString() }
        onenativeEmit("Hour#4", "seconds") { String(v.seconds) }
        onenativeEmit("Hour#4", "text") { onenativeQuote(v.text) }
        onenativeEmit("Hour#4", "later") { (v.later).toString() }
        onenativeEmit("Hour#4", "earlier") { (v.earlier).toString() }
        onenativeEmit("Hour#4", "half") { (v.half).toString() }
        onenativeEmit("Hour#4", "isMorning") { String(v.isMorning) }
        onenativeEmit("Hour#4", "hoursToMidnight") { String(v.hoursToMidnight) }
        onenativeEmit("Hour#4", "tillNoon") { onenativeQuote(v.tillNoon) }
    }),
    ("Night#0", {
        let v: Night = Night(start: onenativeLocal(1794598245000), end: onenativeLocal(1794598245000))
        onenativeEmit("Night#0", "start") { onenativeLocalDate(v.start) }
        onenativeEmit("Night#0", "end") { onenativeLocalDate(v.end) }
        onenativeEmit("Night#0", "minutes") { String(v.minutes) }
        onenativeEmit("Night#0", "duration") { onenativeQuote(v.duration) }
        onenativeEmit("Night#0", "hours") { String(v.hours) }
        onenativeEmit("Night#0", "middle") { onenativeLocalDate(v.middle) }
        onenativeEmit("Night#0", "day") { (v.day).toString() }
        onenativeEmit("Night#0", "clock") { (v.clock).toString() }
        onenativeEmit("Night#0", "isBefore") { String(v.isBefore) }
        onenativeEmit("Night#0", "text") { onenativeQuote(v.text) }
    }),
    ("Night#1", {
        let v: Night = Night(start: onenativeLocal(0), end: onenativeLocal(1794598245000))
        onenativeEmit("Night#1", "start") { onenativeLocalDate(v.start) }
        onenativeEmit("Night#1", "end") { onenativeLocalDate(v.end) }
        onenativeEmit("Night#1", "minutes") { String(v.minutes) }
        onenativeEmit("Night#1", "duration") { onenativeQuote(v.duration) }
        onenativeEmit("Night#1", "hours") { String(v.hours) }
        onenativeEmit("Night#1", "middle") { onenativeLocalDate(v.middle) }
        onenativeEmit("Night#1", "day") { (v.day).toString() }
        onenativeEmit("Night#1", "clock") { (v.clock).toString() }
        onenativeEmit("Night#1", "isBefore") { String(v.isBefore) }
        onenativeEmit("Night#1", "text") { onenativeQuote(v.text) }
    }),
    ("Night#2", {
        let v: Night = Night(start: onenativeLocal(1798779599500), end: onenativeLocal(1794598245000))
        onenativeEmit("Night#2", "start") { onenativeLocalDate(v.start) }
        onenativeEmit("Night#2", "end") { onenativeLocalDate(v.end) }
        onenativeEmit("Night#2", "minutes") { String(v.minutes) }
        onenativeEmit("Night#2", "duration") { onenativeQuote(v.duration) }
        onenativeEmit("Night#2", "hours") { String(v.hours) }
        onenativeEmit("Night#2", "middle") { onenativeLocalDate(v.middle) }
        onenativeEmit("Night#2", "day") { (v.day).toString() }
        onenativeEmit("Night#2", "clock") { (v.clock).toString() }
        onenativeEmit("Night#2", "isBefore") { String(v.isBefore) }
        onenativeEmit("Night#2", "text") { onenativeQuote(v.text) }
    }),
    ("Night#3", {
        let v: Night = Night(start: onenativeLocal(1835442309000), end: onenativeLocal(1794598245000))
        onenativeEmit("Night#3", "start") { onenativeLocalDate(v.start) }
        onenativeEmit("Night#3", "end") { onenativeLocalDate(v.end) }
        onenativeEmit("Night#3", "minutes") { String(v.minutes) }
        onenativeEmit("Night#3", "duration") { onenativeQuote(v.duration) }
        onenativeEmit("Night#3", "hours") { String(v.hours) }
        onenativeEmit("Night#3", "middle") { onenativeLocalDate(v.middle) }
        onenativeEmit("Night#3", "day") { (v.day).toString() }
        onenativeEmit("Night#3", "clock") { (v.clock).toString() }
        onenativeEmit("Night#3", "isBefore") { String(v.isBefore) }
        onenativeEmit("Night#3", "text") { onenativeQuote(v.text) }
    }),
    ("Night#4", {
        let v: Night = Night(start: onenativeLocal(1805005800000), end: onenativeLocal(1794598245000))
        onenativeEmit("Night#4", "start") { onenativeLocalDate(v.start) }
        onenativeEmit("Night#4", "end") { onenativeLocalDate(v.end) }
        onenativeEmit("Night#4", "minutes") { String(v.minutes) }
        onenativeEmit("Night#4", "duration") { onenativeQuote(v.duration) }
        onenativeEmit("Night#4", "hours") { String(v.hours) }
        onenativeEmit("Night#4", "middle") { onenativeLocalDate(v.middle) }
        onenativeEmit("Night#4", "day") { (v.day).toString() }
        onenativeEmit("Night#4", "clock") { (v.clock).toString() }
        onenativeEmit("Night#4", "isBefore") { String(v.isBefore) }
        onenativeEmit("Night#4", "text") { onenativeQuote(v.text) }
    }),
    ("Night#5", {
        let v: Night = Night(start: onenativeLocal(-14182940000), end: onenativeLocal(1794598245000))
        onenativeEmit("Night#5", "start") { onenativeLocalDate(v.start) }
        onenativeEmit("Night#5", "end") { onenativeLocalDate(v.end) }
        onenativeEmit("Night#5", "minutes") { String(v.minutes) }
        onenativeEmit("Night#5", "duration") { onenativeQuote(v.duration) }
        onenativeEmit("Night#5", "hours") { String(v.hours) }
        onenativeEmit("Night#5", "middle") { onenativeLocalDate(v.middle) }
        onenativeEmit("Night#5", "day") { (v.day).toString() }
        onenativeEmit("Night#5", "clock") { (v.clock).toString() }
        onenativeEmit("Night#5", "isBefore") { String(v.isBefore) }
        onenativeEmit("Night#5", "text") { onenativeQuote(v.text) }
    }),
    ("Night#6", {
        let v: Night = Night(start: onenativeLocal(2004105600000), end: onenativeLocal(1794598245000))
        onenativeEmit("Night#6", "start") { onenativeLocalDate(v.start) }
        onenativeEmit("Night#6", "end") { onenativeLocalDate(v.end) }
        onenativeEmit("Night#6", "minutes") { String(v.minutes) }
        onenativeEmit("Night#6", "duration") { onenativeQuote(v.duration) }
        onenativeEmit("Night#6", "hours") { String(v.hours) }
        onenativeEmit("Night#6", "middle") { onenativeLocalDate(v.middle) }
        onenativeEmit("Night#6", "day") { (v.day).toString() }
        onenativeEmit("Night#6", "clock") { (v.clock).toString() }
        onenativeEmit("Night#6", "isBefore") { String(v.isBefore) }
        onenativeEmit("Night#6", "text") { onenativeQuote(v.text) }
    }),
    ("Night#7", {
        let v: Night = Night(start: onenativeLocal(1794598245000), end: onenativeLocal(0))
        onenativeEmit("Night#7", "start") { onenativeLocalDate(v.start) }
        onenativeEmit("Night#7", "end") { onenativeLocalDate(v.end) }
        onenativeEmit("Night#7", "minutes") { String(v.minutes) }
        onenativeEmit("Night#7", "duration") { onenativeQuote(v.duration) }
        onenativeEmit("Night#7", "hours") { String(v.hours) }
        onenativeEmit("Night#7", "middle") { onenativeLocalDate(v.middle) }
        onenativeEmit("Night#7", "day") { (v.day).toString() }
        onenativeEmit("Night#7", "clock") { (v.clock).toString() }
        onenativeEmit("Night#7", "isBefore") { String(v.isBefore) }
        onenativeEmit("Night#7", "text") { onenativeQuote(v.text) }
    }),
    ("Night#8", {
        let v: Night = Night(start: onenativeLocal(1794598245000), end: onenativeLocal(1798779599500))
        onenativeEmit("Night#8", "start") { onenativeLocalDate(v.start) }
        onenativeEmit("Night#8", "end") { onenativeLocalDate(v.end) }
        onenativeEmit("Night#8", "minutes") { String(v.minutes) }
        onenativeEmit("Night#8", "duration") { onenativeQuote(v.duration) }
        onenativeEmit("Night#8", "hours") { String(v.hours) }
        onenativeEmit("Night#8", "middle") { onenativeLocalDate(v.middle) }
        onenativeEmit("Night#8", "day") { (v.day).toString() }
        onenativeEmit("Night#8", "clock") { (v.clock).toString() }
        onenativeEmit("Night#8", "isBefore") { String(v.isBefore) }
        onenativeEmit("Night#8", "text") { onenativeQuote(v.text) }
    }),
    ("Night#9", {
        let v: Night = Night(start: onenativeLocal(1794598245000), end: onenativeLocal(1835442309000))
        onenativeEmit("Night#9", "start") { onenativeLocalDate(v.start) }
        onenativeEmit("Night#9", "end") { onenativeLocalDate(v.end) }
        onenativeEmit("Night#9", "minutes") { String(v.minutes) }
        onenativeEmit("Night#9", "duration") { onenativeQuote(v.duration) }
        onenativeEmit("Night#9", "hours") { String(v.hours) }
        onenativeEmit("Night#9", "middle") { onenativeLocalDate(v.middle) }
        onenativeEmit("Night#9", "day") { (v.day).toString() }
        onenativeEmit("Night#9", "clock") { (v.clock).toString() }
        onenativeEmit("Night#9", "isBefore") { String(v.isBefore) }
        onenativeEmit("Night#9", "text") { onenativeQuote(v.text) }
    }),
    ("Night#10", {
        let v: Night = Night(start: onenativeLocal(1794598245000), end: onenativeLocal(1805005800000))
        onenativeEmit("Night#10", "start") { onenativeLocalDate(v.start) }
        onenativeEmit("Night#10", "end") { onenativeLocalDate(v.end) }
        onenativeEmit("Night#10", "minutes") { String(v.minutes) }
        onenativeEmit("Night#10", "duration") { onenativeQuote(v.duration) }
        onenativeEmit("Night#10", "hours") { String(v.hours) }
        onenativeEmit("Night#10", "middle") { onenativeLocalDate(v.middle) }
        onenativeEmit("Night#10", "day") { (v.day).toString() }
        onenativeEmit("Night#10", "clock") { (v.clock).toString() }
        onenativeEmit("Night#10", "isBefore") { String(v.isBefore) }
        onenativeEmit("Night#10", "text") { onenativeQuote(v.text) }
    }),
    ("Night#11", {
        let v: Night = Night(start: onenativeLocal(1794598245000), end: onenativeLocal(-14182940000))
        onenativeEmit("Night#11", "start") { onenativeLocalDate(v.start) }
        onenativeEmit("Night#11", "end") { onenativeLocalDate(v.end) }
        onenativeEmit("Night#11", "minutes") { String(v.minutes) }
        onenativeEmit("Night#11", "duration") { onenativeQuote(v.duration) }
        onenativeEmit("Night#11", "hours") { String(v.hours) }
        onenativeEmit("Night#11", "middle") { onenativeLocalDate(v.middle) }
        onenativeEmit("Night#11", "day") { (v.day).toString() }
        onenativeEmit("Night#11", "clock") { (v.clock).toString() }
        onenativeEmit("Night#11", "isBefore") { String(v.isBefore) }
        onenativeEmit("Night#11", "text") { onenativeQuote(v.text) }
    }),
    ("Night#12", {
        let v: Night = Night(start: onenativeLocal(1794598245000), end: onenativeLocal(2004105600000))
        onenativeEmit("Night#12", "start") { onenativeLocalDate(v.start) }
        onenativeEmit("Night#12", "end") { onenativeLocalDate(v.end) }
        onenativeEmit("Night#12", "minutes") { String(v.minutes) }
        onenativeEmit("Night#12", "duration") { onenativeQuote(v.duration) }
        onenativeEmit("Night#12", "hours") { String(v.hours) }
        onenativeEmit("Night#12", "middle") { onenativeLocalDate(v.middle) }
        onenativeEmit("Night#12", "day") { (v.day).toString() }
        onenativeEmit("Night#12", "clock") { (v.clock).toString() }
        onenativeEmit("Night#12", "isBefore") { String(v.isBefore) }
        onenativeEmit("Night#12", "text") { onenativeQuote(v.text) }
    }),
]

var onenativeFrom = 0
if let i = CommandLine.arguments.firstIndex(of: "--from"), i + 1 < CommandLine.arguments.count { onenativeFrom = Int(CommandLine.arguments[i + 1]) ?? 0 }
onenativePrint("@language " + Locale.current.identifier + " " + TimeZone.current.identifier)
for (index, vector) in onenativeVectors.enumerated() where index >= onenativeFrom {
    onenativePrint("@" + String(index) + " " + vector.0)
    vector.1()
}
onenativePrint("@end")
