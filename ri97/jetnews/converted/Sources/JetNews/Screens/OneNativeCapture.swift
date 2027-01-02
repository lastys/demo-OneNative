import SwiftUI

/// Parity capture (ticket 18): `-OneNativeScreen <name>` on the launch command line opens that screen directly.
/// Not capturable (they need arguments or an injected object): AppDrawer, AppNavRail, AuthorAndReadTime, FavoriteButton, HomeScreen, InterestsScreen, JetnewsApp, JetnewsNavDisplay, JetnewsSnackbarHost, JetnewsTheme, NewIntentEffect, OneNativeStrings, PostCardPopular, PostCardTop, PostContent, PostScreen.
enum OneNativeCapture {
    static var requested: AnyView? {
        guard let name = UserDefaults.standard.string(forKey: "OneNativeScreen") else { return nil }
        return view(named: name)
    }

    static func view(named name: String) -> AnyView? {
        switch name {
        case "SelectTopicButton": return AnyView(SelectTopicButtonView())
        default: return nil
        }
    }
}
