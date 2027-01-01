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
func onenativeDate(_ d: Date) -> String { "date:" + String(Int64((d.timeIntervalSince1970 * 1000).rounded())) }
// FileHandle writes at once (no buffer), so what a vector printed before a trap is kept, without the C runtime's `stdout`, which is spelled differently on Windows.
func onenativePrint(_ line: String) {
    FileHandle.standardOutput.write((line + "\n").data(using: .utf8)!)
}
func onenativeEmit(_ id: String, _ property: String, _ value: () -> String) {
    onenativePrint(id + "." + property + " = " + value())
}

#if canImport(Combine)
import Combine
#else
// Remaining-issues 87: Combine is Apple's; off a Mac a view model's state is held the same way without it.
protocol ObservableObject: AnyObject {}
@propertyWrapper struct Published<Value> {
    var wrappedValue: Value
    init(wrappedValue: Value) { self.wrappedValue = wrappedValue }
}
#endif
func onenativeDescribe_Meeting(_ v: Meeting) -> String {
    var parts: [String] = []
    parts.append("dayStart=" + onenativeDate(v.dayStart))
    parts.append("days=" + String(v.days))
    parts.append("end=" + ((v.end).map { (x0: Date) -> String in onenativeDate(x0) } ?? "nil"))
    parts.append("hour=" + String(v.hour))
    parts.append("id=" + String(v.id))
    parts.append("isLate=" + String(v.isLate))
    parts.append("isPast=" + String(v.isPast))
    parts.append("length=" + onenativeDouble(Double(v.length)))
    parts.append("month=" + String(v.month))
    parts.append("nextMonth=" + onenativeDate(v.nextMonth))
    parts.append("reminder=" + onenativeDate(v.reminder))
    parts.append("sameDay=" + String(v.sameDay))
    parts.append("seconds=" + onenativeDouble(Double(v.seconds)))
    parts.append("start=" + onenativeDate(v.start))
    parts.append("startsToday=" + String(v.startsToday))
    parts.append("title=" + onenativeQuote(v.title))
    parts.append("tomorrow=" + onenativeDate(v.tomorrow))
    parts.append("week=" + String(v.week))
    parts.append("weekStart=" + ((v.weekStart).map { (x1: Date) -> String in onenativeDate(x1) } ?? "nil"))
    parts.append("weekday=" + String(v.weekday))
    parts.append("year=" + String(v.year))
    return "{" + parts.joined(separator: ", ") + "}"
}
func onenativeDescribe_MeetingText(_ v: MeetingText) -> String {
    var parts: [String] = []
    parts.append("abbreviated=" + onenativeQuote(v.abbreviated))
    parts.append("both=" + onenativeQuote(v.both))
    parts.append("clock=" + onenativeQuote(v.clock))
    parts.append("clockWithSeconds=" + onenativeQuote(v.clockWithSeconds))
    parts.append("complete=" + onenativeQuote(v.complete))
    parts.append("date=" + onenativeDate(v.date))
    parts.append("dayOfWeek=" + onenativeQuote(v.dayOfWeek))
    parts.append("file=" + onenativeQuote(v.file))
    parts.append("full=" + onenativeQuote(v.full))
    parts.append("heading=" + onenativeQuote(v.heading))
    parts.append("iso=" + onenativeQuote(v.iso))
    parts.append("isoStyle=" + onenativeQuote(v.isoStyle))
    parts.append("long=" + onenativeQuote(v.long))
    parts.append("medium=" + onenativeQuote(v.medium))
    parts.append("monthAndYear=" + onenativeQuote(v.monthAndYear))
    parts.append("numeric=" + onenativeQuote(v.numeric))
    parts.append("pattern=" + onenativeQuote(v.pattern))
    parts.append("plain=" + onenativeQuote(v.plain))
    parts.append("short=" + onenativeQuote(v.short))
    parts.append("template=" + onenativeQuote(v.template))
    return "{" + parts.joined(separator: ", ") + "}"
}
func onenativeDescribe_Price(_ v: Price) -> String {
    var parts: [String] = []
    parts.append("amount=" + onenativeDouble(Double(v.amount)))
    parts.append("decimal=" + onenativeQuote(v.decimal))
    parts.append("dollars=" + onenativeQuote(v.dollars))
    parts.append("money=" + onenativeQuote(v.money))
    parts.append("padded=" + onenativeQuote(v.padded))
    parts.append("rounded=" + onenativeQuote(v.rounded))
    parts.append("seats=" + String(v.seats))
    parts.append("seatsText=" + onenativeQuote(v.seatsText))
    parts.append("share=" + onenativeQuote(v.share))
    parts.append("twoDigits=" + onenativeQuote(v.twoDigits))
    return "{" + parts.joined(separator: ", ") + "}"
}
func onenativeDescribe_Entry(_ v: Entry) -> String {
    switch v {
    case .meeting(let p0): return "case:meeting(" + onenativeDate(p0) + ")"
    case .allDay(let p0, let p1): return "case:allDay(" + onenativeDate(p0) + ", " + onenativeQuote(p1) + ")"
    case .none: return "case:none"
    }
}

let onenativeVectors: [(String, () -> Void)] = [
    ("Dates#0", {
        onenativeEmit("Dates#0", "day(from:)") {
            let r0 = Dates.day(from: "2026-11-13")
            let s0: String = ((r0).map { (x2: Date) -> String in onenativeDate(x2) } ?? "nil")
            let r1 = Dates.day(from: "2026-11-13T14:30:45Z")
            let s1: String = ((r1).map { (x3: Date) -> String in onenativeDate(x3) } ?? "nil")
            let r2 = Dates.day(from: "2026-11-13 14:30")
            let s2: String = ((r2).map { (x4: Date) -> String in onenativeDate(x4) } ?? "nil")
            let r3 = Dates.day(from: "13/11/2026")
            let s3: String = ((r3).map { (x5: Date) -> String in onenativeDate(x5) } ?? "nil")
            let r4 = Dates.day(from: "2026-02-30")
            let s4: String = ((r4).map { (x6: Date) -> String in onenativeDate(x6) } ?? "nil")
            let r5 = Dates.day(from: "Hello")
            let s5: String = ((r5).map { (x7: Date) -> String in onenativeDate(x7) } ?? "nil")
            let r6 = Dates.day(from: "")
            let s6: String = ((r6).map { (x8: Date) -> String in onenativeDate(x8) } ?? "nil")
            let r7 = Dates.day(from: "https://example.com/a/b/")
            let s7: String = ((r7).map { (x9: Date) -> String in onenativeDate(x9) } ?? "nil")
            let r8 = Dates.day(from: "  padded text  ")
            let s8: String = ((r8).map { (x10: Date) -> String in onenativeDate(x10) } ?? "nil")
            let r9 = Dates.day(from: "\u{DC}n\u{EF}c\u{F6}d\u{E9}")
            let s9: String = ((r9).map { (x11: Date) -> String in onenativeDate(x11) } ?? "nil")
            let r10 = Dates.day(from: "a=1\u{A}\u{A}b=2\u{A}a=3")
            let s10: String = ((r10).map { (x12: Date) -> String in onenativeDate(x12) } ?? "nil")
            let r11 = Dates.day(from: "me@mail.com")
            let s11: String = ((r11).map { (x13: Date) -> String in onenativeDate(x13) } ?? "nil")
            let r12 = Dates.day(from: "12-ab, 7-c,,x")
            let s12: String = ((r12).map { (x14: Date) -> String in onenativeDate(x14) } ?? "nil")
            let r13 = Dates.day(from: "a")
            let s13: String = ((r13).map { (x15: Date) -> String in onenativeDate(x15) } ?? "nil")
            return [s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13].joined(separator: " ")
        }
        onenativeEmit("Dates#0", "moment(from:)") {
            let r0 = Dates.moment(from: "2026-11-13")
            let s0: String = ((r0).map { (x16: Date) -> String in onenativeDate(x16) } ?? "nil")
            let r1 = Dates.moment(from: "2026-11-13T14:30:45Z")
            let s1: String = ((r1).map { (x17: Date) -> String in onenativeDate(x17) } ?? "nil")
            let r2 = Dates.moment(from: "2026-11-13 14:30")
            let s2: String = ((r2).map { (x18: Date) -> String in onenativeDate(x18) } ?? "nil")
            let r3 = Dates.moment(from: "13/11/2026")
            let s3: String = ((r3).map { (x19: Date) -> String in onenativeDate(x19) } ?? "nil")
            let r4 = Dates.moment(from: "2026-02-30")
            let s4: String = ((r4).map { (x20: Date) -> String in onenativeDate(x20) } ?? "nil")
            let r5 = Dates.moment(from: "Hello")
            let s5: String = ((r5).map { (x21: Date) -> String in onenativeDate(x21) } ?? "nil")
            let r6 = Dates.moment(from: "")
            let s6: String = ((r6).map { (x22: Date) -> String in onenativeDate(x22) } ?? "nil")
            let r7 = Dates.moment(from: "https://example.com/a/b/")
            let s7: String = ((r7).map { (x23: Date) -> String in onenativeDate(x23) } ?? "nil")
            let r8 = Dates.moment(from: "  padded text  ")
            let s8: String = ((r8).map { (x24: Date) -> String in onenativeDate(x24) } ?? "nil")
            let r9 = Dates.moment(from: "\u{DC}n\u{EF}c\u{F6}d\u{E9}")
            let s9: String = ((r9).map { (x25: Date) -> String in onenativeDate(x25) } ?? "nil")
            let r10 = Dates.moment(from: "a=1\u{A}\u{A}b=2\u{A}a=3")
            let s10: String = ((r10).map { (x26: Date) -> String in onenativeDate(x26) } ?? "nil")
            let r11 = Dates.moment(from: "me@mail.com")
            let s11: String = ((r11).map { (x27: Date) -> String in onenativeDate(x27) } ?? "nil")
            let r12 = Dates.moment(from: "12-ab, 7-c,,x")
            let s12: String = ((r12).map { (x28: Date) -> String in onenativeDate(x28) } ?? "nil")
            let r13 = Dates.moment(from: "a")
            let s13: String = ((r13).map { (x29: Date) -> String in onenativeDate(x29) } ?? "nil")
            return [s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13].joined(separator: " ")
        }
        onenativeEmit("Dates#0", "span(_:)") {
            let r0 = Dates.span(42)
            let s0: String = onenativeQuote(r0)
            let r1 = Dates.span(0)
            let s1: String = onenativeQuote(r1)
            let r2 = Dates.span(-7)
            let s2: String = onenativeQuote(r2)
            let r3 = Dates.span(1)
            let s3: String = onenativeQuote(r3)
            let r4 = Dates.span(5)
            let s4: String = onenativeQuote(r4)
            let r5 = Dates.span(12)
            let s5: String = onenativeQuote(r5)
            let r6 = Dates.span(-2)
            let s6: String = onenativeQuote(r6)
            let r7 = Dates.span(3)
            let s7: String = onenativeQuote(r7)
            let r8 = Dates.span(1001)
            let s8: String = onenativeQuote(r8)
            return [s0, s1, s2, s3, s4, s5, s6, s7, s8].joined(separator: " ")
        }
        onenativeEmit("Dates#0", "ago(_:_:)") {
            let r0 = Dates.ago(Date(timeIntervalSince1970: 1794598245), Date(timeIntervalSince1970: 0))
            let s0: String = onenativeQuote(r0)
            let r1 = Dates.ago(Date(timeIntervalSince1970: 0), Date(timeIntervalSince1970: 1798779599.5))
            let s1: String = onenativeQuote(r1)
            let r2 = Dates.ago(Date(timeIntervalSince1970: 1798779599.5), Date(timeIntervalSince1970: 1835442309))
            let s2: String = onenativeQuote(r2)
            let r3 = Dates.ago(Date(timeIntervalSince1970: 1835442309), Date(timeIntervalSince1970: 1805005800))
            let s3: String = onenativeQuote(r3)
            let r4 = Dates.ago(Date(timeIntervalSince1970: 1805005800), Date(timeIntervalSince1970: -14182940))
            let s4: String = onenativeQuote(r4)
            let r5 = Dates.ago(Date(timeIntervalSince1970: -14182940), Date(timeIntervalSince1970: 2004105600))
            let s5: String = onenativeQuote(r5)
            let r6 = Dates.ago(Date(timeIntervalSince1970: 2004105600), Date(timeIntervalSince1970: 1794598245))
            let s6: String = onenativeQuote(r6)
            return [s0, s1, s2, s3, s4, s5, s6].joined(separator: " ")
        }
    }),
    ("Entry#0", {
        let v: Entry = Entry.meeting(Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Entry#0", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#1", {
        let v: Entry = Entry.meeting(Date(timeIntervalSince1970: 0))
        onenativeEmit("Entry#1", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#2", {
        let v: Entry = Entry.meeting(Date(timeIntervalSince1970: 1798779599.5))
        onenativeEmit("Entry#2", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#3", {
        let v: Entry = Entry.meeting(Date(timeIntervalSince1970: 1835442309))
        onenativeEmit("Entry#3", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#4", {
        let v: Entry = Entry.meeting(Date(timeIntervalSince1970: 1805005800))
        onenativeEmit("Entry#4", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#5", {
        let v: Entry = Entry.meeting(Date(timeIntervalSince1970: -14182940))
        onenativeEmit("Entry#5", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#6", {
        let v: Entry = Entry.meeting(Date(timeIntervalSince1970: 2004105600))
        onenativeEmit("Entry#6", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#7", {
        let v: Entry = Entry.allDay(Date(timeIntervalSince1970: 1794598245), "Hello")
        onenativeEmit("Entry#7", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#8", {
        let v: Entry = Entry.allDay(Date(timeIntervalSince1970: 0), "Hello")
        onenativeEmit("Entry#8", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#9", {
        let v: Entry = Entry.allDay(Date(timeIntervalSince1970: 1798779599.5), "Hello")
        onenativeEmit("Entry#9", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#10", {
        let v: Entry = Entry.allDay(Date(timeIntervalSince1970: 1835442309), "Hello")
        onenativeEmit("Entry#10", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#11", {
        let v: Entry = Entry.allDay(Date(timeIntervalSince1970: 1805005800), "Hello")
        onenativeEmit("Entry#11", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#12", {
        let v: Entry = Entry.allDay(Date(timeIntervalSince1970: -14182940), "Hello")
        onenativeEmit("Entry#12", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#13", {
        let v: Entry = Entry.allDay(Date(timeIntervalSince1970: 2004105600), "Hello")
        onenativeEmit("Entry#13", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#14", {
        let v: Entry = Entry.allDay(Date(timeIntervalSince1970: 1794598245), "")
        onenativeEmit("Entry#14", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#15", {
        let v: Entry = Entry.allDay(Date(timeIntervalSince1970: 1794598245), "https://example.com/a/b/")
        onenativeEmit("Entry#15", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#16", {
        let v: Entry = Entry.allDay(Date(timeIntervalSince1970: 1794598245), "  padded text  ")
        onenativeEmit("Entry#16", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#17", {
        let v: Entry = Entry.allDay(Date(timeIntervalSince1970: 1794598245), "\u{DC}n\u{EF}c\u{F6}d\u{E9}")
        onenativeEmit("Entry#17", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#18", {
        let v: Entry = Entry.allDay(Date(timeIntervalSince1970: 1794598245), "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}")
        onenativeEmit("Entry#18", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Entry#19", {
        let v: Entry = Entry.none
        onenativeEmit("Entry#19", "self") { onenativeDescribe_Entry(v) }
    }),
    ("Meeting#0", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#0", "id") { String(v.id) }
        onenativeEmit("Meeting#0", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#0", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#0", "end") { ((v.end).map { (x30: Date) -> String in onenativeDate(x30) } ?? "nil") }
        onenativeEmit("Meeting#0", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#0", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#0", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#0", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#0", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#0", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#0", "year") { String(v.year) }
        onenativeEmit("Meeting#0", "month") { String(v.month) }
        onenativeEmit("Meeting#0", "hour") { String(v.hour) }
        onenativeEmit("Meeting#0", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#0", "week") { String(v.week) }
        onenativeEmit("Meeting#0", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#0", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#0", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#0", "weekStart") { ((v.weekStart).map { (x31: Date) -> String in onenativeDate(x31) } ?? "nil") }
        onenativeEmit("Meeting#0", "days") { String(v.days) }
        onenativeEmit("Meeting#0", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#1", {
        let v: Meeting = Meeting(id: 0, title: "Hello", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#1", "id") { String(v.id) }
        onenativeEmit("Meeting#1", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#1", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#1", "end") { ((v.end).map { (x32: Date) -> String in onenativeDate(x32) } ?? "nil") }
        onenativeEmit("Meeting#1", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#1", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#1", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#1", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#1", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#1", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#1", "year") { String(v.year) }
        onenativeEmit("Meeting#1", "month") { String(v.month) }
        onenativeEmit("Meeting#1", "hour") { String(v.hour) }
        onenativeEmit("Meeting#1", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#1", "week") { String(v.week) }
        onenativeEmit("Meeting#1", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#1", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#1", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#1", "weekStart") { ((v.weekStart).map { (x33: Date) -> String in onenativeDate(x33) } ?? "nil") }
        onenativeEmit("Meeting#1", "days") { String(v.days) }
        onenativeEmit("Meeting#1", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#2", {
        let v: Meeting = Meeting(id: -7, title: "Hello", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#2", "id") { String(v.id) }
        onenativeEmit("Meeting#2", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#2", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#2", "end") { ((v.end).map { (x34: Date) -> String in onenativeDate(x34) } ?? "nil") }
        onenativeEmit("Meeting#2", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#2", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#2", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#2", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#2", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#2", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#2", "year") { String(v.year) }
        onenativeEmit("Meeting#2", "month") { String(v.month) }
        onenativeEmit("Meeting#2", "hour") { String(v.hour) }
        onenativeEmit("Meeting#2", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#2", "week") { String(v.week) }
        onenativeEmit("Meeting#2", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#2", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#2", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#2", "weekStart") { ((v.weekStart).map { (x35: Date) -> String in onenativeDate(x35) } ?? "nil") }
        onenativeEmit("Meeting#2", "days") { String(v.days) }
        onenativeEmit("Meeting#2", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#3", {
        let v: Meeting = Meeting(id: 2147483647, title: "Hello", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#3", "id") { String(v.id) }
        onenativeEmit("Meeting#3", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#3", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#3", "end") { ((v.end).map { (x36: Date) -> String in onenativeDate(x36) } ?? "nil") }
        onenativeEmit("Meeting#3", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#3", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#3", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#3", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#3", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#3", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#3", "year") { String(v.year) }
        onenativeEmit("Meeting#3", "month") { String(v.month) }
        onenativeEmit("Meeting#3", "hour") { String(v.hour) }
        onenativeEmit("Meeting#3", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#3", "week") { String(v.week) }
        onenativeEmit("Meeting#3", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#3", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#3", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#3", "weekStart") { ((v.weekStart).map { (x37: Date) -> String in onenativeDate(x37) } ?? "nil") }
        onenativeEmit("Meeting#3", "days") { String(v.days) }
        onenativeEmit("Meeting#3", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#4", {
        let v: Meeting = Meeting(id: 42, title: "", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#4", "id") { String(v.id) }
        onenativeEmit("Meeting#4", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#4", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#4", "end") { ((v.end).map { (x38: Date) -> String in onenativeDate(x38) } ?? "nil") }
        onenativeEmit("Meeting#4", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#4", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#4", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#4", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#4", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#4", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#4", "year") { String(v.year) }
        onenativeEmit("Meeting#4", "month") { String(v.month) }
        onenativeEmit("Meeting#4", "hour") { String(v.hour) }
        onenativeEmit("Meeting#4", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#4", "week") { String(v.week) }
        onenativeEmit("Meeting#4", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#4", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#4", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#4", "weekStart") { ((v.weekStart).map { (x39: Date) -> String in onenativeDate(x39) } ?? "nil") }
        onenativeEmit("Meeting#4", "days") { String(v.days) }
        onenativeEmit("Meeting#4", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#5", {
        let v: Meeting = Meeting(id: 42, title: "https://example.com/a/b/", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#5", "id") { String(v.id) }
        onenativeEmit("Meeting#5", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#5", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#5", "end") { ((v.end).map { (x40: Date) -> String in onenativeDate(x40) } ?? "nil") }
        onenativeEmit("Meeting#5", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#5", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#5", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#5", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#5", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#5", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#5", "year") { String(v.year) }
        onenativeEmit("Meeting#5", "month") { String(v.month) }
        onenativeEmit("Meeting#5", "hour") { String(v.hour) }
        onenativeEmit("Meeting#5", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#5", "week") { String(v.week) }
        onenativeEmit("Meeting#5", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#5", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#5", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#5", "weekStart") { ((v.weekStart).map { (x41: Date) -> String in onenativeDate(x41) } ?? "nil") }
        onenativeEmit("Meeting#5", "days") { String(v.days) }
        onenativeEmit("Meeting#5", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#6", {
        let v: Meeting = Meeting(id: 42, title: "  padded text  ", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#6", "id") { String(v.id) }
        onenativeEmit("Meeting#6", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#6", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#6", "end") { ((v.end).map { (x42: Date) -> String in onenativeDate(x42) } ?? "nil") }
        onenativeEmit("Meeting#6", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#6", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#6", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#6", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#6", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#6", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#6", "year") { String(v.year) }
        onenativeEmit("Meeting#6", "month") { String(v.month) }
        onenativeEmit("Meeting#6", "hour") { String(v.hour) }
        onenativeEmit("Meeting#6", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#6", "week") { String(v.week) }
        onenativeEmit("Meeting#6", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#6", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#6", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#6", "weekStart") { ((v.weekStart).map { (x43: Date) -> String in onenativeDate(x43) } ?? "nil") }
        onenativeEmit("Meeting#6", "days") { String(v.days) }
        onenativeEmit("Meeting#6", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#7", {
        let v: Meeting = Meeting(id: 42, title: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#7", "id") { String(v.id) }
        onenativeEmit("Meeting#7", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#7", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#7", "end") { ((v.end).map { (x44: Date) -> String in onenativeDate(x44) } ?? "nil") }
        onenativeEmit("Meeting#7", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#7", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#7", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#7", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#7", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#7", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#7", "year") { String(v.year) }
        onenativeEmit("Meeting#7", "month") { String(v.month) }
        onenativeEmit("Meeting#7", "hour") { String(v.hour) }
        onenativeEmit("Meeting#7", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#7", "week") { String(v.week) }
        onenativeEmit("Meeting#7", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#7", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#7", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#7", "weekStart") { ((v.weekStart).map { (x45: Date) -> String in onenativeDate(x45) } ?? "nil") }
        onenativeEmit("Meeting#7", "days") { String(v.days) }
        onenativeEmit("Meeting#7", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#8", {
        let v: Meeting = Meeting(id: 42, title: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#8", "id") { String(v.id) }
        onenativeEmit("Meeting#8", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#8", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#8", "end") { ((v.end).map { (x46: Date) -> String in onenativeDate(x46) } ?? "nil") }
        onenativeEmit("Meeting#8", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#8", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#8", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#8", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#8", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#8", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#8", "year") { String(v.year) }
        onenativeEmit("Meeting#8", "month") { String(v.month) }
        onenativeEmit("Meeting#8", "hour") { String(v.hour) }
        onenativeEmit("Meeting#8", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#8", "week") { String(v.week) }
        onenativeEmit("Meeting#8", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#8", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#8", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#8", "weekStart") { ((v.weekStart).map { (x47: Date) -> String in onenativeDate(x47) } ?? "nil") }
        onenativeEmit("Meeting#8", "days") { String(v.days) }
        onenativeEmit("Meeting#8", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#9", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: 0), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#9", "id") { String(v.id) }
        onenativeEmit("Meeting#9", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#9", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#9", "end") { ((v.end).map { (x48: Date) -> String in onenativeDate(x48) } ?? "nil") }
        onenativeEmit("Meeting#9", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#9", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#9", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#9", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#9", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#9", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#9", "year") { String(v.year) }
        onenativeEmit("Meeting#9", "month") { String(v.month) }
        onenativeEmit("Meeting#9", "hour") { String(v.hour) }
        onenativeEmit("Meeting#9", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#9", "week") { String(v.week) }
        onenativeEmit("Meeting#9", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#9", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#9", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#9", "weekStart") { ((v.weekStart).map { (x49: Date) -> String in onenativeDate(x49) } ?? "nil") }
        onenativeEmit("Meeting#9", "days") { String(v.days) }
        onenativeEmit("Meeting#9", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#10", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: 1798779599.5), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#10", "id") { String(v.id) }
        onenativeEmit("Meeting#10", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#10", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#10", "end") { ((v.end).map { (x50: Date) -> String in onenativeDate(x50) } ?? "nil") }
        onenativeEmit("Meeting#10", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#10", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#10", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#10", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#10", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#10", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#10", "year") { String(v.year) }
        onenativeEmit("Meeting#10", "month") { String(v.month) }
        onenativeEmit("Meeting#10", "hour") { String(v.hour) }
        onenativeEmit("Meeting#10", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#10", "week") { String(v.week) }
        onenativeEmit("Meeting#10", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#10", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#10", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#10", "weekStart") { ((v.weekStart).map { (x51: Date) -> String in onenativeDate(x51) } ?? "nil") }
        onenativeEmit("Meeting#10", "days") { String(v.days) }
        onenativeEmit("Meeting#10", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#11", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: 1835442309), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#11", "id") { String(v.id) }
        onenativeEmit("Meeting#11", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#11", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#11", "end") { ((v.end).map { (x52: Date) -> String in onenativeDate(x52) } ?? "nil") }
        onenativeEmit("Meeting#11", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#11", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#11", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#11", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#11", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#11", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#11", "year") { String(v.year) }
        onenativeEmit("Meeting#11", "month") { String(v.month) }
        onenativeEmit("Meeting#11", "hour") { String(v.hour) }
        onenativeEmit("Meeting#11", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#11", "week") { String(v.week) }
        onenativeEmit("Meeting#11", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#11", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#11", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#11", "weekStart") { ((v.weekStart).map { (x53: Date) -> String in onenativeDate(x53) } ?? "nil") }
        onenativeEmit("Meeting#11", "days") { String(v.days) }
        onenativeEmit("Meeting#11", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#12", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: 1805005800), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#12", "id") { String(v.id) }
        onenativeEmit("Meeting#12", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#12", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#12", "end") { ((v.end).map { (x54: Date) -> String in onenativeDate(x54) } ?? "nil") }
        onenativeEmit("Meeting#12", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#12", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#12", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#12", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#12", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#12", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#12", "year") { String(v.year) }
        onenativeEmit("Meeting#12", "month") { String(v.month) }
        onenativeEmit("Meeting#12", "hour") { String(v.hour) }
        onenativeEmit("Meeting#12", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#12", "week") { String(v.week) }
        onenativeEmit("Meeting#12", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#12", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#12", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#12", "weekStart") { ((v.weekStart).map { (x55: Date) -> String in onenativeDate(x55) } ?? "nil") }
        onenativeEmit("Meeting#12", "days") { String(v.days) }
        onenativeEmit("Meeting#12", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#13", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: -14182940), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#13", "id") { String(v.id) }
        onenativeEmit("Meeting#13", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#13", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#13", "end") { ((v.end).map { (x56: Date) -> String in onenativeDate(x56) } ?? "nil") }
        onenativeEmit("Meeting#13", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#13", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#13", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#13", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#13", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#13", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#13", "year") { String(v.year) }
        onenativeEmit("Meeting#13", "month") { String(v.month) }
        onenativeEmit("Meeting#13", "hour") { String(v.hour) }
        onenativeEmit("Meeting#13", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#13", "week") { String(v.week) }
        onenativeEmit("Meeting#13", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#13", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#13", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#13", "weekStart") { ((v.weekStart).map { (x57: Date) -> String in onenativeDate(x57) } ?? "nil") }
        onenativeEmit("Meeting#13", "days") { String(v.days) }
        onenativeEmit("Meeting#13", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#14", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: 2004105600), end: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("Meeting#14", "id") { String(v.id) }
        onenativeEmit("Meeting#14", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#14", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#14", "end") { ((v.end).map { (x58: Date) -> String in onenativeDate(x58) } ?? "nil") }
        onenativeEmit("Meeting#14", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#14", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#14", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#14", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#14", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#14", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#14", "year") { String(v.year) }
        onenativeEmit("Meeting#14", "month") { String(v.month) }
        onenativeEmit("Meeting#14", "hour") { String(v.hour) }
        onenativeEmit("Meeting#14", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#14", "week") { String(v.week) }
        onenativeEmit("Meeting#14", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#14", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#14", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#14", "weekStart") { ((v.weekStart).map { (x59: Date) -> String in onenativeDate(x59) } ?? "nil") }
        onenativeEmit("Meeting#14", "days") { String(v.days) }
        onenativeEmit("Meeting#14", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#15", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: 1794598245), end: nil)
        onenativeEmit("Meeting#15", "id") { String(v.id) }
        onenativeEmit("Meeting#15", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#15", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#15", "end") { ((v.end).map { (x60: Date) -> String in onenativeDate(x60) } ?? "nil") }
        onenativeEmit("Meeting#15", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#15", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#15", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#15", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#15", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#15", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#15", "year") { String(v.year) }
        onenativeEmit("Meeting#15", "month") { String(v.month) }
        onenativeEmit("Meeting#15", "hour") { String(v.hour) }
        onenativeEmit("Meeting#15", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#15", "week") { String(v.week) }
        onenativeEmit("Meeting#15", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#15", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#15", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#15", "weekStart") { ((v.weekStart).map { (x61: Date) -> String in onenativeDate(x61) } ?? "nil") }
        onenativeEmit("Meeting#15", "days") { String(v.days) }
        onenativeEmit("Meeting#15", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#16", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 0))
        onenativeEmit("Meeting#16", "id") { String(v.id) }
        onenativeEmit("Meeting#16", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#16", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#16", "end") { ((v.end).map { (x62: Date) -> String in onenativeDate(x62) } ?? "nil") }
        onenativeEmit("Meeting#16", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#16", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#16", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#16", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#16", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#16", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#16", "year") { String(v.year) }
        onenativeEmit("Meeting#16", "month") { String(v.month) }
        onenativeEmit("Meeting#16", "hour") { String(v.hour) }
        onenativeEmit("Meeting#16", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#16", "week") { String(v.week) }
        onenativeEmit("Meeting#16", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#16", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#16", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#16", "weekStart") { ((v.weekStart).map { (x63: Date) -> String in onenativeDate(x63) } ?? "nil") }
        onenativeEmit("Meeting#16", "days") { String(v.days) }
        onenativeEmit("Meeting#16", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#17", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 1798779599.5))
        onenativeEmit("Meeting#17", "id") { String(v.id) }
        onenativeEmit("Meeting#17", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#17", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#17", "end") { ((v.end).map { (x64: Date) -> String in onenativeDate(x64) } ?? "nil") }
        onenativeEmit("Meeting#17", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#17", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#17", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#17", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#17", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#17", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#17", "year") { String(v.year) }
        onenativeEmit("Meeting#17", "month") { String(v.month) }
        onenativeEmit("Meeting#17", "hour") { String(v.hour) }
        onenativeEmit("Meeting#17", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#17", "week") { String(v.week) }
        onenativeEmit("Meeting#17", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#17", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#17", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#17", "weekStart") { ((v.weekStart).map { (x65: Date) -> String in onenativeDate(x65) } ?? "nil") }
        onenativeEmit("Meeting#17", "days") { String(v.days) }
        onenativeEmit("Meeting#17", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#18", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 1835442309))
        onenativeEmit("Meeting#18", "id") { String(v.id) }
        onenativeEmit("Meeting#18", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#18", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#18", "end") { ((v.end).map { (x66: Date) -> String in onenativeDate(x66) } ?? "nil") }
        onenativeEmit("Meeting#18", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#18", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#18", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#18", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#18", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#18", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#18", "year") { String(v.year) }
        onenativeEmit("Meeting#18", "month") { String(v.month) }
        onenativeEmit("Meeting#18", "hour") { String(v.hour) }
        onenativeEmit("Meeting#18", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#18", "week") { String(v.week) }
        onenativeEmit("Meeting#18", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#18", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#18", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#18", "weekStart") { ((v.weekStart).map { (x67: Date) -> String in onenativeDate(x67) } ?? "nil") }
        onenativeEmit("Meeting#18", "days") { String(v.days) }
        onenativeEmit("Meeting#18", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#19", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 1805005800))
        onenativeEmit("Meeting#19", "id") { String(v.id) }
        onenativeEmit("Meeting#19", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#19", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#19", "end") { ((v.end).map { (x68: Date) -> String in onenativeDate(x68) } ?? "nil") }
        onenativeEmit("Meeting#19", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#19", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#19", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#19", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#19", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#19", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#19", "year") { String(v.year) }
        onenativeEmit("Meeting#19", "month") { String(v.month) }
        onenativeEmit("Meeting#19", "hour") { String(v.hour) }
        onenativeEmit("Meeting#19", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#19", "week") { String(v.week) }
        onenativeEmit("Meeting#19", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#19", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#19", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#19", "weekStart") { ((v.weekStart).map { (x69: Date) -> String in onenativeDate(x69) } ?? "nil") }
        onenativeEmit("Meeting#19", "days") { String(v.days) }
        onenativeEmit("Meeting#19", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#20", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: -14182940))
        onenativeEmit("Meeting#20", "id") { String(v.id) }
        onenativeEmit("Meeting#20", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#20", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#20", "end") { ((v.end).map { (x70: Date) -> String in onenativeDate(x70) } ?? "nil") }
        onenativeEmit("Meeting#20", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#20", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#20", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#20", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#20", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#20", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#20", "year") { String(v.year) }
        onenativeEmit("Meeting#20", "month") { String(v.month) }
        onenativeEmit("Meeting#20", "hour") { String(v.hour) }
        onenativeEmit("Meeting#20", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#20", "week") { String(v.week) }
        onenativeEmit("Meeting#20", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#20", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#20", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#20", "weekStart") { ((v.weekStart).map { (x71: Date) -> String in onenativeDate(x71) } ?? "nil") }
        onenativeEmit("Meeting#20", "days") { String(v.days) }
        onenativeEmit("Meeting#20", "sameDay") { String(v.sameDay) }
    }),
    ("Meeting#21", {
        let v: Meeting = Meeting(id: 42, title: "Hello", start: Date(timeIntervalSince1970: 1794598245), end: Date(timeIntervalSince1970: 2004105600))
        onenativeEmit("Meeting#21", "id") { String(v.id) }
        onenativeEmit("Meeting#21", "title") { onenativeQuote(v.title) }
        onenativeEmit("Meeting#21", "start") { onenativeDate(v.start) }
        onenativeEmit("Meeting#21", "end") { ((v.end).map { (x72: Date) -> String in onenativeDate(x72) } ?? "nil") }
        onenativeEmit("Meeting#21", "length") { onenativeDouble(Double(v.length)) }
        onenativeEmit("Meeting#21", "isLate") { String(v.isLate) }
        onenativeEmit("Meeting#21", "isPast") { String(v.isPast) }
        onenativeEmit("Meeting#21", "startsToday") { String(v.startsToday) }
        onenativeEmit("Meeting#21", "seconds") { onenativeDouble(Double(v.seconds)) }
        onenativeEmit("Meeting#21", "reminder") { onenativeDate(v.reminder) }
        onenativeEmit("Meeting#21", "year") { String(v.year) }
        onenativeEmit("Meeting#21", "month") { String(v.month) }
        onenativeEmit("Meeting#21", "hour") { String(v.hour) }
        onenativeEmit("Meeting#21", "weekday") { String(v.weekday) }
        onenativeEmit("Meeting#21", "week") { String(v.week) }
        onenativeEmit("Meeting#21", "tomorrow") { onenativeDate(v.tomorrow) }
        onenativeEmit("Meeting#21", "nextMonth") { onenativeDate(v.nextMonth) }
        onenativeEmit("Meeting#21", "dayStart") { onenativeDate(v.dayStart) }
        onenativeEmit("Meeting#21", "weekStart") { ((v.weekStart).map { (x73: Date) -> String in onenativeDate(x73) } ?? "nil") }
        onenativeEmit("Meeting#21", "days") { String(v.days) }
        onenativeEmit("Meeting#21", "sameDay") { String(v.sameDay) }
    }),
    ("MeetingText#0", {
        let v: MeetingText = MeetingText(date: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("MeetingText#0", "date") { onenativeDate(v.date) }
        onenativeEmit("MeetingText#0", "short") { onenativeQuote(v.short) }
        onenativeEmit("MeetingText#0", "medium") { onenativeQuote(v.medium) }
        onenativeEmit("MeetingText#0", "long") { onenativeQuote(v.long) }
        onenativeEmit("MeetingText#0", "full") { onenativeQuote(v.full) }
        onenativeEmit("MeetingText#0", "clock") { onenativeQuote(v.clock) }
        onenativeEmit("MeetingText#0", "clockWithSeconds") { onenativeQuote(v.clockWithSeconds) }
        onenativeEmit("MeetingText#0", "both") { onenativeQuote(v.both) }
        onenativeEmit("MeetingText#0", "heading") { onenativeQuote(v.heading) }
        onenativeEmit("MeetingText#0", "pattern") { onenativeQuote(v.pattern) }
        onenativeEmit("MeetingText#0", "file") { onenativeQuote(v.file) }
        onenativeEmit("MeetingText#0", "template") { onenativeQuote(v.template) }
        onenativeEmit("MeetingText#0", "iso") { onenativeQuote(v.iso) }
        onenativeEmit("MeetingText#0", "plain") { onenativeQuote(v.plain) }
        onenativeEmit("MeetingText#0", "abbreviated") { onenativeQuote(v.abbreviated) }
        onenativeEmit("MeetingText#0", "numeric") { onenativeQuote(v.numeric) }
        onenativeEmit("MeetingText#0", "complete") { onenativeQuote(v.complete) }
        onenativeEmit("MeetingText#0", "monthAndYear") { onenativeQuote(v.monthAndYear) }
        onenativeEmit("MeetingText#0", "dayOfWeek") { onenativeQuote(v.dayOfWeek) }
        onenativeEmit("MeetingText#0", "isoStyle") { onenativeQuote(v.isoStyle) }
    }),
    ("MeetingText#1", {
        let v: MeetingText = MeetingText(date: Date(timeIntervalSince1970: 0))
        onenativeEmit("MeetingText#1", "date") { onenativeDate(v.date) }
        onenativeEmit("MeetingText#1", "short") { onenativeQuote(v.short) }
        onenativeEmit("MeetingText#1", "medium") { onenativeQuote(v.medium) }
        onenativeEmit("MeetingText#1", "long") { onenativeQuote(v.long) }
        onenativeEmit("MeetingText#1", "full") { onenativeQuote(v.full) }
        onenativeEmit("MeetingText#1", "clock") { onenativeQuote(v.clock) }
        onenativeEmit("MeetingText#1", "clockWithSeconds") { onenativeQuote(v.clockWithSeconds) }
        onenativeEmit("MeetingText#1", "both") { onenativeQuote(v.both) }
        onenativeEmit("MeetingText#1", "heading") { onenativeQuote(v.heading) }
        onenativeEmit("MeetingText#1", "pattern") { onenativeQuote(v.pattern) }
        onenativeEmit("MeetingText#1", "file") { onenativeQuote(v.file) }
        onenativeEmit("MeetingText#1", "template") { onenativeQuote(v.template) }
        onenativeEmit("MeetingText#1", "iso") { onenativeQuote(v.iso) }
        onenativeEmit("MeetingText#1", "plain") { onenativeQuote(v.plain) }
        onenativeEmit("MeetingText#1", "abbreviated") { onenativeQuote(v.abbreviated) }
        onenativeEmit("MeetingText#1", "numeric") { onenativeQuote(v.numeric) }
        onenativeEmit("MeetingText#1", "complete") { onenativeQuote(v.complete) }
        onenativeEmit("MeetingText#1", "monthAndYear") { onenativeQuote(v.monthAndYear) }
        onenativeEmit("MeetingText#1", "dayOfWeek") { onenativeQuote(v.dayOfWeek) }
        onenativeEmit("MeetingText#1", "isoStyle") { onenativeQuote(v.isoStyle) }
    }),
    ("MeetingText#2", {
        let v: MeetingText = MeetingText(date: Date(timeIntervalSince1970: 1798779599.5))
        onenativeEmit("MeetingText#2", "date") { onenativeDate(v.date) }
        onenativeEmit("MeetingText#2", "short") { onenativeQuote(v.short) }
        onenativeEmit("MeetingText#2", "medium") { onenativeQuote(v.medium) }
        onenativeEmit("MeetingText#2", "long") { onenativeQuote(v.long) }
        onenativeEmit("MeetingText#2", "full") { onenativeQuote(v.full) }
        onenativeEmit("MeetingText#2", "clock") { onenativeQuote(v.clock) }
        onenativeEmit("MeetingText#2", "clockWithSeconds") { onenativeQuote(v.clockWithSeconds) }
        onenativeEmit("MeetingText#2", "both") { onenativeQuote(v.both) }
        onenativeEmit("MeetingText#2", "heading") { onenativeQuote(v.heading) }
        onenativeEmit("MeetingText#2", "pattern") { onenativeQuote(v.pattern) }
        onenativeEmit("MeetingText#2", "file") { onenativeQuote(v.file) }
        onenativeEmit("MeetingText#2", "template") { onenativeQuote(v.template) }
        onenativeEmit("MeetingText#2", "iso") { onenativeQuote(v.iso) }
        onenativeEmit("MeetingText#2", "plain") { onenativeQuote(v.plain) }
        onenativeEmit("MeetingText#2", "abbreviated") { onenativeQuote(v.abbreviated) }
        onenativeEmit("MeetingText#2", "numeric") { onenativeQuote(v.numeric) }
        onenativeEmit("MeetingText#2", "complete") { onenativeQuote(v.complete) }
        onenativeEmit("MeetingText#2", "monthAndYear") { onenativeQuote(v.monthAndYear) }
        onenativeEmit("MeetingText#2", "dayOfWeek") { onenativeQuote(v.dayOfWeek) }
        onenativeEmit("MeetingText#2", "isoStyle") { onenativeQuote(v.isoStyle) }
    }),
    ("MeetingText#3", {
        let v: MeetingText = MeetingText(date: Date(timeIntervalSince1970: 1835442309))
        onenativeEmit("MeetingText#3", "date") { onenativeDate(v.date) }
        onenativeEmit("MeetingText#3", "short") { onenativeQuote(v.short) }
        onenativeEmit("MeetingText#3", "medium") { onenativeQuote(v.medium) }
        onenativeEmit("MeetingText#3", "long") { onenativeQuote(v.long) }
        onenativeEmit("MeetingText#3", "full") { onenativeQuote(v.full) }
        onenativeEmit("MeetingText#3", "clock") { onenativeQuote(v.clock) }
        onenativeEmit("MeetingText#3", "clockWithSeconds") { onenativeQuote(v.clockWithSeconds) }
        onenativeEmit("MeetingText#3", "both") { onenativeQuote(v.both) }
        onenativeEmit("MeetingText#3", "heading") { onenativeQuote(v.heading) }
        onenativeEmit("MeetingText#3", "pattern") { onenativeQuote(v.pattern) }
        onenativeEmit("MeetingText#3", "file") { onenativeQuote(v.file) }
        onenativeEmit("MeetingText#3", "template") { onenativeQuote(v.template) }
        onenativeEmit("MeetingText#3", "iso") { onenativeQuote(v.iso) }
        onenativeEmit("MeetingText#3", "plain") { onenativeQuote(v.plain) }
        onenativeEmit("MeetingText#3", "abbreviated") { onenativeQuote(v.abbreviated) }
        onenativeEmit("MeetingText#3", "numeric") { onenativeQuote(v.numeric) }
        onenativeEmit("MeetingText#3", "complete") { onenativeQuote(v.complete) }
        onenativeEmit("MeetingText#3", "monthAndYear") { onenativeQuote(v.monthAndYear) }
        onenativeEmit("MeetingText#3", "dayOfWeek") { onenativeQuote(v.dayOfWeek) }
        onenativeEmit("MeetingText#3", "isoStyle") { onenativeQuote(v.isoStyle) }
    }),
    ("MeetingText#4", {
        let v: MeetingText = MeetingText(date: Date(timeIntervalSince1970: 1805005800))
        onenativeEmit("MeetingText#4", "date") { onenativeDate(v.date) }
        onenativeEmit("MeetingText#4", "short") { onenativeQuote(v.short) }
        onenativeEmit("MeetingText#4", "medium") { onenativeQuote(v.medium) }
        onenativeEmit("MeetingText#4", "long") { onenativeQuote(v.long) }
        onenativeEmit("MeetingText#4", "full") { onenativeQuote(v.full) }
        onenativeEmit("MeetingText#4", "clock") { onenativeQuote(v.clock) }
        onenativeEmit("MeetingText#4", "clockWithSeconds") { onenativeQuote(v.clockWithSeconds) }
        onenativeEmit("MeetingText#4", "both") { onenativeQuote(v.both) }
        onenativeEmit("MeetingText#4", "heading") { onenativeQuote(v.heading) }
        onenativeEmit("MeetingText#4", "pattern") { onenativeQuote(v.pattern) }
        onenativeEmit("MeetingText#4", "file") { onenativeQuote(v.file) }
        onenativeEmit("MeetingText#4", "template") { onenativeQuote(v.template) }
        onenativeEmit("MeetingText#4", "iso") { onenativeQuote(v.iso) }
        onenativeEmit("MeetingText#4", "plain") { onenativeQuote(v.plain) }
        onenativeEmit("MeetingText#4", "abbreviated") { onenativeQuote(v.abbreviated) }
        onenativeEmit("MeetingText#4", "numeric") { onenativeQuote(v.numeric) }
        onenativeEmit("MeetingText#4", "complete") { onenativeQuote(v.complete) }
        onenativeEmit("MeetingText#4", "monthAndYear") { onenativeQuote(v.monthAndYear) }
        onenativeEmit("MeetingText#4", "dayOfWeek") { onenativeQuote(v.dayOfWeek) }
        onenativeEmit("MeetingText#4", "isoStyle") { onenativeQuote(v.isoStyle) }
    }),
    ("MeetingText#5", {
        let v: MeetingText = MeetingText(date: Date(timeIntervalSince1970: -14182940))
        onenativeEmit("MeetingText#5", "date") { onenativeDate(v.date) }
        onenativeEmit("MeetingText#5", "short") { onenativeQuote(v.short) }
        onenativeEmit("MeetingText#5", "medium") { onenativeQuote(v.medium) }
        onenativeEmit("MeetingText#5", "long") { onenativeQuote(v.long) }
        onenativeEmit("MeetingText#5", "full") { onenativeQuote(v.full) }
        onenativeEmit("MeetingText#5", "clock") { onenativeQuote(v.clock) }
        onenativeEmit("MeetingText#5", "clockWithSeconds") { onenativeQuote(v.clockWithSeconds) }
        onenativeEmit("MeetingText#5", "both") { onenativeQuote(v.both) }
        onenativeEmit("MeetingText#5", "heading") { onenativeQuote(v.heading) }
        onenativeEmit("MeetingText#5", "pattern") { onenativeQuote(v.pattern) }
        onenativeEmit("MeetingText#5", "file") { onenativeQuote(v.file) }
        onenativeEmit("MeetingText#5", "template") { onenativeQuote(v.template) }
        onenativeEmit("MeetingText#5", "iso") { onenativeQuote(v.iso) }
        onenativeEmit("MeetingText#5", "plain") { onenativeQuote(v.plain) }
        onenativeEmit("MeetingText#5", "abbreviated") { onenativeQuote(v.abbreviated) }
        onenativeEmit("MeetingText#5", "numeric") { onenativeQuote(v.numeric) }
        onenativeEmit("MeetingText#5", "complete") { onenativeQuote(v.complete) }
        onenativeEmit("MeetingText#5", "monthAndYear") { onenativeQuote(v.monthAndYear) }
        onenativeEmit("MeetingText#5", "dayOfWeek") { onenativeQuote(v.dayOfWeek) }
        onenativeEmit("MeetingText#5", "isoStyle") { onenativeQuote(v.isoStyle) }
    }),
    ("MeetingText#6", {
        let v: MeetingText = MeetingText(date: Date(timeIntervalSince1970: 2004105600))
        onenativeEmit("MeetingText#6", "date") { onenativeDate(v.date) }
        onenativeEmit("MeetingText#6", "short") { onenativeQuote(v.short) }
        onenativeEmit("MeetingText#6", "medium") { onenativeQuote(v.medium) }
        onenativeEmit("MeetingText#6", "long") { onenativeQuote(v.long) }
        onenativeEmit("MeetingText#6", "full") { onenativeQuote(v.full) }
        onenativeEmit("MeetingText#6", "clock") { onenativeQuote(v.clock) }
        onenativeEmit("MeetingText#6", "clockWithSeconds") { onenativeQuote(v.clockWithSeconds) }
        onenativeEmit("MeetingText#6", "both") { onenativeQuote(v.both) }
        onenativeEmit("MeetingText#6", "heading") { onenativeQuote(v.heading) }
        onenativeEmit("MeetingText#6", "pattern") { onenativeQuote(v.pattern) }
        onenativeEmit("MeetingText#6", "file") { onenativeQuote(v.file) }
        onenativeEmit("MeetingText#6", "template") { onenativeQuote(v.template) }
        onenativeEmit("MeetingText#6", "iso") { onenativeQuote(v.iso) }
        onenativeEmit("MeetingText#6", "plain") { onenativeQuote(v.plain) }
        onenativeEmit("MeetingText#6", "abbreviated") { onenativeQuote(v.abbreviated) }
        onenativeEmit("MeetingText#6", "numeric") { onenativeQuote(v.numeric) }
        onenativeEmit("MeetingText#6", "complete") { onenativeQuote(v.complete) }
        onenativeEmit("MeetingText#6", "monthAndYear") { onenativeQuote(v.monthAndYear) }
        onenativeEmit("MeetingText#6", "dayOfWeek") { onenativeQuote(v.dayOfWeek) }
        onenativeEmit("MeetingText#6", "isoStyle") { onenativeQuote(v.isoStyle) }
    }),
    ("Price#0", {
        let v: Price = Price(amount: 2.5, seats: 42)
        onenativeEmit("Price#0", "amount") { onenativeDouble(Double(v.amount)) }
        onenativeEmit("Price#0", "seats") { String(v.seats) }
        onenativeEmit("Price#0", "decimal") { onenativeQuote(v.decimal) }
        onenativeEmit("Price#0", "money") { onenativeQuote(v.money) }
        onenativeEmit("Price#0", "dollars") { onenativeQuote(v.dollars) }
        onenativeEmit("Price#0", "share") { onenativeQuote(v.share) }
        onenativeEmit("Price#0", "rounded") { onenativeQuote(v.rounded) }
        onenativeEmit("Price#0", "seatsText") { onenativeQuote(v.seatsText) }
        onenativeEmit("Price#0", "twoDigits") { onenativeQuote(v.twoDigits) }
        onenativeEmit("Price#0", "padded") { onenativeQuote(v.padded) }
    }),
    ("Price#1", {
        let v: Price = Price(amount: 0.0, seats: 42)
        onenativeEmit("Price#1", "amount") { onenativeDouble(Double(v.amount)) }
        onenativeEmit("Price#1", "seats") { String(v.seats) }
        onenativeEmit("Price#1", "decimal") { onenativeQuote(v.decimal) }
        onenativeEmit("Price#1", "money") { onenativeQuote(v.money) }
        onenativeEmit("Price#1", "dollars") { onenativeQuote(v.dollars) }
        onenativeEmit("Price#1", "share") { onenativeQuote(v.share) }
        onenativeEmit("Price#1", "rounded") { onenativeQuote(v.rounded) }
        onenativeEmit("Price#1", "seatsText") { onenativeQuote(v.seatsText) }
        onenativeEmit("Price#1", "twoDigits") { onenativeQuote(v.twoDigits) }
        onenativeEmit("Price#1", "padded") { onenativeQuote(v.padded) }
    }),
    ("Price#2", {
        let v: Price = Price(amount: -0.5, seats: 42)
        onenativeEmit("Price#2", "amount") { onenativeDouble(Double(v.amount)) }
        onenativeEmit("Price#2", "seats") { String(v.seats) }
        onenativeEmit("Price#2", "decimal") { onenativeQuote(v.decimal) }
        onenativeEmit("Price#2", "money") { onenativeQuote(v.money) }
        onenativeEmit("Price#2", "dollars") { onenativeQuote(v.dollars) }
        onenativeEmit("Price#2", "share") { onenativeQuote(v.share) }
        onenativeEmit("Price#2", "rounded") { onenativeQuote(v.rounded) }
        onenativeEmit("Price#2", "seatsText") { onenativeQuote(v.seatsText) }
        onenativeEmit("Price#2", "twoDigits") { onenativeQuote(v.twoDigits) }
        onenativeEmit("Price#2", "padded") { onenativeQuote(v.padded) }
    }),
    ("Price#3", {
        let v: Price = Price(amount: 10000000000000000.0, seats: 42)
        onenativeEmit("Price#3", "amount") { onenativeDouble(Double(v.amount)) }
        onenativeEmit("Price#3", "seats") { String(v.seats) }
        onenativeEmit("Price#3", "decimal") { onenativeQuote(v.decimal) }
        onenativeEmit("Price#3", "money") { onenativeQuote(v.money) }
        onenativeEmit("Price#3", "dollars") { onenativeQuote(v.dollars) }
        onenativeEmit("Price#3", "share") { onenativeQuote(v.share) }
        onenativeEmit("Price#3", "rounded") { onenativeQuote(v.rounded) }
        onenativeEmit("Price#3", "seatsText") { onenativeQuote(v.seatsText) }
        onenativeEmit("Price#3", "twoDigits") { onenativeQuote(v.twoDigits) }
        onenativeEmit("Price#3", "padded") { onenativeQuote(v.padded) }
    }),
    ("Price#4", {
        let v: Price = Price(amount: 0.1, seats: 42)
        onenativeEmit("Price#4", "amount") { onenativeDouble(Double(v.amount)) }
        onenativeEmit("Price#4", "seats") { String(v.seats) }
        onenativeEmit("Price#4", "decimal") { onenativeQuote(v.decimal) }
        onenativeEmit("Price#4", "money") { onenativeQuote(v.money) }
        onenativeEmit("Price#4", "dollars") { onenativeQuote(v.dollars) }
        onenativeEmit("Price#4", "share") { onenativeQuote(v.share) }
        onenativeEmit("Price#4", "rounded") { onenativeQuote(v.rounded) }
        onenativeEmit("Price#4", "seatsText") { onenativeQuote(v.seatsText) }
        onenativeEmit("Price#4", "twoDigits") { onenativeQuote(v.twoDigits) }
        onenativeEmit("Price#4", "padded") { onenativeQuote(v.padded) }
    }),
    ("Price#5", {
        let v: Price = Price(amount: 2.5, seats: 0)
        onenativeEmit("Price#5", "amount") { onenativeDouble(Double(v.amount)) }
        onenativeEmit("Price#5", "seats") { String(v.seats) }
        onenativeEmit("Price#5", "decimal") { onenativeQuote(v.decimal) }
        onenativeEmit("Price#5", "money") { onenativeQuote(v.money) }
        onenativeEmit("Price#5", "dollars") { onenativeQuote(v.dollars) }
        onenativeEmit("Price#5", "share") { onenativeQuote(v.share) }
        onenativeEmit("Price#5", "rounded") { onenativeQuote(v.rounded) }
        onenativeEmit("Price#5", "seatsText") { onenativeQuote(v.seatsText) }
        onenativeEmit("Price#5", "twoDigits") { onenativeQuote(v.twoDigits) }
        onenativeEmit("Price#5", "padded") { onenativeQuote(v.padded) }
    }),
    ("Price#6", {
        let v: Price = Price(amount: 2.5, seats: -7)
        onenativeEmit("Price#6", "amount") { onenativeDouble(Double(v.amount)) }
        onenativeEmit("Price#6", "seats") { String(v.seats) }
        onenativeEmit("Price#6", "decimal") { onenativeQuote(v.decimal) }
        onenativeEmit("Price#6", "money") { onenativeQuote(v.money) }
        onenativeEmit("Price#6", "dollars") { onenativeQuote(v.dollars) }
        onenativeEmit("Price#6", "share") { onenativeQuote(v.share) }
        onenativeEmit("Price#6", "rounded") { onenativeQuote(v.rounded) }
        onenativeEmit("Price#6", "seatsText") { onenativeQuote(v.seatsText) }
        onenativeEmit("Price#6", "twoDigits") { onenativeQuote(v.twoDigits) }
        onenativeEmit("Price#6", "padded") { onenativeQuote(v.padded) }
    }),
    ("Price#7", {
        let v: Price = Price(amount: 2.5, seats: 2147483647)
        onenativeEmit("Price#7", "amount") { onenativeDouble(Double(v.amount)) }
        onenativeEmit("Price#7", "seats") { String(v.seats) }
        onenativeEmit("Price#7", "decimal") { onenativeQuote(v.decimal) }
        onenativeEmit("Price#7", "money") { onenativeQuote(v.money) }
        onenativeEmit("Price#7", "dollars") { onenativeQuote(v.dollars) }
        onenativeEmit("Price#7", "share") { onenativeQuote(v.share) }
        onenativeEmit("Price#7", "rounded") { onenativeQuote(v.rounded) }
        onenativeEmit("Price#7", "seatsText") { onenativeQuote(v.seatsText) }
        onenativeEmit("Price#7", "twoDigits") { onenativeQuote(v.twoDigits) }
        onenativeEmit("Price#7", "padded") { onenativeQuote(v.padded) }
    }),
    ("AgendaModel#0", {
        let v = AgendaModel()
        onenativeEmit("AgendaModel#0", "0.init.day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#0", "0.init.moves") { String(v.moves) }
        onenativeEmit("AgendaModel#0", "0.init.title") { onenativeQuote(v.title) }
        v.next()
        onenativeEmit("AgendaModel#0", "1.next().day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#0", "1.next().moves") { String(v.moves) }
        onenativeEmit("AgendaModel#0", "1.next().title") { onenativeQuote(v.title) }
        v.move(to: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("AgendaModel#0", "2.move(to:).day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#0", "2.move(to:).moves") { String(v.moves) }
        onenativeEmit("AgendaModel#0", "2.move(to:).title") { onenativeQuote(v.title) }
    }),
    ("AgendaModel#1", {
        let v = AgendaModel()
        onenativeEmit("AgendaModel#1", "0.init.day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#1", "0.init.moves") { String(v.moves) }
        onenativeEmit("AgendaModel#1", "0.init.title") { onenativeQuote(v.title) }
        v.next()
        onenativeEmit("AgendaModel#1", "1.next().day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#1", "1.next().moves") { String(v.moves) }
        onenativeEmit("AgendaModel#1", "1.next().title") { onenativeQuote(v.title) }
        v.move(to: Date(timeIntervalSince1970: 0))
        onenativeEmit("AgendaModel#1", "2.move(to:).day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#1", "2.move(to:).moves") { String(v.moves) }
        onenativeEmit("AgendaModel#1", "2.move(to:).title") { onenativeQuote(v.title) }
    }),
    ("AgendaModel#2", {
        let v = AgendaModel()
        onenativeEmit("AgendaModel#2", "0.init.day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#2", "0.init.moves") { String(v.moves) }
        onenativeEmit("AgendaModel#2", "0.init.title") { onenativeQuote(v.title) }
        v.next()
        onenativeEmit("AgendaModel#2", "1.next().day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#2", "1.next().moves") { String(v.moves) }
        onenativeEmit("AgendaModel#2", "1.next().title") { onenativeQuote(v.title) }
        v.move(to: Date(timeIntervalSince1970: 1798779599.5))
        onenativeEmit("AgendaModel#2", "2.move(to:).day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#2", "2.move(to:).moves") { String(v.moves) }
        onenativeEmit("AgendaModel#2", "2.move(to:).title") { onenativeQuote(v.title) }
    }),
    ("AgendaModel#3", {
        let v = AgendaModel()
        onenativeEmit("AgendaModel#3", "0.init.day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#3", "0.init.moves") { String(v.moves) }
        onenativeEmit("AgendaModel#3", "0.init.title") { onenativeQuote(v.title) }
        v.next()
        onenativeEmit("AgendaModel#3", "1.next().day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#3", "1.next().moves") { String(v.moves) }
        onenativeEmit("AgendaModel#3", "1.next().title") { onenativeQuote(v.title) }
        v.move(to: Date(timeIntervalSince1970: 1835442309))
        onenativeEmit("AgendaModel#3", "2.move(to:).day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#3", "2.move(to:).moves") { String(v.moves) }
        onenativeEmit("AgendaModel#3", "2.move(to:).title") { onenativeQuote(v.title) }
    }),
    ("AgendaModel#4", {
        let v = AgendaModel()
        onenativeEmit("AgendaModel#4", "0.init.day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#4", "0.init.moves") { String(v.moves) }
        onenativeEmit("AgendaModel#4", "0.init.title") { onenativeQuote(v.title) }
        v.next()
        onenativeEmit("AgendaModel#4", "1.next().day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#4", "1.next().moves") { String(v.moves) }
        onenativeEmit("AgendaModel#4", "1.next().title") { onenativeQuote(v.title) }
        v.move(to: Date(timeIntervalSince1970: 1805005800))
        onenativeEmit("AgendaModel#4", "2.move(to:).day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#4", "2.move(to:).moves") { String(v.moves) }
        onenativeEmit("AgendaModel#4", "2.move(to:).title") { onenativeQuote(v.title) }
    }),
    ("AgendaModel#5", {
        let v = AgendaModel()
        onenativeEmit("AgendaModel#5", "0.init.day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#5", "0.init.moves") { String(v.moves) }
        onenativeEmit("AgendaModel#5", "0.init.title") { onenativeQuote(v.title) }
        v.next()
        onenativeEmit("AgendaModel#5", "1.next().day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#5", "1.next().moves") { String(v.moves) }
        onenativeEmit("AgendaModel#5", "1.next().title") { onenativeQuote(v.title) }
        v.move(to: Date(timeIntervalSince1970: -14182940))
        onenativeEmit("AgendaModel#5", "2.move(to:).day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#5", "2.move(to:).moves") { String(v.moves) }
        onenativeEmit("AgendaModel#5", "2.move(to:).title") { onenativeQuote(v.title) }
    }),
    ("AgendaModel#6", {
        let v = AgendaModel()
        onenativeEmit("AgendaModel#6", "0.init.day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#6", "0.init.moves") { String(v.moves) }
        onenativeEmit("AgendaModel#6", "0.init.title") { onenativeQuote(v.title) }
        v.next()
        onenativeEmit("AgendaModel#6", "1.next().day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#6", "1.next().moves") { String(v.moves) }
        onenativeEmit("AgendaModel#6", "1.next().title") { onenativeQuote(v.title) }
        v.move(to: Date(timeIntervalSince1970: 2004105600))
        onenativeEmit("AgendaModel#6", "2.move(to:).day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#6", "2.move(to:).moves") { String(v.moves) }
        onenativeEmit("AgendaModel#6", "2.move(to:).title") { onenativeQuote(v.title) }
    }),
    ("AgendaModel#7", {
        let v = AgendaModel()
        onenativeEmit("AgendaModel#7", "0.init.day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#7", "0.init.moves") { String(v.moves) }
        onenativeEmit("AgendaModel#7", "0.init.title") { onenativeQuote(v.title) }
        v.next()
        onenativeEmit("AgendaModel#7", "1.next().day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#7", "1.next().moves") { String(v.moves) }
        onenativeEmit("AgendaModel#7", "1.next().title") { onenativeQuote(v.title) }
        v.move(to: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("AgendaModel#7", "2.move(to:).day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#7", "2.move(to:).moves") { String(v.moves) }
        onenativeEmit("AgendaModel#7", "2.move(to:).title") { onenativeQuote(v.title) }
        v.next()
        onenativeEmit("AgendaModel#7", "3.next().day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#7", "3.next().moves") { String(v.moves) }
        onenativeEmit("AgendaModel#7", "3.next().title") { onenativeQuote(v.title) }
        v.move(to: Date(timeIntervalSince1970: 1794598245))
        onenativeEmit("AgendaModel#7", "4.move(to:).day") { onenativeDate(v.day) }
        onenativeEmit("AgendaModel#7", "4.move(to:).moves") { String(v.moves) }
        onenativeEmit("AgendaModel#7", "4.move(to:).title") { onenativeQuote(v.title) }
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
