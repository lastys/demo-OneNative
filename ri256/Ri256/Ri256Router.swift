import UIKit

/// Code outside a screen, as odysee-ios's `Helper` and `Result.showErrorIfPresent`: it shows messages through the main controller and navigates through the delegate's navigation controller.
class Ri256Router {
    static func saved() {
        AppDelegate.shared.mainController?.showMessage(message: "ri-256: saved, from a helper")
    }

    static func refused() {
        AppDelegate.shared.mainController?.showError(message: "ri-256: refused, from a helper")
    }

    static func failed(_ error: Error) {
        AppDelegate.shared.mainController?.showError(error: error)
    }

    static func openHelp() {
        let vc = AppDelegate.shared.mainViewController?.storyboard?.instantiateViewController(identifier: "help_vc") as! Ri256HelpViewController
        AppDelegate.shared.mainNavigationController?.pushViewController(vc, animated: true)
    }

    static func openTopic(_ topic: String) {
        let vc = AppDelegate.shared.mainViewController?.storyboard?.instantiateViewController(identifier: "help_vc") as! Ri256HelpViewController
        vc.topic = topic
        AppDelegate.shared.mainNavigationController?.pushViewController(vc, animated: true)
    }

    static func close() {
        AppDelegate.shared.mainNavigationController?.popViewController(animated: true)
    }
}
