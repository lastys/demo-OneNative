import SwiftUI

/// ri-19: the iPhone run of OneNative's remaining-issues ticket 15 (Android handler logic, the last gaps).
/// `Generated/` is OneNative's output (c96a67b1), untouched, for one small Android sample written for the run: `shots/ri-19/android-sample/` (an Activity whose ViewModel comes from
/// `ViewModelProvider(this)[...]` and whose click handlers use a nullable String `var`, a Long `var`, a Double `var` and three Toasts in a row). The conversion report is beside it.
/// The generated Swift was syntax-checked with tree-sitter; this run is the first on a device. Nothing here is written for the run except this file.
/// OneNativeToasts.swift is the Toast store the converter writes; the entry puts its overlay on the screen as the converted app's root does.
/// The generated screen with the Toast overlay on it, as a converted app's root has it. `oneNativeToasts()` is main-actor isolated, so it is called from a View's body (an Entry's closure is not).
struct Ri19Host: View {
    var body: some View {
        ActivityActionsView().oneNativeToasts()
    }
}

extension Feature {
    static let ri19HandlerGaps = Feature(
        id: "ri-19",
        title: "Handler logic: typed vars, Toast queue",
        ticket: "remaining-issues 15",
        summary: "Android to iOS: one Activity whose click handlers keep a nullable text, a Long and a Double in local vars, call a ViewModel got from ViewModelProvider, and show three Toasts at once; converted by OneNative, the Swift is its output, untouched.",
        steps: [
            Step(id: "H1 · A nullable text",
                 whatToDo: "Open \"Handler screen\". With the name field empty tap \"Greet\"; then type a name (for example Ann) and tap \"Greet\" again.",
                 whatYouShouldSee: "The line at the top (it starts as \"Ready\") says \"Hi stranger\" for an empty name and \"Hi Ann\" for the name you typed. Never \"Optional(...)\", \"nil\" or \"null\"."),
            Step(id: "H2 · A Long",
                 whatToDo: "Tap \"Long time\".",
                 whatYouShouldSee: "The top line says \"Over an hour: 3690\"."),
            Step(id: "H3 · A Double",
                 whatToDo: "Tap \"Double price\".",
                 whatYouShouldSee: "The top line says \"Over ten\" (2.5 times 4, plus 1.5, is 11.5)."),
            Step(id: "T1 · Toasts queue",
                 whatToDo: "Tap \"Three toasts\" once and watch the bottom of the screen for about seven seconds.",
                 whatYouShouldSee: "The top line says \"Three toasts queued\". Three dark messages appear one after another, each for about two seconds: First, then Second, then Third. None is skipped, and none replaces the one before it."),
            Step(id: "V1 · The ViewModel",
                 whatToDo: "Tap \"Greet\" several times with different names.",
                 whatYouShouldSee: "Each tap answers at once and nothing crashes (the screen owns its ViewModel; the Android original gets it from ViewModelProvider)."),
        ],
        entries: [
            Entry(id: "handler", title: "Handler screen") { AnyView(Ri19Host()) },
        ]
    )
}
