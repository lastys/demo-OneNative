import Foundation

// from global.HUDError
func HUDError(_ status: String?) {
    ProgressHUD.error(status ?? "")
}

// from global.HUDSuccess
func HUDSuccess(_ status: String?) {
    ProgressHUD.success(status ?? "")
}

final class ProgressHUD: Hashable {
    static func == (lhs: ProgressHUD, rhs: ProgressHUD) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init() {
    }

    // from ProgressHUD.show
    static func show() {
        Hud.show()
    }

    // from ProgressHUD.showWithClearMask
    static func showWithClearMask() {
        Hud.show()
    }

    // from ProgressHUD.dismiss
    static func dismiss() {
        Hud.dismiss()
    }

    // from ProgressHUD.showWithStatus
    static func showWithStatus(_ status: String?) {
        Hud.showWithStatus(status)
    }

    // from ProgressHUD.success
    static func success(_ status: String?) {
        Hud.success(status)
    }

    // from ProgressHUD.error
    static func error(_ status: String?) {
        Hud.error(status)
    }

    // from ProgressHUD.inform
    static func inform(_ status: String?) {
        Hud.info(status)
    }
}

