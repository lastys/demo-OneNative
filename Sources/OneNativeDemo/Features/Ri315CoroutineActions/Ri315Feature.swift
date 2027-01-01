import SwiftUI
import Ri315CoroutineActions

/// ri-315: the iPhone run of OneNative's remaining-issues ticket 315. A Compose screen's actions launch coroutines (`scope.launch { … }` of a `rememberCoroutineScope()`,
/// `tryOrNull { … }`, `runCatching { … }`, `delay(…)`, a view model's suspending functions); OneNative writes them as `Task { … }`, `try? await`, `try?` and
/// `Task.sleep`. `Sources/Ri315CoroutineActions/Generated/` is OneNative's SwiftUI for `shots/ri-315/source/Ri315.kt` (written for the run; the Android app's copy differs only in
/// building its view model without Hilt), untouched; report: `shots/ri-315/conversion-report.md`. `Ri315CoroutineActionsRoot`, the framework's `AppDependencies`
/// (a fake repository, where the report asks for one) and this file are written for the run.
extension Feature {
    static let ri315CoroutineActions = Feature(
        id: "ri-315",
        title: "Coroutines in actions, back to Swift",
        ticket: "remaining-issues 315",
        summary: "Android to iOS: a Compose screen whose buttons launch coroutines, converted to SwiftUI. Three lines show total, n and status; each button changes one of them. The view model's repository answers 42 after 0.3 s. The Android app's ri-315 runs the Compose original.",
        steps: [
            Step(id: "S1 · Opening",
                 whatToDo: "Open \"Coroutine actions\" and watch the three lines at the top.",
                 whatYouShouldSee: "\"total 0\", \"n 0\" and \"status ready\"; after about a third of a second \"total 42\" (the screen refreshes when it opens)."),
            Step(id: "S2 · Load and Try load",
                 whatToDo: "Tap Load, then Try load.",
                 whatYouShouldSee: "total goes 42, 43, 44, one up per tap."),
            Step(id: "S3 · Count",
                 whatToDo: "Tap Count.",
                 whatYouShouldSee: "n shows the same number as total (44 after S2)."),
            Step(id: "S4 · Start",
                 whatToDo: "Tap Start.",
                 whatYouShouldSee: "total goes up by 10 at once (54 after S2)."),
            Step(id: "S5 · Wait",
                 whatToDo: "Tap Wait and watch status.",
                 whatYouShouldSee: "status shows \"waiting\" at once and \"done\" about a second and a half later. The other buttons still work meanwhile."),
            Step(id: "S6 · Refresh",
                 whatToDo: "Tap Refresh.",
                 whatYouShouldSee: "After about a third of a second, total is 42 again."),
            Step(id: "S7 · Size",
                 whatToDo: "Tap Size.",
                 whatYouShouldSee: "After about a third of a second, n is 43."),
            Step(id: "C1 · Beside Android",
                 whatToDo: "Do the same in the Android demo app's ri-315 (the Compose original).",
                 whatYouShouldSee: "The same numbers and the same waits. Note anything that differs."),
        ],
        entries: [
            Entry(id: "actions", title: "Coroutine actions") { AnyView(Ri315CoroutineActionsRoot()) },
        ]
    )
}
