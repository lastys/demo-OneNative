import Foundation

enum MessageDeleteTimeRange {
    case lastHour
    case today
    case todayAndYesterday
    case lastMonth
    case allTime
    case beforeOneHour
    case beforeToday
    case beforeYesterday
    case beforeOneMonth

    // from MessageDeleteTimeRange.string
    var string: String {
        switch self {
        case MessageDeleteTimeRange.lastHour:
            return "lastHour".localized
        case MessageDeleteTimeRange.today:
            return "today".localized
        case MessageDeleteTimeRange.todayAndYesterday:
            return "todayAndYesterday".localized
        case MessageDeleteTimeRange.lastMonth:
            return "lastMonth".localized
        case MessageDeleteTimeRange.allTime:
            return "allTime".localized
        case MessageDeleteTimeRange.beforeOneHour:
            return "beforeAnHour".localized
        case MessageDeleteTimeRange.beforeToday:
            return "beforeToday".localized
        case MessageDeleteTimeRange.beforeYesterday:
            return "beforeYesterday".localized
        case MessageDeleteTimeRange.beforeOneMonth:
            return "beforeAMonth".localized
        }
    }

    // from MessageDeleteTimeRange.startDate
    var startDate: Date {
        switch self {
        case MessageDeleteTimeRange.lastHour:
            return Date.lastHour
        case MessageDeleteTimeRange.today:
            return Date().startOfDay
        case MessageDeleteTimeRange.todayAndYesterday:
            return Date.yesterday
        case MessageDeleteTimeRange.lastMonth:
            return Date.lastMonth
        case MessageDeleteTimeRange.allTime, MessageDeleteTimeRange.beforeOneHour, MessageDeleteTimeRange.beforeToday, MessageDeleteTimeRange.beforeYesterday, MessageDeleteTimeRange.beforeOneMonth:
            return Date(timeIntervalSince1970: 0)
        }
    }

    // from MessageDeleteTimeRange.endDate
    var endDate: Date {
        switch self {
        case MessageDeleteTimeRange.lastHour, MessageDeleteTimeRange.today, MessageDeleteTimeRange.todayAndYesterday, MessageDeleteTimeRange.lastMonth, MessageDeleteTimeRange.allTime:
            return Date()
        case MessageDeleteTimeRange.beforeOneHour:
            return Date.lastHour
        case MessageDeleteTimeRange.beforeToday:
            return Date().startOfDay
        case MessageDeleteTimeRange.beforeYesterday:
            return Date.yesterday
        case MessageDeleteTimeRange.beforeOneMonth:
            return Date.lastMonth
        }
    }
}

