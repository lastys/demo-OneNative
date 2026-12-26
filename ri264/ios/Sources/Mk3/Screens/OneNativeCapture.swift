import SwiftUI

/// Parity capture (ticket 18): `-OneNativeScreen <name>` on the launch command line opens that screen directly.
/// Not capturable (they need arguments or an injected object): CastViewScreen, K3Theme, MovieDetailScreen, MovieRowScreen, MoviesListScreen, SheetViewScreen.
enum OneNativeCapture {
    static var requested: AnyView? {
        guard let name = UserDefaults.standard.string(forKey: "OneNativeScreen") else { return nil }
        return view(named: name)
    }

    static func view(named name: String) -> AnyView? {
        switch name {
        case "AloneTabScreen": return AnyView(AloneTabScreenView())
        case "HomeViewScreen": return AnyView(HomeViewScreenView())
        case "ListTabScreen": return AnyView(ListTabScreenView())
        case "PagesTabScreen": return AnyView(PagesTabScreenView())
        default: return nil
        }
    }
}
