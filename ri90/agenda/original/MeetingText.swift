import Foundation

/// A meeting's date as the app writes it.
struct MeetingText {
    var date: Date

    var short: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter.string(from: date)
    }
    var medium: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }
    var long: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        return formatter.string(from: date)
    }
    var full: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        return formatter.string(from: date)
    }
    var clock: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
    var clockWithSeconds: String {
        let formatter = DateFormatter()
        formatter.timeStyle = .medium
        return formatter.string(from: date)
    }
    var both: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
    var heading: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .full
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }

    var pattern: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, d MMMM yyyy HH:mm"
        return formatter.string(from: date)
    }
    var file: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSXXX"
        return formatter.string(from: date)
    }
    var template: String {
        let formatter = DateFormatter()
        formatter.setLocalizedDateFormatFromTemplate("MMMMd")
        return formatter.string(from: date)
    }
    var iso: String { ISO8601DateFormatter().string(from: date) }

    var plain: String { date.formatted() }
    var abbreviated: String { date.formatted(date: .abbreviated, time: .shortened) }
    var numeric: String { date.formatted(date: .numeric, time: .omitted) }
    var complete: String { date.formatted(date: .complete, time: .omitted) }
    var monthAndYear: String { date.formatted(.dateTime.month(.wide).year()) }
    var dayOfWeek: String { date.formatted(.dateTime.weekday(.wide).day().month()) }
    var isoStyle: String { date.formatted(.iso8601) }
}
