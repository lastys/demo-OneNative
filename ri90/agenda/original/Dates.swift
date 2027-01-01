import Foundation

/// What the app reads from and writes to a text.
enum Dates {
    static func day(from text: String) -> Date? {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter.date(from: text)
    }
    static func moment(from text: String) -> Date? {
        ISO8601DateFormatter().date(from: text)
    }
    static func span(_ seconds: Int) -> String {
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.hour, .minute]
        formatter.unitsStyle = .abbreviated
        return formatter.string(from: TimeInterval(seconds)) ?? ""
    }
    static func ago(_ date: Date, _ now: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        return formatter.localizedString(for: date, relativeTo: now)
    }
}

enum Entry {
    case meeting(Date)
    case allDay(Date, String)
    case none
}
