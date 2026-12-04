import Foundation
import RxRelay
import UIKit

class BarkSnackbarController: Hashable {
    static func == (lhs: BarkSnackbarController, rhs: BarkSnackbarController) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    static let shared: BarkSnackbarController = BarkSnackbarController()

    init() {
    }

    // from BarkSnackbarController.presentedViewController
    var presentedViewController: UIAlertController? {
        nil
    }

    // from BarkSnackbarController.present
    func present(_ controller: UIAlertController, _ animated: Bool = true, _ completion: (() -> Void)? = nil) {
        OneNativeAlerts.present(controller)
        completion?()
    }
}

class StateRestoringTabBarContr: Hashable {
    static func == (lhs: StateRestoringTabBarContr, rhs: StateRestoringTabBarContr) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    let tabBarItemDidClick: PublishRelay<TabPage> = PublishRelay()
    static let shared: StateRestoringTabBarContr = StateRestoringTabBarContr()

    init() {
    }

    // from StateRestoringTabBarContr.currentSelectedIndex
    var currentSelectedIndex: Int {
        get {
            // declined (no iOS form): `TabBarState`
            // TabBarState.selectedIndex
            fatalError("declined (no iOS form): the getter's Swift is in the comment above")
        }
        set(value) {
            // declined (no iOS form): `TabBarState`
            // if ((0..<TabBarState.count).contains(value) && value != TabBarState.selectedIndex) {
            // TabBarState.select(value)
            // }
        }
    }

    // from StateRestoringTabBarContr.selectedIndex
    var selectedIndex: Int {
        // declined (no iOS form): `TabBarState`
        // TabBarState.selectedIndex
        fatalError("declined (no iOS form): the getter's Swift is in the comment above")
    }
}

