import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `SectionViewModel` (app\src\main\java\com\onenative\barksrc\screens\SectionViewModeliPad.kt).
final class SectionViewModel: ObservableObject {

    init() {
    }

    func transform(input: Input) -> Output {
        let sectionItems = initSectionItems()
        return Output(items: sectionItems)
    }

    // TODO(OneNative): `initSectionItems()` was not translated — the type `SectionModel` isn't a primitive, collection or type declared in the project
}

extension SectionViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> SectionViewModel {
        SectionViewModel()
    }
}
