import Foundation

enum SleepTab: CaseIterable {
    case Day
    case Week
    case Month
    case SixMonths
    case OneYear

    var title: String {
        switch self {
        case .Day: return "sleep_tab_day_heading"
        case .Week: return "sleep_tab_week_heading"
        case .Month: return "sleep_tab_month_heading"
        case .SixMonths: return "sleep_tab_six_months_heading"
        case .OneYear: return "sleep_tab_one_year_heading"
        }
    }
}

