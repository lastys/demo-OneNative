import Foundation
import Combine
import AVFoundation
import RxRelay

/// Translated by OneNative from the Kotlin ViewModel `SoundCellViewModel` (app\src\main\java\com\onenative\barksrc\screens\SoundCellViewModel.kt).
final class SoundCellViewModel: ObservableObject {
    let model: AVURLAsset
    let name: BehaviorRelay<String> = BehaviorRelay<String>(value: "")
    let duration: BehaviorRelay<CMTime> = BehaviorRelay<CMTime>(value: CMTime.zero)
    let copyNameAction: PublishRelay<String> = PublishRelay<String>()

    init(model: AVURLAsset) {
        self.model = model
        name.accept(model.url.deletingPathExtension().lastPathComponent)
        duration.accept(model.duration)
    }

    // TODO(OneNative): `playAction` was not translated — the type `CFURL` isn't a primitive, collection or type declared in the project
}

extension SoundCellViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make(model: AVURLAsset) -> SoundCellViewModel {
        SoundCellViewModel(model: model)
    }
}
