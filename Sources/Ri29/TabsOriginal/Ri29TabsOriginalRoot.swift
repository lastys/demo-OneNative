import SwiftUI

/// ri-29: the one file of this framework written for the run. `Original/TabsApp.swift` is OneNative's tabs sample (OneNative.Tests/Fixtures/Projects/Tabs), untouched,
/// except that its `@main` app (`struct TabsApp`, `WindowGroup { RootView() }`) is cut from it: the demo app is the app. This is what that window showed.
public struct Ri29TabsOriginalRoot: View {
    public init() {}
    public var body: some View { RootView() }
}
