import UIKit

/// ri-50 capture harness (not part of the converted sample): `-OneNativeScreen <name>` on the launch command line shows that screen.
/// The storyboard's scenes are instantiated by their storyboard identifier, as an app does with a storyboard that names no initial view controller.
@main
final class AppDelegate: UIResponder, UIApplicationDelegate {
    var window: UIWindow?

    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        let window = UIWindow(frame: UIScreen.main.bounds)
        window.rootViewController = Self.screen(named: UserDefaults.standard.string(forKey: "OneNativeScreen") ?? "Flow")
        window.makeKeyAndVisible()
        self.window = window
        return true
    }

    static func screen(named name: String) -> UIViewController {
        let storyboard = UIStoryboard(name: "Library", bundle: nil)
        switch name {
        case "Flow":
            // The flow the show segue belongs to: the list in a navigation controller whose bar is hidden (the converted app draws no bar).
            let navigation = UINavigationController(rootViewController: storyboard.instantiateViewController(withIdentifier: "ListViewController"))
            navigation.setNavigationBarHidden(true, animated: false)
            return navigation
        case "BadgeView":
            return BadgeHostViewController()
        default:
            return storyboard.instantiateViewController(withIdentifier: name)
        }
    }
}

/// The XIB's view at its XIB size (240 x 80), 20 from the left and 120 from the top of the window: the Android capture hosts it the same way.
final class BadgeHostViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        let badge = UINib(nibName: "BadgeView", bundle: nil).instantiate(withOwner: nil).first as! BadgeView
        badge.frame = CGRect(x: 20, y: 120, width: 240, height: 80)
        view.addSubview(badge)
    }
}
