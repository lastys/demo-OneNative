import Foundation
import Combine
import RxSwift

/// Translated by OneNative from the Kotlin ViewModel `SoundsViewModel` (app\src\main\java\com\onenative\barksrc\screens\SoundsViewModel.kt).
final class SoundsViewModel: ObservableObject {
    let dependencies: Dependencies

    init(dependencies: Dependencies) {
        self.dependencies = dependencies
    }

    func transform(input: Input) -> Output {
        _ = input.importSound.asObservable().subscribe(onNext: { url in
            self.dependencies.soundFileStorage.saveSound(url)
        })
        _ = input.soundDeleted.asObservable().subscribe(onNext: { item in
            guard case .sound(let subject0_model) = item else { 
            return
            }
            let model = subject0_model
            self.dependencies.soundFileStorage.deleteSound(model.model.url.lastPathComponent)
        })
        let soundsListUpdated = Observable.merge(Observable.just(()), input.importSound.map { _ in () }.asObservable(), input.soundDeleted.map { _ in () }.asObservable())
        let sounds = soundsListUpdated.map { 
    let defaultSounds = self.getSounds(urls: Bundle.main.urls(forResourcesWithExtension: "caf", subdirectory: nil) ?? [])
    let customSounds: [SoundItem] = {
        let soundsDirectoryUrl = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: "group.bark")?.appendingPathComponent("Library/Sounds").path
        guard let soundsDirectoryUrl else {
            return [SoundItem.addSound]
        }
        return self.getSounds(urls: self.getFilesInDirectory(directory: soundsDirectoryUrl, suffix: "caf")) + [SoundItem.addSound]
    }()
    return (customSounds, defaultSounds)
}
        let dataSource = sounds.map { sounds in [SectionModel(model: "customSounds", items: sounds.0), SectionModel(model: "defaultSounds", items: sounds.1)] }
        let copyAction = sounds.flatMapLatest { sounds in
    let observables = (sounds.0 + sounds.1).compactMap { item in
        if case .sound(let subject1_model) = item {
            let model = subject1_model
            return model
        }
        return nil
    }.map { model in model.copyNameAction.asObservable() }
    return observables.merge()
}.asDriver(onErrorDriveWith: .empty())
        return Output(audios: dataSource, copyNameAction: copyAction, playAction: input.soundSelected.compactMap { item in
    if case .sound(let subject2_model) = item {
        let model = subject2_model
        return model
    }
    return nil
}.map { $0.model.url as! CFURL }, pickerFile: input.soundSelected.compactMap { item -> Void? in
    if case .addSound = item {
        return ()
    }
    return nil
})
    }

    // TODO(OneNative): `getSounds()` was not translated — the type `android.net.Uri` isn't a primitive, collection or type declared in the project

    // TODO(OneNative): `getFilesInDirectory()` was not translated — the type `android.net.Uri` isn't a primitive, collection or type declared in the project
}

extension SoundsViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make(dependencies: Dependencies) -> SoundsViewModel {
        SoundsViewModel(dependencies: dependencies)
    }
}
