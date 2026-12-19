import SwiftUI

/// ri-45: the iOS column of the Auto Layout runtime's second part (OneNative, remaining-issues ticket 45).
/// OneNative's runtime now places the views of a UIStackView with the constraints UIKit gives a stack, and measures a text again at the width it is given (a label of several lines).
/// The stack check builds the same stacks with real UIStackViews and compares every frame with the solver's (Ri45Cases.swift, generated from OneNative's StackCases.kt);
/// the form is an original XIB whose converted Compose the Android app shows.
extension Feature {
    static let ri45AutoLayoutStacks = Feature(
        id: "ri-45",
        title: "Auto Layout runtime: stacks and wrapping text",
        ticket: "remaining-issues 45",
        summary: "Fifteen small layouts of UIStackViews (every distribution, the alignments, a hidden view, a stack in a stack, equal hugging), a text baseline and a content that wraps like a label, each built with iOS's own Auto Layout in a 320 x 480 container and compared with OneNative's solver. Then a real form XIB to put beside its converted Compose on Android.",
        steps: [
            Step(id: "T1 · All fifteen agree",
                 whatToDo: "Start the stack check. Read the line at the top.",
                 whatYouShouldSee: "\"15 of 15 cases match the solver\" in green, and PASS on every card. If a card says FAIL, take a screenshot of it (the numbers are the evidence) and note which case it is."),
            Step(id: "T2 · The distributions",
                 whatToDo: "Read the cards \"Fill proportionally\", \"Equal spacing\" and \"Equal centering\"; open \"Show the layout\" on each.",
                 whatYouShouldSee: "Proportionally: a 96.7 wide, b 193.3. Equal spacing: b at x 130, c at x 270 (the two gaps equal). Equal centering: b at x 125. The boxes sit where the numbers say."),
            Step(id: "T3 · A text that wraps",
                 whatToDo: "Read the last two cards (\"A text that wraps\").",
                 whatYouShouldSee: "Pinned on both sides the text is 280 wide and 40 high (two lines), and the view below starts at y 68. In the stack it is 60 high (three lines) and the button starts at y 88."),
            Step(id: "T4 · The form",
                 whatToDo: "Open \"Show the original form\" and compare it with the Android app's ri-45 \"Show the converted form\" (or its picture).",
                 whatYouShouldSee: "The same arrangement on both: the bold title, the text over two or three lines below it, \"1 Email\", \"2 Code\" and \"3 Done\" spread across with the middle one centred, Resend and Continue side by side, of equal width, and below them \"Total due\" and the large \"12.00\" on one baseline. Font and button styles differ by platform; note any view that is missing or out of order."),
            Step(id: "T5 · The phone does not matter",
                 whatToDo: "Rotate the phone to landscape and back on the stack check.",
                 whatYouShouldSee: "The numbers do not change: every case lives in a fixed 320 x 480 container."),
            Step(id: "T6 · Equal hugging and a baseline",
                 whatToDo: "Read the cards \"Fill, equal hugging\" and \"A text baseline\".",
                 whatYouShouldSee: "Equal hugging: a 190 wide, b 80 (the first view takes the extra width). If the card fails with b the wider one instead, iOS stretches the last view: say so, the solver will follow it. Baseline: b's top at y 48."),
        ],
        entries: [
            Entry(id: "stacks", title: "Start the stack check") { AnyView(Ri45RunView()) },
            Entry(id: "form", title: "Show the original form") { AnyView(Ri45FormView()) },
        ]
    )
}
