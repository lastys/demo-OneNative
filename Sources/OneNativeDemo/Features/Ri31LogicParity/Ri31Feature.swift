import SwiftUI

/// ri-31: the iPhone run of OneNative's remaining-issues ticket 31 (logic parity: the same inputs give the same outputs).
/// `OneNative logic <project> --embed <Name>` builds each model and enum of a project from a set of inputs (vector 0 gives every field its first value,
/// each next vector changes one field) and prints every property both platforms have, in one format. `Sources/Ri31Logic/` is what it wrote, untouched:
/// for JetNews (Android to iOS), OneNative's Swift for the measured models and the Swift vectors, with what Google's original Kotlin printed for the same
/// vectors on the PC; for notes and models (iOS to Android), OneNative's own Swift samples and what their converted Kotlin printed. This page runs the
/// Swift side on the phone and compares it line by line. Only this folder's two files are written for the run.
extension Feature {
    static let ri31LogicParity = Feature(
        id: "ri-31",
        title: "Logic parity: the same inputs give the same outputs",
        ticket: "remaining-issues 31",
        summary: "The models and enums of JetNews, notes and models built from the same inputs on the iPhone (Swift) and on the PC (Kotlin), every property printed in one format and compared line by line: 133 vectors in all. A Swift trap ends the app: open the page again and tap Run, and it carries on after the vector that stopped it. The Android demo app runs the same vectors on the Kotlin side.",
        steps: [
            Step(id: "B · Build",
                 whatToDo: "The GitHub Actions build of the IPA.",
                 whatYouShouldSee: "The app builds: Apple's compiler accepts the Swift vectors and the copied models in the framework Ri31Logic (nothing type-checked them before; this is the first time)."),
            Step(id: "L1 · Run",
                 whatToDo: "Open \"Run the vectors\" and tap Run.",
                 whatYouShouldSee: "Three rows fill in: JetNews 97 vectors, notes 11, models 25, each with how many agree with Kotlin. The app stays open. If it closes, open the page again and tap Run: the row then says which vector stopped it."),
            Step(id: "L2 · Differences",
                 whatToDo: "Read the differences under each row.",
                 whatYouShouldSee: "Each difference names a property, what the iPhone printed and what Kotlin printed. One is expected in models: Message.isLong for the title of three thumbs-up with a skin tone (Swift counts 3 characters, Kotlin 12 chars, so Swift says false and Kotlin true). Any other difference is a finding for the ticket."),
            Step(id: "L3 · Copy",
                 whatToDo: "Tap \"Copy results\" and paste them into the chat with Claude.",
                 whatYouShouldSee: "The text starts with \"ri-31 logic parity\", your iOS version and one line per project, then every difference and the iPhone's lines for those vectors."),
        ],
        entries: [
            Entry(id: "vectors", title: "Run the vectors") { AnyView(Ri31LogicView()) },
        ]
    )
}
