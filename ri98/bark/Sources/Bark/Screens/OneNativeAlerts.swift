import UIKit

/// Presents a UIKit alert or action sheet from the topmost view controller (ticket 21: what the Android `UiAlerts.present` becomes on iOS).
enum OneNativeAlerts {
    static func present(_ alert: UIAlertController) {
        guard let scene = UIApplication.shared.connectedScenes.compactMap({ $0 as? UIWindowScene }).first,
              var top = scene.windows.first(where: { $0.isKeyWindow })?.rootViewController else { return }
        while let presented = top.presentedViewController { top = presented }
        if let popover = alert.popoverPresentationController {
            popover.sourceView = top.view
            popover.sourceRect = CGRect(x: top.view.bounds.midX, y: top.view.bounds.maxY, width: 0, height: 0)
        }
        top.present(alert, animated: true)
    }
}
