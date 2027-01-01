import SwiftUI

// Compose's `Transition<State>` in Swift (OneNative, remaining-issues 53).

/// What a child composable is handed of a transition: the state it is moving to. The child's animated values are functions of it.
struct OneNativeTransition<State: Equatable> {
    var targetState: State
}

func updateTransition<State: Equatable>(targetState: State, label: String? = nil) -> OneNativeTransition<State> {
    OneNativeTransition(targetState: targetState)
}
