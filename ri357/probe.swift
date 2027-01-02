import Foundation

// OneNative remaining-issues 357: the text Foundation's date formatters write in the language the process was started in (-AppleLocale). A line is `<form>\t<value>\t<text>`; a character outside ASCII is \u{…}.
// A line that starts with `#` tells how the text is made (its pattern) and is not compared.
func shown(_ text: String) -> String { text.unicodeScalars.map { $0.value < 127 && $0.value > 31 ? String($0) : "\\u{" + String($0.value, radix: 16) + "}" }.joined() }
var out = "#locale\t\(Locale.current.identifier)\n"
func put() { FileHandle.standardOutput.write(out.data(using: .utf8)!); out = "" }
func line(_ form: String, _ value: String, _ text: String?) { out += "\(form)\t\(value)\t\(shown(text ?? "nil"))\n" }
NSTimeZone.default = TimeZone(identifier: "America/New_York")!

let moments: [Int] = [1794598245000, 1835442309000, 0, 1798779600000, 1783180800000]   // 2026-11-13 14:30:45, 2028-02-29 08:05:09 (New York), 1970, a midnight, a noon
func date(_ ms: Int) -> Date { Date(timeIntervalSince1970: Double(ms) / 1000) }

// 1. DateFormatter: the styles, a template
let styles: [(String, DateFormatter.Style)] = [("none", .none), ("short", .short), ("medium", .medium), ("long", .long), ("full", .full)]
for (d, dateStyle) in styles { for (t, timeStyle) in styles where (d != "none" || t != "none") {
    let f = DateFormatter(); f.dateStyle = dateStyle; f.timeStyle = timeStyle
    out += "#formatter.\(d).\(t)\t\(shown(f.dateFormat))\n"
    for m in moments { line("formatter.\(d).\(t)", "\(m)", f.string(from: date(m))) }
} }
for template in ["MMMd", "MMMMd", "yMMMd", "yMMMMd", "yMMMMEEEEd", "yMd", "Md", "yMMMM", "MMMEd", "EEEEMMMMd", "jm", "jms", "j", "Hm", "hm", "HHmm", "yMMMdjm", "yMdjm", "yMMMMdjm", "yMMMMEEEEdjm", "MMMdHm", "Ejm", "EEEEjm", "MMMEdjm"] {
    let f = DateFormatter(); f.setLocalizedDateFormatFromTemplate(template)
    out += "#template.\(template)\t\(shown(f.dateFormat))\n"
    for m in moments { line("template.\(template)", "\(m)", f.string(from: date(m))) }
}

put()
// 2. formatted(date:time:) and the parts of .dateTime
let days: [(String, Date.FormatStyle.DateStyle)] = [("omitted", .omitted), ("numeric", .numeric), ("abbreviated", .abbreviated), ("long", .long), ("complete", .complete)]
let times: [(String, Date.FormatStyle.TimeStyle)] = [("omitted", .omitted), ("shortened", .shortened), ("standard", .standard), ("complete", .complete)]
for m in moments {
    line("formatted", "\(m)", date(m).formatted())
    for (d, day) in days { for (t, time) in times where (d != "omitted" || t != "omitted") { line("formatted.\(d).\(t)", "\(m)", date(m).formatted(date: day, time: time)) } }
}
typealias S = Date.FormatStyle
let parts: [(String, S)] = [
    ("j", S.dateTime.hour()), ("j m", S.dateTime.hour().minute()), ("j m s", S.dateTime.hour().minute().second()), ("m s", S.dateTime.minute().second()), ("m", S.dateTime.minute()),
    ("jj mm", S.dateTime.hour(.twoDigits(amPM: .abbreviated)).minute(.twoDigits)), ("J m", S.dateTime.hour(.defaultDigits(amPM: .omitted)).minute()), ("JJ mm", S.dateTime.hour(.twoDigits(amPM: .omitted)).minute(.twoDigits)),
    ("j mm", S.dateTime.hour().minute(.twoDigits)), ("jj", S.dateTime.hour(.twoDigits(amPM: .abbreviated))), ("jj m", S.dateTime.hour(.twoDigits(amPM: .abbreviated)).minute()), ("JJ mm ss", S.dateTime.hour(.twoDigits(amPM: .omitted)).minute(.twoDigits).second(.twoDigits)),
    ("j m z", S.dateTime.hour().minute().timeZone()),
    ("y", S.dateTime.year()), ("MMMM y", S.dateTime.month(.wide).year()), ("MMM y", S.dateTime.month().year()), ("M y", S.dateTime.month(.defaultDigits).year()), ("M yy", S.dateTime.month(.defaultDigits).year(.twoDigits)),
    ("MMM", S.dateTime.month()), ("MMMM", S.dateTime.month(.wide)), ("M", S.dateTime.month(.defaultDigits)), ("MM", S.dateTime.month(.twoDigits)), ("d", S.dateTime.day()), ("dd", S.dateTime.day(.twoDigits)),
    ("d MMM", S.dateTime.day().month()), ("d MMMM", S.dateTime.day().month(.wide)), ("d MMM y", S.dateTime.day().month().year()), ("d MMMM y", S.dateTime.day().month(.wide).year()), ("M d", S.dateTime.month(.defaultDigits).day()),
    ("MM dd", S.dateTime.month(.twoDigits).day(.twoDigits)), ("MM dd y", S.dateTime.month(.twoDigits).day(.twoDigits).year()),
    ("EEE", S.dateTime.weekday()), ("EEEE", S.dateTime.weekday(.wide)), ("EEEE d", S.dateTime.weekday(.wide).day()), ("EEE d", S.dateTime.weekday().day()), ("EEE d MMM", S.dateTime.weekday().day().month()), ("EEEE d MMM", S.dateTime.weekday(.wide).day().month()),
    ("EEEE d MMMM", S.dateTime.weekday(.wide).day().month(.wide)), ("EEE d MMM y", S.dateTime.weekday().day().month().year()), ("EEEE d MMMM y", S.dateTime.weekday(.wide).day().month(.wide).year()), ("EEEE d MMM y", S.dateTime.weekday(.wide).day().month().year()),
    ("EEE j m", S.dateTime.weekday().hour().minute()), ("EEEE j m", S.dateTime.weekday(.wide).hour().minute()), ("EEE d j m", S.dateTime.weekday().day().hour().minute()), ("d MMM j m", S.dateTime.day().month().hour().minute()), ("d MMMM j m", S.dateTime.day().month(.wide).hour().minute()),
    ("EEE d MMM y j m", S.dateTime.weekday().day().month().year().hour().minute()), ("M d j m", S.dateTime.month(.defaultDigits).day().hour().minute()), ("EEEE d MMMM j m", S.dateTime.weekday(.wide).day().month(.wide).hour().minute()),
    ("y MMM d jj mm", S.dateTime.year().month().day().hour(.twoDigits(amPM: .abbreviated)).minute(.twoDigits)), ("y M d JJ mm", S.dateTime.year().month(.defaultDigits).day().hour(.twoDigits(amPM: .omitted)).minute(.twoDigits)),
    ("QQQ y", S.dateTime.quarter().year()), ("G y", S.dateTime.era().year()), ("w", S.dateTime.week()),
]
for (name, style) in parts { for m in moments { line("parts.\(name)", "\(m)", date(m).formatted(style)) } }
let spansOfDays: [(String, Int, Int)] = [("day", 1835442309000, 1835472309000), ("days", 1835442309000, 1835615109000), ("years", 1794598245000, 1835442309000), ("early", 1798779600000, 1798786800000), ("early days", 1798779600000, 1798959900000)]
for (name, a, b) in spansOfDays {
    line("interval", name, (date(a)..<date(b)).formatted())
    for (d, day) in days { for (t, time) in times.prefix(3) where (d != "omitted" || t != "omitted") { line("interval.\(d).\(t)", name, (date(a)..<date(b)).formatted(date: day, time: time)) } }
}

put()
// 3. DateComponentsFormatter
let units: [(String, NSCalendar.Unit, (Int) -> DateComponents)] = [("year", .year, { DateComponents(year: $0) }), ("month", .month, { DateComponents(month: $0) }), ("weekOfMonth", .weekOfMonth, { DateComponents(weekOfMonth: $0) }), ("day", .day, { DateComponents(day: $0) }),
    ("hour", .hour, { DateComponents(hour: $0) }), ("minute", .minute, { DateComponents(minute: $0) }), ("second", .second, { DateComponents(second: $0) })]
let spanStyles: [(String, DateComponentsFormatter.UnitsStyle)] = [("positional", .positional), ("abbreviated", .abbreviated), ("short", .short), ("full", .full), ("spellOut", .spellOut), ("brief", .brief)]
for (s, style) in spanStyles {
    for (u, unit, made) in units { for value in [0, 1, 2, 3, 5, 16, 1234] where !(value == 1234 && u != "hour") {
        let f = DateComponentsFormatter(); f.allowedUnits = [unit]; f.unitsStyle = style
        line("span.\(s).\(u)", "\(value)", f.string(from: made(value)))
    } }
    let sets: [(String, NSCalendar.Unit)] = [("hm", [.hour, .minute]), ("dhm", [.day, .hour, .minute]), ("hms", [.hour, .minute, .second]), ("ms", [.minute, .second])]
    for (name, set) in sets { for seconds in [0, 45, 960, 3600, 5400, 3725, 90061, 183900] {
        let f = DateComponentsFormatter(); f.allowedUnits = set; f.unitsStyle = style
        line("span.\(s).\(name)", "\(seconds)", f.string(from: TimeInterval(seconds)))
    } }
    if s == "positional" { continue }   // Foundation raises an exception for units with a gap (no weeks)
    let f = DateComponentsFormatter(); f.allowedUnits = [.year, .month, .day]; f.unitsStyle = style
    line("span.\(s).ymd", "dates", f.string(from: date(moments[0]), to: date(moments[1])))
}

put()
// 4. RelativeDateTimeFormatter and .relative
let widths: [(String, RelativeDateTimeFormatter.UnitsStyle)] = [("full", .full), ("spellOut", .spellOut), ("short", .short), ("abbreviated", .abbreviated)]
for (w, width) in widths { for (n, named) in [("numeric", RelativeDateTimeFormatter.DateTimeStyle.numeric), ("named", .named)] {
    let f = RelativeDateTimeFormatter(); f.unitsStyle = width; f.dateTimeStyle = named
    for (u, _, made) in units { for value in [-5, -3, -2, -1, 0, 1, 2, 3, 5] { line("relative.\(w).\(n).\(u)", "\(value)", f.localizedString(from: made(value))) } }
} }
let sinceWidths: [(String, Date.RelativeFormatStyle.UnitsStyle)] = [("full", .wide), ("spellOut", .spellOut), ("short", .abbreviated), ("abbreviated", .narrow)]
for (w, width) in sinceWidths { for (n, named) in [("numeric", Date.RelativeFormatStyle.Presentation.numeric), ("named", .named)] {
    for seconds in [-34560000, -3024000, -864000, -172800, -86400, -10800, -90, -5, 60, 7200, 86400, 172800, 691200, 3024000, 34560000] {
        line("since.\(w).\(n)", "\(seconds)", Date(timeIntervalSinceNow: Double(seconds) + (seconds > 0 ? 0.3 : -0.3)).formatted(.relative(presentation: named, unitsStyle: width)))
    }
} }
put()
