import SwiftUI

/// ri-315: the files of this framework written for the run are this one and `AppDependencies.swift`. `Generated/` is OneNative's SwiftUI for
/// `shots/ri-315/source/Ri315.kt`, untouched (its `@main` app is not copied: the demo app is the app). That source is `android/.../ri315/Ri315.kt` with the
/// view model from Hilt (`hiltViewModel()`), as an app would have it; the Android demo app has no Hilt, so its copy builds the view model with a fake repository
/// (`viewModel { Ri315Model(Ri315FakeRepo()) }`). A framework of its own, so that `AppDependencies` stays apart from the other features'.
/// The root is what the generated `@main` showed.
public struct Ri315CoroutineActionsRoot: View {
    public init() {}

    public var body: some View {
        Ri315ScreenView()
            .background(Color.white)
    }
}
