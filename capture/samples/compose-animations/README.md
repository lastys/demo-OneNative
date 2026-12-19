# ri-53: Compose animations, Android original and OneNative's SwiftUI

OneNative remaining-issues 53 lists four animation shapes from ticket 28's notes that were converted and type-checked but never run against the Android originals:

| Colour | Shape | Where it comes from | Kotlin |
|---|---|---|---|
| red | a `Transition` handed to a child | JetLagged's `SleepRoundedBar(sleepData, transition)` | `GrowingBar(transition)`: height 20 to 140 dp over 1 s, linear |
| green | `Animatable` with `animateTo` | Jetchat's `focusScale` | `ScalingBox`: a 40 dp box scaled 1 to 3 over 1 s, linear |
| blue | keyframes in an infinite transition | Jetcaster TV's loading indicator | `SpinningBar`: 0 to 90 degrees (0.5 s), 135 (1.5 s), 180 (2 s), repeated |
| magenta | an infinite value per item of a loop | JetLagged's bubbles | `Bubbles(3)`: boxes going down 0 to 130 dp and back over 1, 1.5 and 2 s |

`android/` is the original (Compose). `ios/Sources` is OneNative's SwiftUI for it, untouched (`ios/CONVERSION_REPORT.md` is its report). Everything starts 1.5 s after
launch. Each animated modifier is on a box of its own around the coloured one, so the order of modifiers in a chain (remaining-issues 52, a separate ticket)
does not change what is measured here.

The workflow `ri53-animations-capture.yml` records each app from launch (emulator at density 3 with its animation scales at 1, iPhone simulator at 3x) and
`analyze.py` measures every frame at 30 fps: the red bar's height, the green box's side, the blue bar's angle (folded into 0 to 90, from its bounding box)
and each bubble's distance from its top. It prints the largest difference from what the Kotlin specifies.

`jetnews-ios/` is OneNative's Swift for the current JetNews (compose-samples 924e1b5, Apache License 2.0, see its NOTICE.md); the workflow builds it with Xcode
for the simulator and launches it.
