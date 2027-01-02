import Foundation
struct MeetingText {
    var date: Date
    private func styled(_ day: DateFormatter.Style, _ time: DateFormatter.Style) -> String {
        let f = DateFormatter()
        f.dateStyle = day
        f.timeStyle = time
        return f.string(from: date)
    }
    var short: String { styled(.short, .none) }
    var long: String { self.styled(.long, .short) }
    func picked(_ big: Bool) -> String { styled(big ? .full : .medium, .none) }
}
func dateText(_ day: Date, style: DateFormatter.Style = .medium, time: DateFormatter.Style = .none) -> String {
    let f = DateFormatter()
    f.dateStyle = style
    f.timeStyle = time
    return f.string(from: day)
}
struct Money {
    var amount: Double
    func text(style: NumberFormatter.Style, rounding: NumberFormatter.RoundingMode = .halfEven) -> String {
        let f = NumberFormatter()
        f.numberStyle = style
        f.roundingMode = rounding
        return f.string(from: NSNumber(value: amount)) ?? ""
    }
    var price: String { text(style: .currency) }
    var percent: String { text(style: .percent, rounding: .down) }
}
extension Date {
    func adding(_ n: Int, _ part: Calendar.Component) -> Date { Calendar.current.date(byAdding: part, value: n, to: self) ?? self }
    func parts(_ set: Set<Calendar.Component>) -> DateComponents { Calendar.current.dateComponents(set, from: self) }
    var tomorrow: Date { adding(1, .day) }
    var monthDay: Int { parts([.month, .day]).day ?? 0 }
    func text(_ style: DateFormatter.Style) -> String { dateText(self, style: style, time: .short) }
}
enum Spans {
    static func span(_ seconds: Double, _ style: DateComponentsFormatter.UnitsStyle) -> String {
        let f = DateComponentsFormatter()
        f.unitsStyle = style
        f.allowedUnits = [.hour, .minute]
        return f.string(from: seconds) ?? ""
    }
    static func ago(_ d: Date, style: RelativeDateTimeFormatter.UnitsStyle, named: RelativeDateTimeFormatter.DateTimeStyle) -> String {
        let f = RelativeDateTimeFormatter()
        f.unitsStyle = style
        f.dateTimeStyle = named
        return f.localizedString(for: d, relativeTo: d.adding(3, .day))
    }
    static func size(_ n: Int64, as style: ByteCountFormatter.CountStyle) -> String { ByteCountFormatter.string(fromByteCount: n, countStyle: style) }
}
struct Use {
    let when: Date
    var a: String { when.text(.long) }
    var b: Date { when.adding(2, .month) }
    var c: String { Spans.span(5400.0, .abbreviated) }
    var d: String { Spans.span(5400.0, .full) }
    var e: String { Spans.ago(when, style: .short, named: .named) }
    var g: String { Spans.size(2000, as: .file) }
    var h: String { dateText(when, style: .short) }
    var i: String { Money(amount: 3).text(style: .decimal) }
}
struct Setup {
    var style: DateFormatter.Style
    var part: Calendar.Component
    init(style: DateFormatter.Style, part: Calendar.Component = .day) { self.style = style; self.part = part }
    static let brief = Setup(style: .short, part: .day)
    static let monthly = Setup(style: .long, part: .month)
    static func named(_ n: String) -> Setup { Setup(style: n == "x" ? .full : .none, part: .year) }
}
struct Member {
    var style: DateFormatter.Style = .medium
    var width: MeasurementFormatter.UnitStyle
    static let one = Member(style: .short, width: .long)
    static let two = Member(width: .short)
}
