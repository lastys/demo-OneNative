# recipes-round-trip

A small made-up SwiftUI app, converted to Android and back by OneNative (its remaining-issues 266 and 291).

- `original/`: the SwiftUI source.
- `android/`: OneNative's Compose output for it. By hand: `CaptureActivities.kt` and its two manifest entries, so that the capture can open each screen.
- `ios/`: OneNative's SwiftUI output for `android/`, made before those were added, with `--ui-capture`. By hand: the test `testTaps`, which taps through the app.
