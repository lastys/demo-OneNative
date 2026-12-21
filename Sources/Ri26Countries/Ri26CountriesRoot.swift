import SwiftUI

/// ri-26: the one file of this framework written for the run (OneNative's remaining-issues ticket 26, "A real SwiftUI app converts clean").
/// `Original/` is nalexn/clean-architecture-swiftui (MIT, `Original/LICENSE`), the app OneNative converts to Android in that ticket, unchanged except that the `@main`
/// attribute of `Core/App.swift` is left out (the demo app is the app) and one line of `DependencyInjection/AppEnvironment.swift` lists `Ri26FixtureProtocol`: restcountries.com, the
/// original's backend, no longer answers (see `Ri26Fixtures.swift`), so its two calls are answered from bundled data. It runs here as it does on its own: the same `AppEnvironment.bootstrap()` (SwiftData, the
/// web repositories, the dependency-injection container) and the same root view (`AppEnvironment.rootView`). What the demo app has no counterpart
/// for is the app delegate: its scene and push callbacks (`SceneDelegate`, `didRegisterForRemoteNotifications`, a tapped notification) are not wired here, so "Allow Push"
/// asks for the permission and a device token is not delivered. The strings and images the original reads from the main bundle (Localizable.xcstrings, Assets.xcassets)
/// are in this framework; the original's text is English, which is the key of each string, so the screens read the same.
/// The environment is made once (SwiftData opens its store, the repositories open their session): the launcher builds this view again each time it is shown.
@MainActor private final class Ri26Environment {
    static let shared = Ri26Environment()
    let value = AppEnvironment.bootstrap()
}

public struct Ri26CountriesRoot: View {
    public init() {}

    public var body: some View {
        Ri26Environment.shared.value.rootView
    }
}
