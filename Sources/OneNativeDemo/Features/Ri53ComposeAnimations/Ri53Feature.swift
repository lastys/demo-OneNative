import SwiftUI
import Ri53Animations

/// ri-53: the iPhone run of OneNative's remaining-issues ticket 53, its animation part (four shapes of Google's compose-samples that were converted and type-checked
/// but never run against the Android originals). `Sources/Ri53Animations/Generated/` is OneNative's SwiftUI, untouched, for the Compose screen the Android app's ri-53
/// runs (`android/.../ri53/Animations.kt`, written for the run): a Transition handed to a child (JetLagged's sleep bar), an Animatable (Jetchat's focus scale), keyframes
/// in an infinite transition (Jetcaster TV's loading indicator) and infinite values per item of a loop (JetLagged's bubbles). On 2026-12-19 the same sample ran on an
/// iPhone 17 Pro simulator, measured frame by frame (branch `ri-53`, `capture/samples/compose-animations`). Only `Ri53AnimationsRoot` and this file are written for the run.
extension Feature {
    static let ri53ComposeAnimations = Feature(
        id: "ri-53",
        title: "Compose animations against the originals",
        ticket: "remaining-issues 53",
        summary: "Android to iOS: four animation shapes from Google's compose-samples, each in a colour of its own. Red: a Transition handed to a child grows a bar. Green: an Animatable scales a square. Blue: keyframes turn a bar. Magenta: three squares, each with its own repeating animation inside a loop. Everything starts 1.5 s after the screen opens. The Android app's ri-53 runs the Compose original.",
        steps: [
            Step(id: "R1 · The red bar",
                 whatToDo: "Open \"Start the converted animations\" and watch the red bar at the top left.",
                 whatYouShouldSee: "A short red bar (20 high) for about a second and a half, then it grows downwards at an even speed to 140 high in one second and stays."),
            Step(id: "G1 · The green square",
                 whatToDo: "Watch the green square beside it, from the start.",
                 whatYouShouldSee: "At the same moment as the red bar, the small green square (40) grows evenly from its centre to three times its size (120) in one second and stays."),
            Step(id: "B1 · The blue bar",
                 whatToDo: "Watch the blue bar below, for a few turns.",
                 whatYouShouldSee: "It appears flat when the others start, turns a quarter turn quickly (half a second), then slowly to 135 degrees (one more second), then to a half turn (half a second), and starts again from flat, without stopping."),
            Step(id: "M1 · The magenta squares",
                 whatToDo: "Watch the three magenta squares at the bottom right.",
                 whatYouShouldSee: "They appear at the top together and move down and up again without stopping, each at its own pace: the left one takes 1 s each way, the middle one 1.5 s, the right one 2 s. They start together at the top."),
            Step(id: "C1 · Beside Android",
                 whatToDo: "Open the same entry in the Android demo app's ri-53 (the Compose original) and compare.",
                 whatYouShouldSee: "The same movements at the same speeds. Note anything that differs: a bar that jumps, a pause, a square that starts in the middle."),
        ],
        entries: [
            Entry(id: "animations", title: "Start the converted animations") { AnyView(Ri53AnimationsRoot()) },
        ]
    )
}
