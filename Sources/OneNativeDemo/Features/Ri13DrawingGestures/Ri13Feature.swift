import SwiftUI

/// ri-13: the iPhone run of OneNative's remaining-issues ticket 12 (custom drawing, gestures and animation). Two halves:
/// Android to iOS (OneNative's generated SwiftUI, Ri13DrawingLabs.swift) and iOS to Android (Bark's original UIKit, Ri13BarkLabs.swift).
extension Feature {
    static let ri13DrawingGestures = Feature(
        id: "ri-13",
        title: "Drawing, gestures and animation",
        ticket: "remaining-issues 12",
        summary: "Android to iOS: four Android custom Views (shapes, a spinner, an eased ball, a touch dot) and a Compose screen of tap gestures, converted by OneNative to SwiftUI; the drawing is compared with the Android originals' emulator screenshots at five animation checkpoints. iOS to Android: Bark's own group header (the clear that asks twice) and its expansion spring, measured beside the curve of OneNative's Compose translation.",
        steps: [
            Step(id: "D1 · Drawing at the checkpoints",
                 whatToDo: "Open \"Drawing at the animation checkpoints\". For each of 0, 0.25, 0.5, 0.75 and 1, pick it and compare the white box with shots/ri-13/android-checkpoint-<n>.png (the white 360 x 560 box at the top left of the Android picture).",
                 whatYouShouldSee: "The same drawing at the same size and place: a blue-grey rectangle, a red circle and a black ring in the first row; a yellow-to-magenta rounded bar, a three-quarter pie and a diagonal line in the second; a wavy line and \"OneNative\". The short blue tick points up at 0 and 1, right at 0.25, down at 0.5, left at 0.75. The red ball is at the left at 0 (x 20 px), a little right at 0.25, mid-way at 0.5, near the right at 0.75 and at x 300 px at 1. The green dot sits near the top left of the framed area. The font of \"OneNative\" differs (SF against Roboto); nothing else should. Both draw in device pixels, so this holds on a 3x iPhone (the emulator is density 3); on a 2x iPhone (SE, XR, 11) the drawing is 1.5 times larger, as Android draws it on a density-2 phone. Take a screenshot at every checkpoint and save it as shots/ri-13/ios-checkpoint-<n>.png: the parity gate compares them with the Android ones."),
            Step(id: "D2 · The live drawing",
                 whatToDo: "Open \"The converted layout, live\". Watch for five seconds, then drag a finger inside the framed area at the bottom.",
                 whatYouShouldSee: "The tick turns clockwise once every 2 s at an even speed; the ball slides right and back, slowing at each end, 2 s each way. The green dot follows the finger and stays where it is lifted."),
            Step(id: "G1 · Taps, converted",
                 whatToDo: "Open \"Tap gestures, converted\". Do each numbered line once and read the first line after each.",
                 whatYouShouldSee: "1: a double tap flips liked (a single tap does nothing). 2: a tap adds 1, a double tap sets count to 0 (and does not add 1 first), a long press sets liked to false. 3: a tap flips liked. 4: a tap adds 10. 5: a tap flips enabled. 6: adds 100 while enabled is true and nothing while it is false. Taps count on the text itself (on Android the padding around it counts too: a known difference)."),
            Step(id: "G2 · VoiceOver on the converted buttons (optional)",
                 whatToDo: "Turn VoiceOver on and move to lines 4 and 6.",
                 whatYouShouldSee: "Line 4 is read as a button with the hint \"Play video\"; line 6 as a button."),
            Step(id: "B1 · Bark's clear asks twice",
                 whatToDo: "Open \"Bark's group header\". Tap the round X once. Then tap \"Clear\". Then tap the small arrow at the left of it. Then tap \"Show less\".",
                 whatYouShouldSee: "The first tap on X does not clear: over about 0.3 s the grey pill grows to the left into \"Clear\" while \"Show less\" shrinks to its arrow; \"Clear ran\" stays 0. Tapping \"Clear\" makes \"Clear ran\" 1. Tapping the arrow brings \"Show less\" back and the X (no count). Tapping \"Show less\" makes \"Show less ran\" 1. This is the behaviour OneNative's Android row reproduces."),
            Step(id: "B2 · Bark's spring, measured",
                 whatToDo: "Open \"Bark's expansion spring\" and tap \"Expand / collapse\" once; wait for the table. Write the largest Δ and the two overshoot numbers in Notes. Tap it again to collapse and note the same.",
                 whatYouShouldSee: "The blue panel grows from 80 to 320 pt with a small overshoot and settles in about 0.6 s. The table gives iOS's fraction of the way at each time next to Compose's spring (dampingRatio 0.8, stiffness 109.66, which OneNative derives from the 0.6 s). Green: within 0.10 of the way. The numbers are the result; orange rows are a finding, not a failure of the run. iOS starts with Bark's initial velocity 0.2, Compose from rest."),
            Step(id: "R1 · Rotation",
                 whatToDo: "On the checkpoint screen rotate the phone to landscape and back.",
                 whatYouShouldSee: "The box keeps its 360 x 560 size and drawing."),
        ],
        entries: [
            Entry(id: "checkpoints", title: "Drawing at the animation checkpoints") { AnyView(Ri13CheckpointsView()) },
            Entry(id: "live", title: "The converted layout, live") { AnyView(Ri13LiveView()) },
            Entry(id: "taps", title: "Tap gestures, converted") { AnyView(Ri13TapsView()) },
            Entry(id: "header", title: "Bark's group header (original)") { AnyView(Ri13HeaderLabView()) },
            Entry(id: "spring", title: "Bark's expansion spring") { AnyView(Ri13SpringLabView()) },
        ]
    )
}
