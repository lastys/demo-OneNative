import Foundation

extension Date {
    /// One hour ago.
    static var lastHour: Date { Date().addingTimeInterval(-3600) }

    /// The start of yesterday.
    static var yesterday: Date { Calendar.current.date(byAdding: .day, value: -1, to: Calendar.current.startOfDay(for: Date()))! }

    /// One month ago.
    static var lastMonth: Date { Calendar.current.date(byAdding: .month, value: -1, to: Date())! }
}
