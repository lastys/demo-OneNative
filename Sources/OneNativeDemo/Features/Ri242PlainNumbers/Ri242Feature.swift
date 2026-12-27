import SwiftUI

/// ri-242: the iPhone run of OneNative's remaining-issues ticket 242, item 1 (a plain `Codable` type's numbers are read as Swift reads them). `Ri242Models.swift` is the Swift that
/// OneNative converted for the Android side; `Ri242NumbersView` runs the same JSON texts through Swift's `JSONDecoder` and compares each result with what the converted Kotlin printed.
extension Feature {
    static let ri242PlainNumbers = Feature(
        id: "ri-242",
        title: "Plain Codable numbers are read as Swift reads them",
        ticket: "remaining-issues 242",
        summary: "Swift's JSONDecoder takes \"1\" for no Int, 1.0 for one, 1.5 for none, and \"true\" for no Bool; kotlinx.serialization took \"1\" for an Int. OneNative's runtime now reads a plain Codable type as Swift does. The last 12 texts check a type with its own init(from:): the case of DecodingError it catches or throws, its codingPath, and a generic enum that codes itself. The page reads 45 JSON texts with Swift's decoder and compares each line with what the converted Kotlin printed on the PC; the Android demo app runs the same texts through OneNative's converted Kotlin.",
        steps: [
            Step(id: "B · Build",
                 whatToDo: "The GitHub Actions build of the IPA, and of the Android app.",
                 whatYouShouldSee: "Both build: the Android app compiles OneNative's converted models and runtime with the serialization plugin and kotlinx.serialization 1.7.3 (the PC had neither)."),
            Step(id: "N1 · Run",
                 whatToDo: "Open \"Read the JSON texts\" and tap Run.",
                 whatYouShouldSee: "\"45 of 45 agree with Kotlin\". A difference shows the iPhone's line in red over Kotlin's: Swift reads that text another way than OneNative's runtime does, which is a finding for the ticket."),
            Step(id: "N2 · Android",
                 whatToDo: "In the Android demo app, open ri-242, \"Read the JSON texts\", and tap Run.",
                 whatYouShouldSee: "\"45 of 45 agree with the PC\": the converted Kotlin reads each text on the phone as it did on the PC."),
            Step(id: "N3 · Copy",
                 whatToDo: "Tap \"Copy results\" on each phone and paste them into the chat with Claude.",
                 whatYouShouldSee: "The text starts with \"ri-242 plain numbers\", the system version and how many lines agree, then each difference."),
        ],
        entries: [
            Entry(id: "numbers", title: "Read the JSON texts") { AnyView(Ri242NumbersView()) },
        ]
    )
}
