import SwiftUI

/// ri-23: the one file of this framework written for the run. `Generated/` is OneNative's Swift for Google's RecyclerViewSimple sample, untouched, except that the generated `@main` app
/// (`RecyclerViewSimpleApp.swift`) is not copied: the demo app is the app. The framework keeps the generated names (`ActivityMainView`, which ri-13 also has) apart from the app's.
/// The root is what the generated `@main` showed: the sample's one screen.
public struct Ri23RecyclerViewSimpleRoot: View {
    public init() {}

    public var body: some View {
        ActivityMainView()
    }
}
