import UIKit
import UserNotifications

class AppDelegate: NSObject, UIApplicationDelegate, UNUserNotificationCenterDelegate {
    func userNotificationCenter(_ center: UNUserNotificationCenter, didReceive response: UNNotificationResponse, withCompletionHandler completionHandler: @escaping () -> Void) {
        let userInfo = response.notification.request.content.userInfo
        if let orderId = userInfo["orderId"] as? String {
            Router.shared.path.append(.orderDetail(id: orderId))
        }
        guard let ticket = userInfo["ticket"] as? Int else { completionHandler(); return }
        Router.shared.path.append(.ticket(number: ticket))
        if userInfo["type"] as? String == "promo" {
            Router.shared.open(.promo)
        }
        completionHandler()
    }
}

