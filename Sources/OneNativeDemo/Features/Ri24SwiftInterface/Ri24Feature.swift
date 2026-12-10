import SwiftUI
import Ri24SwiftInterface

/// ri-24: the iPhone run of OneNative's remaining-issues ticket 22 (the Swift interface covers every Apple API).
/// OneNative type-checks the Swift it generates on Windows against its own interface of Apple's APIs. Ticket 22 added SwiftData, AppIntents, the macros
/// (`@Observable`, `@Model`, `#Predicate`, `#Preview`) and the UIKit / SwiftUI APIs this app's own screens use. This feature is code that interface accepts
/// (0 errors before the push); the Xcode build is the check that Apple's SDK accepts it too, and the steps check that it runs as the Android original does.
/// `Sources/Ri24SwiftInterface/Generated/` and `Generated/AppIntents.swift` here are OneNative's Swift, untouched, for a small Android app (Room entity and DAO,
/// a ViewModel, a static App Shortcut; source in `shots/ri-24/android-sample-src/`). Only `Ri24SwiftInterfaceRoot.swift` and this file are written for the run.
extension Feature {
    static let ri24SwiftInterface = Feature(
        id: "ri-24",
        title: "SwiftData, App Intents and the macros",
        ticket: "remaining-issues 22",
        summary: "A Room database and an App Shortcut converted by OneNative to SwiftData and App Intents, untouched, with a lab screen that uses @Query, #Predicate, @Observable, LabeledContent and a UIKit table of font designs. All of it type-checked on Windows against OneNative's interface; the build checks that Xcode agrees. The Android original runs in the Android demo app.",
        steps: [
            Step(id: "S1 · Add",
                 whatToDo: "Open \"Memos\". Type \"Milk\" and tap Add, then type \"Apples\" and tap Add.",
                 whatYouShouldSee: "The field empties after each Add. Under \"Memos, by title\": Apples, then Milk (sorted by title, not by the order you added them). Memos shows 2."),
            Step(id: "S2 · Pin",
                 whatToDo: "Swipe left on Milk and tap Pin.",
                 whatYouShouldSee: "An orange pin appears on Milk's row. Both \"Pinned (the ViewModel's count)\" and \"Pinned (#Predicate)\" show 1."),
            Step(id: "S3 · Delete",
                 whatToDo: "Swipe left on Apples and tap Delete.",
                 whatYouShouldSee: "Apples is gone; only Milk is left, still pinned. Memos shows 1, both Pinned counts show 1."),
            Step(id: "S4 · Kept",
                 whatToDo: "Close the app completely (swipe it away in the app switcher), open it again and open \"Memos\".",
                 whatYouShouldSee: "Milk is still there and still pinned (SwiftData saved it on the phone); \"Pinned (#Predicate)\" shows 1. \"Pinned (the ViewModel's count)\" shows 0 until the next Pin or Delete: the ViewModel only counts after those, on Android too."),
            Step(id: "S5 · Observable",
                 whatToDo: "Tap \"Tap\" three times.",
                 whatYouShouldSee: "\"Taps (@Observable)\" goes 1, 2, 3; the footer line under it says \"Numbers: 1 3\" in digits of even width."),
            Step(id: "S6 · App Shortcut",
                 whatToDo: "With \"Memos\" open, go to the Home Screen, pull down to search and type \"New memo\" (or find it in the Shortcuts app under OneNative Demo), and run it.",
                 whatYouShouldSee: "\"New memo\" is offered as an action of OneNative Demo. Running it brings the app back to \"Memos\" with a new memo \"From the shortcut\" in the list. (On Android, the same shortcut is the long-press menu of the original app's icon; it is not part of the Android demo app.)"),
            Step(id: "U1 · Fonts (UIKit)",
                 whatToDo: "Go back and open \"Fonts (UIKit table)\".",
                 whatYouShouldSee: "An inset grouped table with four rows: \"Default 0123\", \"Serif 0123\" (with serifs), \"Rounded 0123\" (rounded ends), \"Monospaced 0123\" (every character the same width), each in semibold, rows taller than usual. Tapping a row does not highlight it."),
        ],
        entries: [
            Entry(id: "memos", title: "Memos") { AnyView(Ri24MemosRoot()) },
            Entry(id: "fonts", title: "Fonts (UIKit table)") { AnyView(Ri24FontsRoot().ignoresSafeArea()) },
        ]
    )
}
