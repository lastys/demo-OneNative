import Foundation
import RxCocoa
import RxRelay
import UIKit

struct CryptoSettingFields: Hashable, Codable {
    var algorithm: String
    var mode: String
    var padding: String
    var key: String?
    var iv: String? = nil
}

struct Dependencies {
    var settingFieldRelay: BehaviorRelay<CryptoSettingFields?>
    var deviceKey: Driver<String>
    var serverAddress: Driver<String>
}

struct InitialTuple: Hashable {
    var algorithmList: [Algorithm]
    var modeList: [String]
    var paddingList: [String]
    var initialFields: CryptoSettingFields?
}

struct Input {
    var algorithmChanged: Driver<String>
    var modeChanged: Driver<String>
    var copyScript: Driver<CryptoSettingFields>
    var done: Driver<CryptoSettingFields>
}

enum MessageListCellItem: Hashable {
    case message(model: MessageItemModel)
    case messageGroup(name: String, totalCount: Int, messages: [MessageItemModel])
}

enum MessageListType: Hashable, CaseIterable {
    case list
    case group
}

enum MessageSourceType: Hashable {
    case all
    case group(value: String?)
}

struct Output {
    var initial: Driver<InitialTuple>
    var modeListChanged: Driver<[String]>
    var paddingListChanged: Driver<[String]>
    var keyLengthChanged: Driver<Int>
    var showSnackbar: Driver<String>
    var done: Driver<Void>
    var copy: Driver<String>
}

struct SectionItem: Hashable {
    var image: UIImage?
    var title: String
}

enum SoundItem: Hashable {
    case sound(model: SoundCellViewModel)
    case addSound
}

