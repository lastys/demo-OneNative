import Foundation
import Combine

/// Translated by OneNative from the Kotlin ViewModel `SoundCellViewModel` (app/src/main/java/com/onenative/bark/screens/SoundCellViewModel.kt).
final class SoundCellViewModel: ObservableObject {
    // declined (no iOS form): `AVURLAsset`
    // let model: AVURLAsset
    // declined (no iOS form): `String`
    // let name: BehaviorRelay<String> = BehaviorRelay<String>(value: "")
    // declined (no iOS form): `CMTime`
    // let duration: BehaviorRelay<CMTime> = BehaviorRelay<CMTime>(value: CMTime.zero)
    // declined (no iOS form): `String`
    // let copyNameAction: PublishRelay<String> = PublishRelay<String>()

    // declined (no iOS form): `AVURLAsset`
    // init(model: AVURLAsset) {
    // self.model = model
    // name.accept(model.url.deletingPathExtension().lastPathComponent)
    // duration.accept(model.duration)
    // }

    // TODO(OneNative): `playAction` was not translated — the type `CFURL` isn't a primitive, collection or type declared in the project
}

extension SoundCellViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    // declined (no iOS form): `AVURLAsset`
    // static func make(model: AVURLAsset) -> SoundCellViewModel {
    // SoundCellViewModel(model: model)
    // }
}
