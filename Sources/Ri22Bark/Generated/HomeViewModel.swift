import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `HomeViewModel` (app\src\main\java\com\onenative\barksrc\screens\HomeViewModel.kt).
final class HomeViewModel: ObservableObject {

    init() {
    }

    // TODO(OneNative): `transform()` was not translated — an overridden function

    // TODO(OneNative): `sendTestPush()` was not translated — the type `ExampleType` isn't a primitive, collection or type declared in the project

    // TODO(OneNative): `makeTestRequest()` was not translated — the type `ExampleType` isn't a primitive, collection or type declared in the project

    // TODO(OneNative): `makeExampleText()` was not translated — the type `ExampleType` isn't a primitive, collection or type declared in the project
}

extension HomeViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> HomeViewModel {
        HomeViewModel()
    }
}
