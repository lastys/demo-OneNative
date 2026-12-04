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
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`when` shape this translator does not recognize: `return when (thi ) {                 Me ageDeleteTimeRange.la tHour -> "la tHour".localized                 Me` (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported). Original Kotlin:
    // return when (this) {
    //                 MessageDeleteTimeRange.lastHour -> "lastHour".localized
    //                 MessageDeleteTimeRange.today -> "today".localized
    //                 MessageDeleteTimeRange.todayAndYesterday -> "todayAndYesterday".localized
    //                 MessageDeleteTimeRange.lastMonth -> "lastMonth".localized
    //                 MessageDeleteTimeRange.allTime -> "allTime".localized
    //                 MessageDeleteTimeRange.beforeOneHour -> "beforeAnHour".localized
    //                 MessageDeleteTimeRange.beforeToday -> "beforeToday".localized
    //                 MessageDeleteTimeRange.beforeYesterday -> "beforeYesterday".localized
    //                 MessageDeleteTimeRange.beforeOneMonth -> "beforeAMonth".localized
    //             }
    var string: String {
        fatalError("TODO: port from Kotlin")
    }

    // from MessageDeleteTimeRange.startDate
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`when` shape this translator does not recognize: `return when (thi ) {                 Me ageDeleteTimeRange.la tHour -> Date.la tHour                 Me ageDel` (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported). Original Kotlin:
    // return when (this) {
    //                 MessageDeleteTimeRange.lastHour -> Date.lastHour
    //                 MessageDeleteTimeRange.today -> Date().startOfDay
    //                 MessageDeleteTimeRange.todayAndYesterday -> Date.yesterday
    //                 MessageDeleteTimeRange.lastMonth -> Date.lastMonth
    //                 MessageDeleteTimeRange.allTime, MessageDeleteTimeRange.beforeOneHour, MessageDeleteTimeRange.beforeToday, MessageDeleteTimeRange.beforeYesterday, MessageDeleteTimeRange.beforeOneMonth -> Date(timeIntervalSince1970 = 0)
    //             }
    var startDate: Date {
        fatalError("TODO: port from Kotlin")
    }

    // from MessageDeleteTimeRange.endDate
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`when` shape this translator does not recognize: `return when (thi ) {                 Me ageDeleteTimeRange.la tHour, Me ageDeleteTimeRange.today, Me ageDelete` (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported). Original Kotlin:
    // return when (this) {
    //                 MessageDeleteTimeRange.lastHour, MessageDeleteTimeRange.today, MessageDeleteTimeRange.todayAndYesterday, MessageDeleteTimeRange.lastMonth, MessageDeleteTimeRange.allTime -> Date()
    //                 MessageDeleteTimeRange.beforeOneHour -> Date.lastHour
    //                 MessageDeleteTimeRange.beforeToday -> Date().startOfDay
    //                 MessageDeleteTimeRange.beforeYesterday -> Date.yesterday
    //                 MessageDeleteTimeRange.beforeOneMonth -> Date.lastMonth
    //             }
    var endDate: Date {
        fatalError("TODO: port from Kotlin")
    }
}

