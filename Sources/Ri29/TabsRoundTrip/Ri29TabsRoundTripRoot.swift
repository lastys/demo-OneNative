import SwiftUI

/// ri-29: the one file of this framework written for the run. `Generated/` is what `OneNative roundtrip` wrote for the tabs sample as A' (iOS to Android to iOS), untouched,
/// except that its `@main` app (`Ri29TabsApp.swift`) is not copied: the demo app is the app. This is what that window showed: `RootViewScreenView()` filling the window, top leading.
public struct Ri29TabsRoundTripRoot: View {
    public init() {}
    public var body: some View {
        RootViewScreenView()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}
