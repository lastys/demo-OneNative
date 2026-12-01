import SwiftUI

/// ri-09: the iOS column of the Auto Layout emulation runtime (OneNative, remaining-issues ticket 09).
/// OneNative converts a screen with constraints Compose's ConstraintLayout cannot express (a priority below required, an inequality between views, a multiplier, a centre
/// offset, an edge pointed at a centre, a size related to a size) to a Compose layout driven by its own Cassowary solver. This run lays out the same constraints with iOS's real
/// Auto Layout and compares every view's frame with what the solver gives, so the solver is checked against UIKit on a device.
/// The cases (Ri09Cases.swift) are generated from the solver's own test sources; the code that builds them is written only for the run.
extension Feature {
    static let ri09AutoLayoutRuntime = Feature(
        id: "ri-09",
        title: "Auto Layout runtime",
        ticket: "remaining-issues 09",
        summary: "Twelve small layouts of constraints ConstraintLayout cannot express, each built with iOS's own Auto Layout in a 320 x 480 container. Every view's frame is listed next to the frame OneNative's solver gives; a card passes when they agree within half a point.",
        steps: [
            Step(id: "R1 · All twelve agree",
                 whatToDo: "Start the Auto Layout check. Read the line at the top.",
                 whatYouShouldSee: "\"12 of 12 cases match the solver\" in green, and PASS on every card. If a card says FAIL, take a screenshot of it (the numbers are the evidence) and note which case it is."),
            Step(id: "R2 · The numbers are what is drawn",
                 whatToDo: "Open \"Show the layout\" on the first card (the inequality) and on \"A priority below required\".",
                 whatYouShouldSee: "The coloured boxes sit where the numbers say: on the first card box b starts at x 160 (not 60: the inequality wins over the weaker pin), and on the first priority card the box starts at x 10."),
            Step(id: "R3 · Priorities decide, in both orders",
                 whatToDo: "Compare the two \"A priority below required\" cards.",
                 whatYouShouldSee: "With leading at 750 and centre at 500 the box is at x 10; with the priorities swapped it is centred (x 110). Both pass."),
            Step(id: "R4 · Hugging and compression",
                 whatToDo: "Read the \"Hugging\" and \"Compression resistance\" cards.",
                 whatYouShouldSee: "Pinned on both sides the view stretches to 280; with hugging 251 against 250 the lower one takes the extra width (a 100, b 220); content 200 wide is kept at 200 against a width of 150 at priority 500, and is 150 when that width is required."),
            Step(id: "R5 · Equal hugging (record, not compared)",
                 whatToDo: "Read the \"Equal hugging\" card and write down iOS's two widths in Notes.",
                 whatYouShouldSee: "The two widths add up to 320 and each is at least 100 (the card passes on that). How iOS splits the extra width between equals is not specified; the solver's split is shown only for reference."),
            Step(id: "R6 · The phone does not matter",
                 whatToDo: "Rotate the phone to landscape and back.",
                 whatYouShouldSee: "The numbers do not change: every case lives in a fixed 320 x 480 container."),
        ],
        entries: [
            Entry(id: "check", title: "Start the Auto Layout check") {
                AnyView(Ri09RunView(cases: Ri09Cases.all, intro: "Each card lays out the same constraints with iOS's own Auto Layout in a 320 x 480 container (points) and lists the frame of every view next to the one OneNative's solver gives. Tolerance 0.5 pt."))
            },
        ]
    )
}
