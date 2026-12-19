# Canvas units (ri-52)

OneNative remaining-issues 52: UIKit's `draw(_:)` and SwiftUI's `Canvas` draw in points, a Compose `DrawScope` in pixels. This sample shows three
drawings on an iPhone simulator (3x) and an Android emulator set to density 3, each in a 200 x 120 grey frame:

| Frame | iOS | Android |
|---|---|---|
| 1 | `BadgeView`, the original UIKit view | `BadgeViewCanvas`, OneNative's output for it |
| 2 | `SwiftCanvasView`, the original SwiftUI Canvas | `SwiftCanvasViewScreen`, OneNative's output for it |
| 3 | `ComposeCanvasScreenView`, OneNative's output for it | `ComposeCanvasScreen` (`ComposeCanvas.kt`), the original Compose Canvas |

The files under `ios/Sources` other than `CanvasUnitsApp.swift`, and under `android/app/src/main/java/com/onenative/canvasunits/screens`, are
OneNative's output (only the package line changed); `CanvasUnitsApp.swift` and `MainActivity.kt` are the harness. The Android run also taps the
converted UIKit view at (150, 60) dp: its touch moves the blue dot there, as `touchesBegan` does on the iPhone.
