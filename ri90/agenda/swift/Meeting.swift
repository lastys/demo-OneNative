import Foundation

/// One meeting of the agenda: what is asked of a date beside showing it.
struct Meeting: Identifiable, Hashable {
    let id: Int
    var title: String
    var start: Date
    var end: Date?

    var length: TimeInterval { (end ?? start).timeIntervalSince(start) }
    var isLate: Bool { (end ?? start) < start }
    var isPast: Bool { start < Date() }
    var startsToday: Bool { Calendar.current.isDateInToday(start) }
    var seconds: Double { start.timeIntervalSince1970 }
    var reminder: Date { start.addingTimeInterval(-900) }

    var year: Int { Calendar.current.component(.year, from: start) }
    var month: Int { Calendar.current.component(.month, from: start) }
    var hour: Int { Calendar.current.component(.hour, from: start) }
    var weekday: Int { Calendar.current.component(.weekday, from: start) }
    var week: Int { Calendar.current.component(.weekOfYear, from: start) }
    var tomorrow: Date { Calendar.current.date(byAdding: .day, value: 1, to: start) ?? start }
    var nextMonth: Date { Calendar.current.date(byAdding: .month, value: 1, to: start) ?? start }
    var dayStart: Date { Calendar.current.startOfDay(for: start) }
    var weekStart: Date? { Calendar.current.dateInterval(of: .weekOfYear, for: start)?.start }
    var days: Int { Calendar.current.dateComponents([.day], from: start, to: end ?? start).day ?? 0 }
    var sameDay: Bool { Calendar.current.isDate(start, inSameDayAs: end ?? start) }
}
