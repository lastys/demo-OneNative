import Foundation
import RxRelay
import UserNotifications

final class Client: Hashable {
    static func == (lhs: Client, rhs: Client) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var deviceToken: BehaviorRelay<String?> = BehaviorRelay<String?>(value: nil)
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
        Task { _ = try? await center.requestAuthorization(options: [UNAuthorizationOptions.alert, UNAuthorizationOptions.sound, UNAuthorizationOptions.badge, UNAuthorizationOptions.criticalAlert]) }
    }

    // from Client.openUrl
    // ONENATIVE-REVIEW (confidence: low): not translated — a Kotlin collection-builder call (e.g. `listOf(...)`, `mapOf(...)`) with no Swift equivalent this pass translates. Original Kotlin:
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

