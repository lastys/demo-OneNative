import Foundation

indirect enum DeepLink: Hashable {
    case showCountryFlag(String)
}

protocol DeepLinksHandler {
    func open(_ deepLink: DeepLink)
}

