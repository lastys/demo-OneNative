import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `JetLaggedHomeScreenViewModel` (app/src/main/java/com/example/jetlagged/data/JetLaggedHomeScreenViewModel.kt).
final class JetLaggedHomeScreenViewModel: ObservableObject {
    @Published var uiState: JetLaggedHomeScreenState = JetLaggedHomeScreenState()

    init() {
    }
}

extension JetLaggedHomeScreenViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> JetLaggedHomeScreenViewModel {
        JetLaggedHomeScreenViewModel()
    }
}
