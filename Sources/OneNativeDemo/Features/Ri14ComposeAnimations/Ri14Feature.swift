import SwiftUI

/// ri-14: the iPhone run of OneNative's remaining-issues ticket 28 (Compose animation to SwiftUI). `Generated/AnimationsScreenView.swift` is OneNative's SwiftUI, untouched,
/// for a Compose screen written for the run from the animation shapes of Google's compose-samples (`shots/ri-14/Animations.kt`): a default spring (Jetsnack's cart),
/// a bouncy transition spring (JetLagged's sleep bar), a delayed tween read in a condition (Jetchat's jump-to-bottom button), a colour tween (Jetsnack's filter chip)
/// and an infinite pulse (JetLagged's backgrounds). The Android original ran on an emulator in the same 360 x 560 box; its recording is `shots/ri-14/android-run.mp4`.
/// Only the host below is written for the run.
struct Ri14HostView: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            Color(white: 0.933).ignoresSafeArea()
            AnimationsScreenView()
                .frame(width: 360, height: 560, alignment: .topLeading)
                .background(Color.white)
                .clipped()
        }
    }
}

extension Feature {
    static let ri14ComposeAnimations = Feature(
        id: "ri-14",
        title: "Compose animations, converted",
        ticket: "remaining-issues 28",
        summary: "A Compose screen of the animation shapes of Google's compose-samples (springs, a delayed tween read in a condition, a colour tween, an infinite pulse), converted by OneNative to SwiftUI. Numbers animate frame by frame (OneNativeMotion), so a value read in a condition animates too. Compare with the Android original's recording, shots/ri-14/android-run.mp4 in the demo repository.",
        steps: [
            Step(id: "A1 · The pulse",
                 whatToDo: "Open the screen and watch the two squares at the bottom for a few seconds.",
                 whatYouShouldSee: "The black square fades between light and full black and back, 1 s each way, evenly (linear), without stopping, as in the Android recording. The blue square stays blue."),
            Step(id: "A2 · Two springs",
                 whatToDo: "Tap \"1. Tap to expand\". Wait two seconds, then tap it again.",
                 whatYouShouldSee: "The green bar grows from the left to 300 pt quickly and without bouncing (Compose's default spring: no overshoot). At the same time the cyan box grows to 160 pt more slowly and overshoots, bouncing once or twice before it settles (the medium-bouncy, low-stiffness spring). The second tap reverses both the same way. Everything below moves with the cyan box."),
            Step(id: "A3 · A change in mid-flight",
                 whatToDo: "Tap \"1. Tap to expand\" twice quickly (about a quarter of a second apart).",
                 whatYouShouldSee: "The bar and the box turn round smoothly where they are and go back, with no jump: the motion restarts from its current size and speed, as Compose's does."),
            Step(id: "A4 · A value read in a condition",
                 whatToDo: "Tap \"2. Tap to show / hide\". Then tap it again.",
                 whatYouShouldSee: "After a short pause (0.2 s) a yellow \"Sliding in\" label slides in from the right over 0.6 s, easing to a stop at the left. On the second tap it slides back out to the right and disappears only when it is all the way out (the screen shows it while its offset is below 200): it does not vanish at once."),
            Step(id: "A5 · A colour",
                 whatToDo: "Tap \"3. Tap to heat\". Then tap it again.",
                 whatYouShouldSee: "The blue square turns red over 0.8 s, and back. iOS's red and blue are its own shades, and the colour in between can differ slightly from Android's (SwiftUI blends in its own colour space)."),
            Step(id: "A6 · Side by side",
                 whatToDo: "Play shots/ri-14/android-run.mp4 (the Android original: expand, show, heat, a quick double tap on expand, hide, cool) and do the same taps on the iPhone.",
                 whatYouShouldSee: "The same motions: speeds, the cyan box's bounce, the label's delay and slide, the colour fade. Fonts and the shades of the named colours differ; the motion should not."),
            Step(id: "A7 · Settled screen",
                 whatToDo: "After all taps, leave the screen for ten seconds, then tap \"1. Tap to expand\" again.",
                 whatYouShouldSee: "Nothing jumps when the animations settle; the next tap animates as before (the timeline of the springs pauses when they settle and starts again on a change)."),
        ],
        entries: [
            Entry(id: "screen", title: "Start the converted animations") { AnyView(Ri14HostView()) },
        ]
    )
}
