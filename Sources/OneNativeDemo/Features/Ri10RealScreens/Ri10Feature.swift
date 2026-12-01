import SwiftUI

/// ri-10: the iOS column of the acceptance on constraint-heavy screens (OneNative, remaining-issues ticket 10).
/// The constraints are the ones of real Wikipedia iOS screens (MIT), lifted into Ri10Cases.swift by OneNative's tools/autolayout-runtime/generate-demo-cases.ps1 with the label sizes assumed
/// (a label's real size depends on the phone's font). They are laid out with iOS's real Auto Layout, with the views nested as in the screen, and every frame is compared with OneNative's solver.
/// The code that builds and checks them is ri-09's (Ri09Layout, Ri09Check); the cases are written only for the run.
extension Feature {
    static let ri10RealScreens = Feature(
        id: "ri-10",
        title: "Real constraint-heavy screens",
        ticket: "remaining-issues 10",
        summary: "Three layouts taken from real Wikipedia screens: container views with a width at priority 999, and a label centred with greater-or-equal margins on all four sides. Each is laid out with iOS's own Auto Layout and every view's frame is compared with the frame OneNative's solver gives.",
        steps: [
            Step(id: "S1 · All three agree",
                 whatToDo: "Start the real screens check. Read the line at the top.",
                 whatYouShouldSee: "\"3 of 3 cases match the solver\" in green, and PASS on every card. A FAIL card: screenshot it (the numbers are the evidence) and name the case."),
            Step(id: "S2 · Container views",
                 whatToDo: "On the reference popover card read the frames and open \"Show the layout\".",
                 whatYouShouldSee: "The header container is 47 high (18 above its label, the label 16 high, 13 below it); the thin line is 1 high at the bottom of the header; the text view starts 4 below the header (y 51) and ends 8 above the bottom (421 high). The container is 320 wide although a width of 320 at priority 999 sits against pins on both sides."),
            Step(id: "S3 · A centred label with margins",
                 whatToDo: "Read the two text size cards.",
                 whatYouShouldSee: "A 200 wide label is centred (x 60). A 400 wide label is squeezed to 286 wide at x 17: the required margins win over its compression resistance."),
            Step(id: "S4 · The phone does not matter",
                 whatToDo: "Rotate the phone to landscape and back.",
                 whatYouShouldSee: "The numbers do not change: every case lives in a fixed 320 x 480 container."),
        ],
        entries: [
            Entry(id: "check", title: "Start the real screens check") {
                AnyView(Ri09RunView(cases: Ri10Cases.all, intro: "These constraints come from real Wikipedia screens; the labels' sizes are assumed. Each card lays them out with iOS's own Auto Layout in a 320 x 480 container (points), the views nested as in the screen, and lists every frame next to the one OneNative's solver gives. Tolerance 0.5 pt."))
            },
        ]
    )
}
