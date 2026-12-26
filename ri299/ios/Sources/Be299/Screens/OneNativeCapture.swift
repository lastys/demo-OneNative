import SwiftUI

/// Parity capture (ticket 18): `-OneNativeScreen <name>` on the launch command line opens that screen directly.
/// Not capturable (they need arguments or an injected object): ButtonRowScreen, DetailViewScreen, E299Theme, FadeRowScreen, LinkRowScreen, MovieRowScreen, SwitchRowScreen, TitleRowScreen.
enum OneNativeCapture {
    static var requested: AnyView? {
        guard let name = UserDefaults.standard.string(forKey: "OneNativeScreen") else { return nil }
        return view(named: name)
    }

    static func view(named name: String) -> AnyView? {
        switch name {
        case "FormViewScreen": return AnyView(FormViewScreenView())
        case "HomeViewScreen": return AnyView(HomeViewScreenView())
        case "PlainViewScreen": return AnyView(PlainViewScreenView())
        case "SecondViewScreen": return AnyView(SecondViewScreenView())
        case "TheAppRootViewScreen": return AnyView(TheAppRootViewScreenView())
        default: return nil
        }
    }
}
