import Foundation
import RxCocoa
import RxRelay

extension CryptoSettingViewModel {
    struct InitialTuple {
        let algorithmList: [Algorithm]
        // declined (no iOS form): `String`
        // let modeList: [String]
        // declined (no iOS form): `String`
        // let paddingList: [String]
        let initialFields: CryptoSettingFields?
    }

    struct Input {
        // declined (no iOS form): `String`
        // let algorithmChanged: Driver<String>
        // declined (no iOS form): `String`
        // let modeChanged: Driver<String>
        let copyScript: Driver<CryptoSettingFields>
        let done: Driver<CryptoSettingFields>
    }

    struct Output {
        let initial: Driver<InitialTuple>
        // declined (no iOS form): `String`
        // let modeListChanged: Driver<[String]>
        // declined (no iOS form): `String`
        // let paddingListChanged: Driver<[String]>
        let keyLengthChanged: Driver<Int>
        // declined (no iOS form): `String`
        // let showSnackbar: Driver<String>
        let done: Driver<Void>
        // declined (no iOS form): `String`
        // let copy: Driver<String>
    }

    struct Dependencies {
        let settingFieldRelay: BehaviorRelay<CryptoSettingFields?>
        // declined (no iOS form): `String`
        // let deviceKey: Driver<String>
        // declined (no iOS form): `String`
        // let serverAddress: Driver<String>
    }
}

