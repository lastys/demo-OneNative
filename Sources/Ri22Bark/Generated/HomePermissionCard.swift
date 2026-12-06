import Foundation
import UIKit

enum PermissionCardType {
    case notification
    case criticalAlert
    case granted

    // from PermissionCardType.title
    var title: String {
        switch self {
        case PermissionCardType.notification:
            return "notificationPermissionOff".localized
        case PermissionCardType.criticalAlert:
            return "criticalAlertPermissionOff".localized
        case PermissionCardType.granted:
            return "notificationPermissionOn".localized
        }
    }

    // from PermissionCardType.detail
    var detail: String {
        switch self {
        case PermissionCardType.notification:
            return "notificationPermissionOffDetail".localized
        case PermissionCardType.criticalAlert:
            return "criticalAlertPermissionOffDetail".localized
        case PermissionCardType.granted:
            return "notificationPermissionOnDetail".localized
        }
    }

    // from PermissionCardType.tintColor
    var tintColor: UIColor {
        switch self {
        case PermissionCardType.granted:
            return UIColor.systemGreen
        default:
            return UIColor.systemOrange
        }
    }

    // from PermissionCardType.legacyIconBackgroundColor
    var legacyIconBackgroundColor: UIColor {
        switch self {
        case PermissionCardType.granted:
            return UIColor.systemGreen.withAlphaComponent(0.12)
        default:
            return BKColor.home.legacyAccentOrange
        }
    }

    // from PermissionCardType.showsButton
    var showsButton: Bool {
        switch self {
        case PermissionCardType.granted:
            return false
        default:
            return true
        }
    }
}

