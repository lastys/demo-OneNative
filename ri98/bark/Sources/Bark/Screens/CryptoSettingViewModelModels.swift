import Foundation
import RxCocoa
import RxRelay

extension CryptoSettingViewModel {
    struct InitialTuple: Hashable {
        let algorithmList: [Algorithm]
        let modeList: [String]
        let paddingList: [String]
        let initialFields: CryptoSettingFields?
    }

    struct Input {
        let algorithmChanged: Driver<String>
        let modeChanged: Driver<String>
        let copyScript: Driver<CryptoSettingFields>
        let done: Driver<CryptoSettingFields>
    }

    struct Output {
        let initial: Driver<InitialTuple>
        let modeListChanged: Driver<[String]>
        let paddingListChanged: Driver<[String]>
        let keyLengthChanged: Driver<Int>
        let showSnackbar: Driver<String>
        let done: Driver<Void>
        let copy: Driver<String>
    }

    struct Dependencies {
        let settingFieldRelay: BehaviorRelay<CryptoSettingFields?>
        let deviceKey: Driver<String>
        let serverAddress: Driver<String>
    }
}

