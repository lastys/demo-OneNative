import Foundation
import RxCocoa
import RxDataSources
import RxSwift

struct sound {
    let model: SoundCellViewModel
}

extension SoundsViewModel {
    struct Input {
        let soundSelected: Driver<SoundItem>
        let importSound: Driver<URL>
        let soundDeleted: Driver<SoundItem>
    }

    struct Output {
        let audios: Observable<[SectionModel<String, SoundItem>]>
        let copyNameAction: Driver<String>
        let playAction: Driver<CFURL>
        let pickerFile: Driver<Void>
    }

    struct Dependencies {
        let soundFileStorage: SoundFileStorageProtocol
    }
}

