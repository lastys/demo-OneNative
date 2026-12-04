import Foundation
import UIKit

enum PermissionCardType {
    case notification
    case criticalAlert
    case granted

    // from PermissionCardType.title
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`when` shape this translator does not recognize: `return when (thi ) {                 Permi ionCardType.notification -> "notificationPermi ionOff".localized   ` (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported). Original Kotlin:
    // return when (this) {
    //                 PermissionCardType.notification -> "notificationPermissionOff".localized
    //                 PermissionCardType.criticalAlert -> "criticalAlertPermissionOff".localized
    //                 PermissionCardType.granted -> "notificationPermissionOn".localized
    //             }
    var title: String {
        fatalError("TODO: port from Kotlin")
    }

    // from PermissionCardType.detail
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`when` shape this translator does not recognize: `return when (thi ) {                 Permi ionCardType.notification -> "notificationPermi ionOffDetail".locali` (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported). Original Kotlin:
    // return when (this) {
    //                 PermissionCardType.notification -> "notificationPermissionOffDetail".localized
    //                 PermissionCardType.criticalAlert -> "criticalAlertPermissionOffDetail".localized
    //                 PermissionCardType.granted -> "notificationPermissionOnDetail".localized
    //             }
    var detail: String {
        fatalError("TODO: port from Kotlin")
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
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`when` shape this translator does not recognize: `return when (thi ) {                 Permi ionCardType.granted -> fal e                 el e -> true          ` (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported). Original Kotlin:
    // return when (this) {
    //                 PermissionCardType.granted -> false
    //                 else -> true
    //             }
    var showsButton: Bool {
        fatalError("TODO: port from Kotlin")
    }
}

