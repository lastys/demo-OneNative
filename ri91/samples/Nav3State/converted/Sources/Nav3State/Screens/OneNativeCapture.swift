import SwiftUI

/// Parity capture (ticket 18): `-OneNativeScreen <name>` on the launch command line opens that screen directly.
enum OneNativeCapture {
    static var requested: AnyView? {
        guard let name = UserDefaults.standard.string(forKey: "OneNativeScreen") else { return nil }
        return view(named: name)
    }

    static func view(named name: String) -> AnyView? {
        switch name {
        case "NewsApp": return AnyView(NewsAppView())
        default: return nil
        }
    }
}
