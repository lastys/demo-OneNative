import SwiftUI

/// ri-53: the one file of this framework written for the run. `Generated/` is OneNative's SwiftUI for `android/app/src/main/java/com/onenative/ri53/Animations.kt`,
/// untouched (its `@main` app is not copied: the demo app is the app). A framework of its own, so that the animation runtime's names (Animatable, Easing, tween,
/// updateTransition) stay apart from the other features'. The root is what the generated `@main` showed.
public struct Ri53AnimationsRoot: View {
    public init() {}

    public var body: some View {
        AnimationsScreenView()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .background(Color.white)
    }
}
