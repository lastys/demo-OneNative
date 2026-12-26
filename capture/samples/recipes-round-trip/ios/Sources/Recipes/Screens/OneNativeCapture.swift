import SwiftUI

/// Parity capture (ticket 18): `-OneNativeScreen <name>` on the launch command line opens that screen directly.
/// Not capturable (they need arguments or an injected object): OriginalTheme, RecipeViewScreen.
enum OneNativeCapture {
    static var requested: AnyView? {
        guard let name = UserDefaults.standard.string(forKey: "OneNativeScreen") else { return nil }
        return view(named: name)
    }

    static func view(named name: String) -> AnyView? {
        switch name {
        case "BoxesViewScreen": return AnyView(BoxesViewScreenView())
        case "RecipesViewScreen": return AnyView(RecipesViewScreenView())
        case "ShopViewScreen": return AnyView(ShopViewScreenView())
        default: return nil
        }
    }
}
