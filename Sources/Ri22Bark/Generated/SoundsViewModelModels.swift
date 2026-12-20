import Foundation
import RxCocoa

extension SoundsViewModel {
    struct Input {
        let soundSelected: Driver<SoundItem>
        let importSound: Driver<URL>
        let soundDeleted: Driver<SoundItem>
    }

    struct Output {
        // declined (no iOS form): `String`
        // let audios: Observable<[SectionModel<String, SoundItem>]>
        // declined (no iOS form): `String`
        // let copyNameAction: Driver<String>
        let playAction: Driver<CFURL>
        let pickerFile: Driver<Void>
    }

    struct Dependencies {
        let soundFileStorage: SoundFileStorageProtocol
    }
}

