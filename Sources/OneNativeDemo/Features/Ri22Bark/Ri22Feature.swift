import SwiftUI
import Ri22Bark

/// ri-22: the iPhone run of OneNative's remaining-issues ticket 18 (Bark, Bark iOS -> Android -> iOS).
/// `Sources/Ri22Bark/Generated/` is OneNative's Swift for Bark, untouched (conversion report: `shots/ri-22/conversion-report.md`); `Ri22BarkRoot` (in the framework) is the host that builds its
/// eight whole screens and answers their navigation. Twelve screens are placeholders ("not ported yet") and are not in the list. Stubs the generator could not translate stop the screen that
/// reaches them: that is what this run is for. The Android app of the round trip (`android/.../com/onenative/barksrc`, OneNative's Kotlin for Bark; only the `R` imports of three files name this app's resources) runs in the Android demo app: Start Bark.
extension Feature {
    static let ri22Bark = Feature(
        id: "ri-22",
        title: "Bark, round trip",
        ticket: "remaining-issues 18",
        summary: "Bark (an iOS app) converted to Android and back to SwiftUI by OneNative, untouched. Eight of its screens are translated whole and are listed in the app; the rest are placeholders. Some code is still a stub that stops the app: report where.",
        steps: [
            Step(id: "S1 · Opens",
                 whatToDo: "Open \"Bark\".",
                 whatYouShouldSee: "Bark opens on its Service tab (the server title, the notification card, the usage examples, Server List / Encryption Settings / Custom Sounds, Docs) with the tabs Service, History Message and Settings at the bottom, as the Android app does. The app does not close."),
            Step(id: "S2 · Home",
                 whatToDo: "Look at the Service tab; tap the GET, POST and JSON examples.",
                 whatYouShouldSee: "Bark's home screen draws (or stops: say which). Going back returns to the list."),
            Step(id: "S3 · Message list",
                 whatToDo: "Open the History Message tab.",
                 whatYouShouldSee: "The list screen draws, empty (no messages yet). It may stop: its database queries are stubs; say what you saw."),
            Step(id: "S4 · Servers",
                 whatToDo: "On the Service tab tap Server List.",
                 whatYouShouldSee: "Both screens draw. Typing an address into New server works; saving it may stop."),
            Step(id: "S5 · Settings",
                 whatToDo: "Open the Settings tab; then, on the Service tab, tap Encryption Settings.",
                 whatYouShouldSee: "Both draw. The encryption screen's algorithm, mode and key fields take input; computing the IV or decrypting stops (stubs)."),
            Step(id: "S6 · Sounds",
                 whatToDo: "On the Service tab tap Custom Sounds.",
                 whatYouShouldSee: "Each draws or stops. The sound rows may be blank."),
        ],
        entries: [
            Entry(id: "bark", title: "Bark") { AnyView(Ri22BarkRoot()) },
        ]
    )
}
