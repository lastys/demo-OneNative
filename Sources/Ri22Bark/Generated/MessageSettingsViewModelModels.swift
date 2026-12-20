import Foundation
import RxCocoa
import RxDataSources
import RxRelay
import RxSwift
import UIKit

struct label: Hashable {
    // declined (no iOS form): `String`
    // let text: String
}

struct archiveSetting {
    // declined (no iOS form): `viewModel`
    // let viewModel: ArchiveSettingCellViewModel
}

struct detail {
    // declined (no iOS form): `String`
    // let title: String?
    // declined (no iOS form): `String`
    // let text: String?
    let textColor: UIColor?
    let url: URL?
}

struct backup {
    // declined (no iOS form): `viewModel`
    // let viewModel: MutableTextCellViewModel
}

// declined (no iOS form): `deviceToken`
// struct deviceToken {
// let viewModel: MutableTextCellViewModel
// }

struct spacer {
    let height: Float
    let color: UIColor?
}

struct donate: Hashable {
    // declined (no iOS form): `String`
    // let title: String
    // declined (no iOS form): `String`
    // let productId: String
}

struct MessageSettingSection: Hashable {
    // declined (no iOS form): `String`
    // var header: String? = nil
    // declined (no iOS form): `String`
    // var footer: String? = nil
}

extension MessageSettingsViewModel {
    struct Input {
        let itemSelected: Driver<MessageSettingItem>
        // declined (no iOS form): `String`
        // let deviceToken: Driver<String?>
        let backupAction: Driver<Void>
        let restoreAction: Driver<Data>
        let viewDidAppear: Observable<Void>
        let archiveSettingRelay: BehaviorRelay<Bool>
    }

    struct Output {
        let settings: Driver<[SectionModel<MessageSettingSection, MessageSettingItem>]>
        let openUrl: Driver<URL>
        // declined (no iOS form): `String`
        // let copyDeviceToken: Driver<String>
        let exportData: Driver<Data>
    }
}

