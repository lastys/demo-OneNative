import SwiftUI

/// ri-33: the iPhone run of OneNative's remaining-issues ticket 33 (Telegram-iOS to Android, compile errors to zero), for the slice done on 2026-12-19:
/// the five Foundation forms `insert(contentsOf:at:)`, `sort(by:)`, `removeSubrange`, `Data(count:)` and `Array(xs[a..<b])`. Telegram uses them
/// hundreds of times, and OneNative's UIKit mode wrote them with their Swift labels, which do not compile on Android.
/// `Original/Ri33Forms.swift` calls each form; OneNative converted it to `android/.../ri33/Ri33Forms.kt`, untouched. On the iPhone this page runs the Swift,
/// in the Android demo app the same page runs the Kotlin, and both compare with the same expected values. Only `Ri33Cases.swift` and this file are written for the run.
extension Feature {
    static let ri33ArrayForms = Feature(
        id: "ri-33",
        title: "Array and Data forms Telegram uses",
        ticket: "remaining-issues 33",
        summary: "iOS to Android: seventeen calls of insert(contentsOf:at:), sort(by:), removeSubrange, Data(count:) and Array(xs[a..<b]), the forms OneNative wrote with their Swift labels in Telegram's Android code. The iPhone runs the original Swift; the Android demo app runs OneNative's converted Kotlin. Both should give the same seventeen values.",
        steps: [
            Step(id: "B · Build",
                 whatToDo: "The GitHub Actions build of the IPA.",
                 whatYouShouldSee: "The app builds: Apple's compiler accepts Original/Ri33Forms.swift."),
            Step(id: "F1 · iPhone",
                 whatToDo: "Open \"Run the forms\" and tap Run.",
                 whatYouShouldSee: "\"17 of 17 give the expected value\", and every row says \"same\" in green. A red row means the expected value written on the PC is not what Swift gives: note its id."),
            Step(id: "F2 · Android",
                 whatToDo: "In the Android demo app, open ri-33, \"Run the forms\", and tap Run.",
                 whatYouShouldSee: "The same: 17 of 17, every row \"same\". This is OneNative's Kotlin; a red row is a conversion that changes the value."),
            Step(id: "F3 · Copy",
                 whatToDo: "On each phone tap \"Copy results\" and paste both into the chat with Claude.",
                 whatYouShouldSee: "Each starts with \"ri-33 array and data forms\", the platform, the count, then one line per call."),
        ],
        entries: [
            Entry(id: "forms", title: "Run the forms") { AnyView(Ri33FormsView()) },
        ]
    )
}
