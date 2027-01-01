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
}

enum Entry {
    case meeting(Date)
    case allDay(Date, String)
    case none
}
