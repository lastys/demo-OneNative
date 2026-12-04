import Foundation
import UIKit

struct label: Hashable {
    let text: String
}

struct archiveSetting {
    let viewModel: ArchiveSettingCellViewModel
}

struct detail {
    let title: String?
    let text: String?
    let textColor: UIColor?
    let url: URL?
}

struct backup {
    let viewModel: MutableTextCellViewModel
}

struct deviceToken {
    let viewModel: MutableTextCellViewModel
}

struct spacer {
    let height: Float
    let color: UIColor?
}

struct donate: Hashable {
    let title: String
    let productId: String
}

struct MessageSettingSection: Hashable {
    var header: String? = nil
    var footer: String? = nil
}

