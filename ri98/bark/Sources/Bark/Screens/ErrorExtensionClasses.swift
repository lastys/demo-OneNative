import Foundation

indirect enum ApiError: Error, Hashable {
    case Error(String)
    case AccountBanned(String)
}

