import SwiftUI

/// One iPhone run: a ticket of the OneNative tracker whose iOS side is checked by hand on a device.
/// The launcher lists every feature; a feature shows what to do and what to expect, then opens one of its entries
/// as the app's root, exactly as the original app would show it.
struct Feature: Identifiable {
    /// The ticket's short id, also the folder under Features/ (for example `fcd-10`).
    let id: String
    let title: String
    /// The ticket this run closes, as the tracker names it.
    let ticket: String
    let summary: String
    let steps: [Step]
    let entries: [Entry]

    struct Step: Identifiable {
        let id: String
        let whatToDo: String
        let whatYouShouldSee: String
    }

    /// A way into the feature: a screen that becomes the app's root while it runs.
    struct Entry: Identifiable {
        let id: String
        let title: String
        let root: () -> AnyView
    }
}

extension Feature {
    /// Every feature, newest last. Adding a feature: a folder under Features/, an entry here, a section in TESTS.md.
    static let all: [Feature] = [
        .fcd10FullScreenCover,
        .ri09AutoLayoutRuntime,
        .ri10RealScreens,
        .ri11RealXibs,
        .ri12AndroidLayouts,
        .ri13DrawingGestures,
        .ri14ComposeAnimations,
        .ri15Navigation3State,
        .ri16JetNews,
        .ri17MotionObservable,
        .ri18ListsFragments,
        .ri19HandlerGaps,
        .ri20HandlerSegue,
        .ri21StoryboardCells,
        .ri22Bark,
        .ri23RecyclerViewSimple,
        .ri24SwiftInterface,
        .ri29RoundTrip,
        .ri30BehaviourChecklist,
        .ri31LogicParity,
        .ri32OneCommand,
        .ri33ArrayForms,
        .ri45AutoLayoutStacks,
        .ri50StoryboardSceneLibrary,
        .ri53ComposeAnimations,
        .ri26Countries,
        .ri270PicturesOffMain,
        .ri245Formatting,
        .ri242PlainNumbers,
        .ri241StructChanges,
        .ri253HeldService,
        .ri249DeviceServices,
        .ri247ConnectedServices,
        .ri325UIKitDevices,
        .ri326Delegates,
        .ri327UiKitServices,
        .ri261TableControllers,
        .ri225UIKitLists,
        .ri329SocketDelegates,
        .ri323HandlerValues,
        .ri315CoroutineActions,
    ]
}
