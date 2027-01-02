import SwiftUI

/// Parity capture (ticket 18): `-OneNativeScreen <name>` on the launch command line opens that screen directly.
/// Not capturable (they need arguments or an injected object): BarkTheme, CryptoSettingControllerScreen, GlassView, HomeDocumentsCard, HomeExampleCard, HomePermissionCard, HomeSettingsCard, HomeViewControllerScreen, MessageListViewControllerScreen, MessageSettingsViewControllerScreen, NewServerViewControllerScreen, OneNativeStrings, PushQRCodeViewControllerScreen, SectionViewControlleriPadScreen, ServerListViewControllerScreen, SoundsViewControllerScreen.
enum OneNativeCapture {
    static var requested: AnyView? {
        guard let name = UserDefaults.standard.string(forKey: "OneNativeScreen") else { return nil }
        return view(named: name)
    }

    static func view(named name: String) -> AnyView? {
        switch name {
        case "HomeExampleSegmentedControl": return AnyView(HomeExampleSegmentedControlView())
        case "HomeFlatButton": return AnyView(HomeFlatButtonView())
        case "HomeGlassButton": return AnyView(HomeGlassButtonView())
        case "HomeSettingRow": return AnyView(HomeSettingRowView())
        case "HomeSplitButton": return AnyView(HomeSplitButtonView())
        default: return nil
        }
    }
}
