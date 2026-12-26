# recipes-round-trip

A small made-up SwiftUI app, converted to Android and back by OneNative (its remaining-issues 266, 291, 292 and 293).

- `original/`: the SwiftUI source.
- `android/`: OneNative's Compose output for it. By hand: `CaptureActivities.kt` and its three manifest entries, so that the capture can open each screen.
- `ios/`: OneNative's SwiftUI output for `android/`, made before those were added, with `--ui-capture`. By hand: the test `testTaps`, which taps through the app.
