import SwiftUI

/// ri-29: the one file of this framework written for the run. `Generated/` is what `OneNative roundtrip` wrote for the models sample as A' (iOS to Android to iOS), untouched,
/// except that its `@main` app (`Ri29ModelsApp.swift`) is not copied: the demo app is the app. This is what that window showed: `ContentViewScreenView()` filling the window, top leading.
public struct Ri29ModelsRoundTripRoot: View {
    public init() {}
    public var body: some View {
        ContentViewScreenView()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
    }
}
