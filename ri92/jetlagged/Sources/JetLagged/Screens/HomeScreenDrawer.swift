import Foundation

enum DrawerState {
    case Open
    case Closed
}

enum Screen {
    case Home
    case SleepDetails
    case Leaderboard
    case Settings

    var text: String {
        switch self {
        case .Home: return "Home"
        case .SleepDetails: return "Sleep"
        case .Leaderboard: return "Leaderboard"
        case .Settings: return "Settings"
        }
    }

    var icon: String {
        switch self {
        case .Home: return "ic_home"
        case .SleepDetails: return "ic_bedtime"
        case .Leaderboard: return "ic_leaderboard"
        case .Settings: return "ic_settings"
        }
    }
}

