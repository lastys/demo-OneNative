import Foundation

// from global.HUDError
// declined (no iOS form): `String`
// func HUDError(_ status: String?) {
// ProgressHUD.error(status ?? "")
// }

// from global.HUDSuccess
// declined (no iOS form): `String`
// func HUDSuccess(_ status: String?) {
// ProgressHUD.success(status ?? "")
// }

final class ProgressHUD: Hashable {
    static func == (lhs: ProgressHUD, rhs: ProgressHUD) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init() {
    }

    // from ProgressHUD.show
    static func show() {
        // declined (no iOS form): `Hud.show` has no iOS counterpart. The Swift that was here:
        // Hud.show()
        // 
        fatalError("declined (no iOS form): Hud.show")
    }

    // from ProgressHUD.showWithClearMask
    static func showWithClearMask() {
        // declined (no iOS form): `Hud.show` has no iOS counterpart. The Swift that was here:
        // Hud.show()
        // 
        fatalError("declined (no iOS form): Hud.show")
    }

    // from ProgressHUD.dismiss
    static func dismiss() {
        // declined (no iOS form): `Hud.dismiss` has no iOS counterpart. The Swift that was here:
        // Hud.dismiss()
        // 
        fatalError("declined (no iOS form): Hud.dismiss")
    }

    // from ProgressHUD.showWithStatus
    // declined (no iOS form): `String`
    // static func showWithStatus(_ status: String?) {
    // // declined (no iOS form): `Hud.showWithStatus` has no iOS counterpart. The Swift that was here:
    // // Hud.showWithStatus(status)
    // //
    // fatalError("declined (no iOS form): Hud.showWithStatus")
    // }

    // from ProgressHUD.success
    // declined (no iOS form): `String`
    // static func success(_ status: String?) {
    // // declined (no iOS form): `Hud.success` has no iOS counterpart. The Swift that was here:
    // // Hud.success(status)
    // //
    // fatalError("declined (no iOS form): Hud.success")
    // }

    // from ProgressHUD.error
    // declined (no iOS form): `String`
    // static func error(_ status: String?) {
    // // declined (no iOS form): `Hud.error` has no iOS counterpart. The Swift that was here:
    // // Hud.error(status)
    // //
    // fatalError("declined (no iOS form): Hud.error")
    // }

    // from ProgressHUD.inform
    // declined (no iOS form): `String`
    // static func inform(_ status: String?) {
    // // declined (no iOS form): `Hud.info` has no iOS counterpart. The Swift that was here:
    // // Hud.info(status)
    // //
    // fatalError("declined (no iOS form): Hud.info")
    // }
}

