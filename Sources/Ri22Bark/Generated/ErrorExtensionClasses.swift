import Foundation

indirect enum ApiError: Hashable {
    case Error(String)
    case AccountBanned(String)
}

