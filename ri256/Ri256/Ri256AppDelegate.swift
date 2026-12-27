import UIKit

/// ri-256: the app's delegate keeps its main controllers, as odysee-ios's does, and other code reaches them through `AppDelegate.shared`.
@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    static var shared: AppDelegate { UIApplication.shared.delegate as! AppDelegate }

    var window: UIWindow?
    weak var mainViewController: UIViewController?
    weak var mainNavigationController: UINavigationController?

    var mainController: Ri256MainViewController? {
        return mainViewController as? Ri256MainViewController
    }

    // What the screens' buttons call: each hands over to code outside a screen (Ri256Router), as odysee-ios's screens call its helpers.
    func showSaved() { Ri256Router.saved() }
    func showRefused() { Ri256Router.refused() }
    func showFailure() { Ri256Router.failed(Ri256Failure.offline) }
    func openHelp() { Ri256Router.openHelp() }
    func openTopic() { Ri256Router.openTopic("Payments") }
    func closeHelp() { Ri256Router.close() }

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        return true
    }
}
