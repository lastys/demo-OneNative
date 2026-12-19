import SwiftUI

/// ri-29: the iPhone run of OneNative's remaining-issues ticket 29 (a whole project, iOS to Android and back).
/// `OneNative roundtrip <project>` converts a project A to B (Android) and B back to A' (iOS), then compares A and A' by structure: screens, controls and their texts,
/// rows, navigation, view model state and actions, model fields. For OneNative's notes, models and tabs samples it finds 0 differences on the PC, where A' could not be
/// compiled (no swiftc). `Sources/Ri29/` holds each sample twice, untouched: the original (A) and what the round trip wrote back (A'), six frameworks. This folder's
/// files are written for the run; `Ri29Facts.swift` is the three samples' structure files, copied.
extension Feature {
    static let ri29RoundTrip = Feature(
        id: "ri-29",
        title: "Round trip: iOS to Android and back to iOS",
        ticket: "remaining-issues 29",
        summary: "OneNative's notes, models and tabs samples converted iOS to Android and back to iOS. Each sample opens with a switch at the top: Original (the Swift as written), Round trip (the Swift that came back from Android, untouched) or Both (one above the other). On the PC the comparison found 0 structural differences in all three; this build is the first time Apple's compiler checks the round-tripped Swift, and the phone is the first time anyone uses it. The Android demo app shows the middle step: the Kotlin each sample became.",
        steps: [
            Step(id: "B · Build",
                 whatToDo: "The GitHub Actions build of the IPA.",
                 whatYouShouldSee: "The app builds: Apple's compiler accepts the round-tripped Swift of the three samples (the frameworks Ri29NotesRoundTrip, Ri29ModelsRoundTrip and Ri29TabsRoundTrip). Nothing type-checked it before."),
            Step(id: "R1 · Notes",
                 whatToDo: "Open \"Notes\". On Original, tap Add, close the sheet, then tap the row Hello and toggle Liked. Switch to Round trip and do the same.",
                 whatYouShouldSee: "Both show the title Notes, an Add button at the top right and one row (Hello, First note, a chevron). Add opens a sheet that says New note. Hello opens a page with Hello in large type, First note, a Liked switch and Share. Reading the round-tripped Swift, I expect Hello not to open on Round trip (the page is declared outside the stack, and the tapped note is not kept before the push); if it doesn't open, or the app closes, that is a finding for the ticket."),
            Step(id: "R2 · Models",
                 whatToDo: "Open \"Models\" and switch between Original and Round trip.",
                 whatYouShouldSee: "Both show two lines in the middle of the screen: Hi, then plain."),
            Step(id: "R3 · Tabs",
                 whatToDo: "Open \"Tabs\". On each version, look at both tabs and flip the Notifications switch.",
                 whatYouShouldSee: "Home shows a star above Welcome; Settings shows a Notifications switch (on) and Version 1.0. Three differences the structure comparison does not count are expected on Round trip: the Settings tab has no gear icon (lost on the way to Android), the Home icon is filled, and Settings is one rounded card instead of a grouped form. Anything else is a finding."),
            Step(id: "R4 · Report",
                 whatToDo: "Open \"Structure report\".",
                 whatYouShouldSee: "Three rows: notes 21 facts, models 12, tabs 9, each with 0 differences. Under each, every fact with how many times A, B and A' have it. In models, five fields are only in the middle step (Kotlin's computed properties read as fields); they are not differences, because A and A' agree."),
            Step(id: "R5 · Copy",
                 whatToDo: "Tap \"Copy results\" on the report and paste them into the chat with Claude, with what you saw in R1 to R3.",
                 whatYouShouldSee: "The text starts with \"ri-29 round trip\", your iOS version and one line per sample."),
        ],
        entries: [
            Entry(id: "notes", title: "Notes") { AnyView(Ri29CompareView(sample: .notes)) },
            Entry(id: "models", title: "Models") { AnyView(Ri29CompareView(sample: .models)) },
            Entry(id: "tabs", title: "Tabs") { AnyView(Ri29CompareView(sample: .tabs)) },
            Entry(id: "report", title: "Structure report") { AnyView(Ri29ReportView()) },
        ]
    )
}
