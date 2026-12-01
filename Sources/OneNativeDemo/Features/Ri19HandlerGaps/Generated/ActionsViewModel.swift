import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `ActionsViewModel` (app\src\main\java\com\example\ri19\ActionsViewModel.kt).
final class ActionsViewModel: ObservableObject {
    @Published private(set) var message: String = ""

    init() {
    }

    func record(_ name: String) {
        message = "Recorded " + name
    }
}

extension ActionsViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> ActionsViewModel {
        ActionsViewModel()
    }
}
