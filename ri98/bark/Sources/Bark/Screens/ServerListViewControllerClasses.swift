import Foundation

indirect enum ServerActionType: Hashable {
    case select
    case copy
    case reset(String?)
    case delete
    case setName(String?)
}

