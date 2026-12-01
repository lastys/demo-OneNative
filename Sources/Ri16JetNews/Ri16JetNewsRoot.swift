import SwiftUI

/// ri-16: the one file of this framework written for the run. `Generated/` is OneNative's Swift for JetNews, untouched, except that the generated `@main` app
/// (`JetnewsApp.swift`) is not copied: the demo app is the app. Its names stay in this framework, apart from the other features' (ri-15 has its own `NavigationState`,
/// `Navigator` and Navigation 3 runtime). The root is what the generated `@main` showed: the app's root view as the Activity launched it, with the toast overlay.
public struct Ri16JetNewsRoot: View {
    public init() {}

    public var body: some View {
        JetnewsAppView.launched()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .oneNativeToasts()
    }
}
