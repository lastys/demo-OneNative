import SwiftUI

/// ri-55 build check (branch ri-55-build only, not for main): `Generated/` is today's OneNative conversion of Bark 6b1ef7d (iOS -> Android -> iOS), untouched.
/// This host only shows the three tabs' screens, so that the Xcode build type-checks the whole framework.
public struct Ri22BarkRoot: View {
    public init() {}

    public var body: some View {
        TabView {
            NavigationStack { HomeViewControllerScreenView(onBack: {}) }
                .tabItem { Label("Service", systemImage: "house") }
            NavigationStack { MessageListViewControllerScreenView(onBack: {}) }
                .tabItem { Label("History Message", systemImage: "clock.arrow.circlepath") }
            NavigationStack { MessageSettingsViewControllerScreenView(onBack: {}) }
                .tabItem { Label("Settings", systemImage: "person.crop.circle.badge.checkmark") }
        }
    }
}
