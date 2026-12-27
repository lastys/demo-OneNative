import SwiftUI

/// ri-253: the phone run of OneNative's remaining-issues ticket 253 (a project class held by a view, when it owns a device object).
/// `Original/` is a screen written for this run: `Ri253SpeechService` owns an `AVSpeechSynthesizer`, and `Ri253SpeakerView` holds one in a plain
/// constant (`private let service = Ri253SpeechService()`). Redraw changes the view's state, so the screen is drawn again; Stop must still stop
/// what Say started. In the Android demo app the same screen is OneNative's converted Kotlin, untouched apart from its package, twice: `ri253`
/// from the converter with ticket 253's change (`val service = remember { Ri253SpeechService() }`), and `ri253before` from OneNative master
/// (`val service = Ri253SpeechService()`, a new service each time the screen is drawn). Only this file is written for the run.
extension Feature {
    static let ri253HeldService = Feature(
        id: "ri-253",
        title: "A speech service a screen holds",
        ticket: "remaining-issues 253",
        summary: "iOS to Android: a screen holds a class of the app that speaks. On the iPhone the original Swift; in the Android demo app OneNative's converted Kotlin, once with ticket 253's change and once without it. Stop should stop the voice after the screen has been drawn again. Turn the sound on.",
        steps: [
            Step(id: "S1 · iPhone",
                 whatToDo: "On the iPhone, open \"Speaker\". Tap Say. While it counts to twenty, tap Redraw three times, then Check, then Stop, then Check again.",
                 whatYouShouldSee: "Redraws: 3. The first Check reads \"Service N of M, speaking: yes\". Stop ends the voice at once. The second Check reads \"speaking: no\" with the same N."),
            Step(id: "S2 · Android before the change",
                 whatToDo: "In the Android demo app, open \"Speaker, before the change\" and do the same: Say, Redraw three times, Check, Stop, Check.",
                 whatYouShouldSee: "This is the bug: each Check shows a higher service number, the first Check reads \"speaking: no\" although the voice is speaking, and Stop does not stop the voice. Note in Notes what you saw."),
            Step(id: "S3 · Android with the change",
                 whatToDo: "Open \"Speaker\" in the Android demo app and do the same: Say, Redraw three times, Check, Stop, Check.",
                 whatYouShouldSee: "As on the iPhone: Redraws: 3, the first Check reads \"speaking: yes\", Stop ends the voice at once, and the second Check reads \"speaking: no\" with the same service number."),
        ],
        entries: [
            Entry(id: "speaker", title: "Speaker") { AnyView(Ri253SpeakerView()) },
        ]
    )
}
