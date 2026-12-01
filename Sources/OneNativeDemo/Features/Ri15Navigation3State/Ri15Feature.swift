import SwiftUI

/// ri-15: the iPhone run of OneNative's remaining-issues ticket 28 (Navigation 3 state kept by a Compose app). `Generated/` is OneNative's Swift, untouched, for a Compose app written
/// for the run in the shape of JetNews's navigation (`shots/ri-15/`: JetNews's `NavigationState` and `Navigator`, adapted, Apache License 2.0; three keys, entry functions on
/// `EntryProviderScope`, a `NavDisplay`, the Activity that shows `NewsApp`). It includes `OneNativeNavigation3.swift`, the Swift of Navigation 3's model that OneNative writes for such an app.
/// Only the host below is written for the run.
struct Ri15HostView: View {
    var body: some View {
        NewsAppView()
    }
}

extension Feature {
    static let ri15Navigation3State = Feature(
        id: "ri-15",
        title: "Navigation 3 state, converted",
        ticket: "remaining-issues 28",
        summary: "A Compose app that keeps its own Navigation 3 state (JetNews's multiple back stacks: one per top-level destination, a Navigator that switches between them and pushes and pops), converted by OneNative to SwiftUI. Home and Interests are the top-level destinations, a post is pushed on Home. Pushing, the Back buttons, the navigation bar's back and the edge swipe should all move through the same history as on Android.",
        steps: [
            Step(id: "B1 · The start",
                 whatToDo: "Start the converted app.",
                 whatYouShouldSee: "A screen with the text \"Home\" and two buttons, \"Open post 1\" and \"Interests\". No back button in the navigation bar (Home is the root)."),
            Step(id: "B2 · Push a post",
                 whatToDo: "Tap \"Open post 1\".",
                 whatYouShouldSee: "A screen slides in from the right with \"Post post-1\" and a \"Back\" button; the navigation bar shows a back arrow."),
            Step(id: "B3 · The app's own Back",
                 whatToDo: "On the post, tap the \"Back\" button (in the screen, not the navigation bar).",
                 whatYouShouldSee: "The post slides away and Home is back (the navigator's goUp)."),
            Step(id: "B4 · The system's back",
                 whatToDo: "Open post 1 again, then tap the navigation bar's back arrow. Open it again and swipe back from the left edge.",
                 whatYouShouldSee: "Each time the post goes and Home is back, once: one pop is one step back (onBack, called once)."),
            Step(id: "B5 · No duplicate posts",
                 whatToDo: "Open post 1, go back, open post 1 again, then go back once.",
                 whatYouShouldSee: "Home after a single back: the post is opened with popUpTo Home, so the history never holds two posts."),
            Step(id: "B6 · The other destination",
                 whatToDo: "On Home, tap \"Interests\". Then tap \"Home\" on the Interests screen.",
                 whatYouShouldSee: "Interests slides in over Home (Home is the primary destination, so it stays below it); \"Home\" goes back to Home."),
            Step(id: "B7 · Back from Interests",
                 whatToDo: "Tap \"Interests\" again, then use the navigation bar's back arrow (or the edge swipe).",
                 whatYouShouldSee: "Home again, in one step: going back from the base of Interests returns to Home's history, as JetNews's goUp does."),
        ],
        entries: [
            Entry(id: "app", title: "Start the converted app") { AnyView(Ri15HostView()) },
        ]
    )
}
