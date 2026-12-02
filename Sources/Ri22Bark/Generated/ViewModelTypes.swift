import Foundation
import RxCocoa
import RxRelay

protocol AVURLAsset {
}

struct CryptoSettingFields: Hashable {
    var algorithm: String
    var mode: String
    var padding: String
    var key: String?
    var iv: String? = nil
}

struct Dependencies: Hashable {
    var settingFieldRelay: BehaviorRelay<CryptoSettingFields?>
    var deviceKey: Driver<String>
    var serverAddress: Driver<String>
}

enum MessageListCellItem {
    case message(model: Any)
    case messageGroup(name: String, totalCount: Int, messages: Any)
}

enum MessageSourceType: Hashable {
    case all
    case group(value: String?)
}


