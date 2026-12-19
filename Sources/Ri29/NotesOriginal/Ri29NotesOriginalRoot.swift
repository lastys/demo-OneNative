import SwiftUI

/// ri-29: the one file of this framework written for the run. `Original/` is OneNative's notes sample (OneNative.Tests/Fixtures/Projects/Notes), untouched,
/// except that its `@main` app (`NotesApp.swift`, `WindowGroup { ContentView() }`) is not copied: the demo app is the app. This is what that window showed.
public struct Ri29NotesOriginalRoot: View {
    public init() {}
    public var body: some View { ContentView() }
}
