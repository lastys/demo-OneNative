import SwiftUI

/// ri-29: the one file of this framework written for the run. `Original/` is OneNative's models sample (OneNative.Tests/Fixtures/Projects/Models), untouched,
/// except that its `@main` app (`ModelsApp.swift`, `WindowGroup { ContentView() }`) is not copied: the demo app is the app. This is what that window showed.
public struct Ri29ModelsOriginalRoot: View {
    public init() {}
    public var body: some View { ContentView() }
}
