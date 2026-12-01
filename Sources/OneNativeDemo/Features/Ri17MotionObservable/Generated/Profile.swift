import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `Profile` (ObservableObjects.kt).
final class Profile: ObservableObject {
    @Published var title: String = "Hello"
    @Published var count: String = "5"

    init() {
    }

    func setTitle(_ value: String) {
        title = value
    }

    func setCount(_ value: String) {
        count = value
    }
}

extension Profile {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> Profile {
        Profile()
    }
}
