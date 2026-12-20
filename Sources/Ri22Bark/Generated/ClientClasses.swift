import Foundation
import UIKit
import UserNotifications

final class Client: Hashable {
    static func == (lhs: Client, rhs: Client) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    // declined (no iOS form): `String`
    // var deviceToken: BehaviorRelay<String?> = BehaviorRelay<String?>(value: nil)
    static let shared: Client = Client()

    init() {
    }

    // from Client.window
    var window: Any? {
        fatalError("Port from Swift: window")
    }

    // from Client.currentSnackbarController
    var currentSnackbarController: BarkSnackbarController? {
        BarkSnackbarController.shared
    }

    // from Client.currentTabBarController
    var currentTabBarController: StateRestoringTabBarContr? {
        StateRestoringTabBarContr.shared
    }

    // from Client.currentTabPage
    var currentTabPage: TabPage {
        get {
            guard let tabBarController = self.currentTabBarController else { return TabPage.unknown }
            return TabPage.allCases.first(where: { $0.rawValue == tabBarController.selectedIndex }) ?? TabPage.unknown
        }
        set(value) {
            guard let tabBarController = self.currentTabBarController else { return }
            tabBarController.currentSelectedIndex = value.rawValue
        }
    }

    // from Client.registerForRemoteNotifications
    func registerForRemoteNotifications() {
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [UNAuthorizationOptions.alert, UNAuthorizationOptions.sound, UNAuthorizationOptions.badge, UNAuthorizationOptions.criticalAlert]) { granted, _ in
            if (granted) {
                return dispatch_sync_safely_main_queue() { UIApplication.shared.registerForRemoteNotifications() }
            } else {
                return print("没有打开推送")
            }
        }
    }

    // from Client.openUrl
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if` used as a value with no `else`. Original Kotlin:
    // if (listOf("http", "https").contains(url.scheme?.lowercased() ?: "")) {
    //             UIApplication.shared.open(url, options = mapOf(UIApplication.OpenExternalURLOptionsKey.universalLinksOnly to true)) { success ->
    //                 if (!success) {
    //                     UIApplication.shared.open(url, options = emptyMap(), completionHandler = null)
    //                 }
    //             }
    //         } else {
    //             UIApplication.shared.open(url, options = emptyMap(), completionHandler = null)
    //         }
    func openUrl(_ url: URL) {
        fatalError("TODO: port from Kotlin")
    }
}

