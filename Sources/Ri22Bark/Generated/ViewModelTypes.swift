import Foundation
import UIKit

struct CryptoSettingFields: Hashable {
    // declined (no iOS form): `String`
    // var algorithm: String
    // declined (no iOS form): `String`
    // var mode: String
    // declined (no iOS form): `String`
    // var padding: String
    // declined (no iOS form): `String`
    // var key: String? = nil
    // declined (no iOS form): `String`
    // var iv: String? = nil
}

enum MessageListCellItem: Hashable {
    case message(model: MessageItemModel)
    case singleGroupMessage(model: MessageItemModel)
    // declined (no iOS form): `String`
    // case messageGroup(name: String, totalCount: Int, messages: [MessageItemModel])
}

enum MessageListType: Hashable, CaseIterable {
    case list
    case group
}

enum MessageSourceType: Hashable {
    case all
    // declined (no iOS form): `String`
    // case group(value: String?)
}

struct SectionItem: Hashable {
    var image: UIImage?
    // declined (no iOS form): `String`
    // var title: String
}

enum SoundItem {
    case sound(model: SoundCellViewModel)
    case addSound
}

