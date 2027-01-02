import Foundation
import Combine
import AVFoundation
import RxDataSources
import RxSwift

/// Translated by OneNative from the Kotlin ViewModel `SoundsViewModel` (app/src/main/java/com/onenative/bark/screens/SoundsViewModel.kt).
final class SoundsViewModel: ObservableObject {
    let dependencies: Dependencies

    init(dependencies: Dependencies = SoundsViewModel.Dependencies(soundFileStorage: SoundFileStorage())) {
        self.dependencies = dependencies
    }

    func getSounds(_ urls: [URL]) -> [SoundItem] {
        let urls = urls.sorted { u1, u2 in (u1.lastPathComponent.localizedStandardCompare(u2.lastPathComponent) == ComparisonResult.orderedAscending ? -1 : (u2.lastPathComponent.localizedStandardCompare(u1.lastPathComponent) == ComparisonResult.orderedAscending ? 1 : 0)) < 0 }
        return urls.map { AVURLAsset(url: $0) }.map { SoundCellViewModel(model: $0) }.map { SoundItem.sound(model: $0) }
    }

    func getFilesInDirectory(_ directory: String, _ suffix: String) -> [URL] {
        let fileManager = FileManager.default
        do {
            let files = try fileManager.contentsOfDirectory(atPath: directory)
            return files.compactMap { file -> URL? in
                if file.hasSuffix(suffix), !file.hasPrefix(kBarkSoundPrefix), !file.hasPrefix(kBarkRemoteSoundPrefix) {
                    return URL(fileURLWithPath: directory).appendingPathComponent(file)
                }
                return nil
            }
        } catch let error {
            return []
        }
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
    let defaultSounds = self.getSounds(Bundle.main.urls(forResourcesWithExtension: "caf", subdirectory: nil) ?? [])
    let customSounds: [SoundItem] = {
        let soundsDirectoryUrl = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: "group.bark")?.appendingPathComponent("Library/Sounds").path
        guard let soundsDirectoryUrl else {
            return [SoundItem.addSound]
        }
        return self.getSounds(self.getFilesInDirectory(soundsDirectoryUrl, "caf")) + [SoundItem.addSound]
    }()
    return (customSounds, defaultSounds)
}
        let dataSource = sounds.map { sounds in [SectionModel(model: "customSounds", items: sounds.0), SectionModel(model: "defaultSounds", items: sounds.1)] }
        let copyAction = sounds.flatMapLatest { sounds in
    let observables = (sounds.0 + sounds.1).compactMap { item -> SoundCellViewModel? in
        if case .sound(let subject1_model) = item {
            let model = subject1_model
            return model
        }
        return nil
    }.map { model in model.copyNameAction.asObservable() }
    return Observable.merge(observables)
}.asDriver(onErrorDriveWith: .empty())
        return Output(audios: dataSource, copyNameAction: copyAction, playAction: input.soundSelected.compactMap { item -> SoundCellViewModel? in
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
}

extension SoundsViewModel {
    /// Builds the ViewModel the way Hilt/Koin did on Android: dependencies are looked up in `AppDependencies`.
    static func make(dependencies: Dependencies = SoundsViewModel.Dependencies(soundFileStorage: SoundFileStorage())) -> SoundsViewModel {
        SoundsViewModel(dependencies: dependencies)
    }
}
