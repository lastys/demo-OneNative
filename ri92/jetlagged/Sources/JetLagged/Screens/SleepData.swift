import Foundation

enum SleepType: CaseIterable {
    case Awake
    case REM
    case Light
    case Deep

    var title: Int {
        switch self {
        case .Awake: return "sleep_type_awake"
        case .REM: return "sleep_type_rem"
        case .Light: return "sleep_type_light"
        case .Deep: return "sleep_type_deep"
        }
    }
}

