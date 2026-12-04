import Foundation
import Combine
import RxRelay

/// Translated by OneNative from the Kotlin ViewModel `ArchiveSettingCellViewModel` (app\src\main\java\com\onenative\barksrc\screens\ArchiveSettingCellViewModel.kt).
final class ArchiveSettingCellViewModel: ObservableObject {
    var on: BehaviorRelay<Bool>

    init(on: BehaviorRelay<Bool>) {
        self.on = on

    }
}

extension ArchiveSettingCellViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make(on: BehaviorRelay<Bool>) -> ArchiveSettingCellViewModel {
        ArchiveSettingCellViewModel(on: on)
    }
}
