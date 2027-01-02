import Foundation
import UIKit

struct CryptoSettingFields: Hashable, Codable {
    var algorithm: String
    var mode: String
    var padding: String
    var key: String? = nil
    var iv: String? = nil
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

struct SectionItem: Hashable {
    var image: UIImage?
    var title: String
}

struct SectionModel<S, I> {
    var model: S
    var items: [I]
}

enum SoundItem {
    case sound(model: SoundCellViewModel)
    case addSound
}

