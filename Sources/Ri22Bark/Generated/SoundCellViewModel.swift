import Foundation
import Combine
import RxRelay

/// Translated by OneNative from the Kotlin ViewModel `SoundCellViewModel` (app\src\main\java\com\onenative\barksrc\screens\SoundCellViewModel.kt).
final class SoundCellViewModel: ObservableObject {
    private let model: any AVURLAsset
    let name: BehaviorRelay<String> = BehaviorRelay<String>(value: "")
    let copyNameAction: PublishRelay<String> = PublishRelay<String>()

    init(model: any AVURLAsset) {
        self.model = model
    }

    // TODO(OneNative): `duration` was not translated — the type `CMTime` isn't a primitive, collection or type declared in the project

    // TODO(OneNative): `playAction` was not translated — the type `CFURL` isn't a primitive, collection or type declared in the project

    // TODO(OneNative): the Kotlin `init { }` block was not translated — the member call `.accept(…)` on `BehaviorRelay<String>` isn't in the supported subset
    //   name.accept(model.url.deletingPathExtension().lastPathComponent)
    //           duration.accept(model.duration)
}

extension SoundCellViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make() -> SoundCellViewModel {
        SoundCellViewModel(model: AppDependencies.aVURLAsset)
    }
}
