import SwiftUI

/// Parity capture (ticket 18): `-OneNativeScreen <name>` on the launch command line opens that screen directly.
/// Not capturable (they need arguments or an injected object): DetailViewScreen, E308Theme, LinkRowScreen, MovieRowScreen, SwitchRowScreen.
enum OneNativeCapture {
    static var requested: AnyView? {
        guard let name = UserDefaults.standard.string(forKey: "OneNativeScreen") else { return nil }
        return view(named: name)
    }

    static func view(named name: String) -> AnyView? {
        switch name {
        case "CardViewScreen": return AnyView(CardViewScreenView())
        case "ControlsViewScreen": return AnyView(ControlsViewScreenView())
        case "LinksViewScreen": return AnyView(LinksViewScreenView())
        case "PlainViewScreen": return AnyView(PlainViewScreenView())
        case "TheAppRootViewScreen": return AnyView(TheAppRootViewScreenView())
        default: return nil
        }
    }
}
