import Foundation
import Combine
import RxCocoa

/// Translated by OneNative from the Kotlin ViewModel `MutableTextCellViewModel` (app\src\main\java\com\onenative\barksrc\screens\MutableTextCellViewModel.kt).
final class MutableTextCellViewModel: ObservableObject {
    var title: String
    var text: Driver<String>

    init(title: String, text: Driver<String>) {
        self.title = title
        self.text = text

    }
}

extension MutableTextCellViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make(title: String, text: Driver<String>) -> MutableTextCellViewModel {
        MutableTextCellViewModel(title: title, text: text)
    }
}
