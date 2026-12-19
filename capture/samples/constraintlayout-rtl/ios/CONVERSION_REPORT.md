# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **2**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** ConstraintExample3Activity -> WindowGroup(id: "constraintExample3") — The secondary Activity `ConstraintExample3Activity` was declared as the App scene `WindowGroup(id: "constraintExample3")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- The source declares `minSdk = 21`, which maps to iOS 8 by release year; `IPHONEOS_DEPLOYMENT_TARGET` stays at the 16.0 default.
- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## ConstraintExample3  _(from `app/src/main/res/layout/constraint_example_3.xml`)_

Generated: `ConstraintExample3ViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of ConstraintExample3 — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Start/End constraints are leading/trailing anchors and Left/Right ones left/right anchors; a margin Android resolves by the layout direction (marginStart/marginEnd) is chosen at run time from the view's direction (remaining-issues 47). Verify the layout visually. Lifecycle callbacks (onCreate) are not translated on this Auto Layout path (ticket 24 translates them on the SwiftUI path only).

## RtlMargins  _(from `app/src/main/res/layout/rtl_margins.xml`)_

Generated: `RtlMarginsViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of RtlMargins — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Start/End constraints are leading/trailing anchors and Left/Right ones left/right anchors; a margin Android resolves by the layout direction (marginStart/marginEnd) is chosen at run time from the view's direction (remaining-issues 47). Verify the layout visually. Lifecycle callbacks (onCreate) are not translated on this Auto Layout path (ticket 24 translates them on the SwiftUI path only).

