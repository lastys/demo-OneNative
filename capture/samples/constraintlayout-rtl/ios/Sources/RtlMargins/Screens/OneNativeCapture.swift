import SwiftUI

/// Parity capture (ticket 18): `-OneNativeScreen <name>` on the launch command line opens that screen directly.
enum OneNativeCapture {
    static var requested: AnyView? {
        guard let name = UserDefaults.standard.string(forKey: "OneNativeScreen") else { return nil }
        return view(named: name)
    }

    static func view(named name: String) -> AnyView? {
        switch name {
        case "ConstraintExample3": return AnyView(ConstraintExample3ViewControllerRepresentable())
        case "RtlMargins": return AnyView(RtlMarginsViewControllerRepresentable())
        default: return nil
        }
    }
}
