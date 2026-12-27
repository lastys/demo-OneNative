import SwiftUI
import UIKit

/// ri-323: the iPhone run of OneNative's remaining-issues ticket 323 (Odysee's handlers around a formatter).
/// `Original/` is the iOS original, written for the run and never touched by OneNative: a storyboard (`Ri323Main.storyboard`) with one Tip screen and its controller, in the shapes of Odysee's Support,
/// Wallet and Channel editor handlers: a segmented control whose "Other" shows a field (`isHidden`), a `switch` over the segment, the controller's own `Decimal`, the button's title made with the project's
/// number formatter, `viewDidLoad` running the segment's action, a ternary of two texts, and a button that shows and hides an arranged view of a stack. The Android app's feature ri-323 is OneNative's
/// Compose for the same storyboard, untouched apart from its package.
struct Ri323StoryboardHost: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        UIStoryboard(name: "Ri323Main", bundle: nil).instantiateInitialViewController() ?? UIViewController()
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}

extension Feature {
    static let ri323HandlerValues = Feature(
        id: "ri-323",
        title: "Handlers that hide views and format a number",
        ticket: "remaining-issues 323",
        summary: "iOS to Android: a storyboard Tip screen whose handlers show and hide views (isHidden), switch over a segment, keep the controller's own Decimal, and write the button's title through the project's number formatter; viewDidLoad runs the segment's action. The Swift and the storyboard are the original; the converted Compose runs in the Android app.",
        steps: [
            Step(id: "T1 · At the start",
                 whatToDo: "Open \"Tip screen\" and look at it before touching anything.",
                 whatYouShouldSee: "The segment shows 5; the button reads \"Tip 5.00 credits\"; there is no amount field; under \"Breakdown\" the text \"more\"; the stack shows only \"After the optional fields\"."),
            Step(id: "T2 · The amounts",
                 whatToDo: "Tap 25, then 1000, then 5.",
                 whatYouShouldSee: "The button reads \"Tip 25.00 credits\", then \"Tip 1,000.00 credits\", then \"Tip 5.00 credits\". No field appears."),
            Step(id: "T3 · Other",
                 whatToDo: "Tap Other.",
                 whatYouShouldSee: "The amount field appears under the segment and takes the keyboard (the cursor is in it); the button reads \"Tip credits\"."),
            Step(id: "T4 · Typing an amount",
                 whatToDo: "Type 1, then make it 12.5, then 12.5x.",
                 whatYouShouldSee: "\"Tip 1.00 credit\" (one credit, no s), then \"Tip 12.50 credits\"; with the x the title stays \"Tip 12.50 credits\"."),
            Step(id: "T5 · Back to an amount",
                 whatToDo: "Tap 25.",
                 whatYouShouldSee: "The field disappears and is emptied (tap Other again: it is empty); the button reads \"Tip 25.00 credits\"."),
            Step(id: "T6 · Breakdown",
                 whatToDo: "Tap \"Breakdown\" twice.",
                 whatYouShouldSee: "The first tap shows \"Breakdown: 70% to the creator, 30% to the network\" and \"more\" becomes \"less\"; the second hides it again and shows \"more\". Nothing else moves."),
            Step(id: "T7 · Optional fields",
                 whatToDo: "Tap \"Show optional fields\" twice.",
                 whatYouShouldSee: "The first tap shows \"Optional field: a note to the creator\" above \"After the optional fields\", which moves down, and the button reads \"Hide optional fields\"; the second takes it away, the line moves back up, and the button reads \"Show optional fields\"."),
        ],
        entries: [
            Entry(id: "tip", title: "Tip screen") { AnyView(Ri323StoryboardHost().ignoresSafeArea()) },
        ]
    )
}
