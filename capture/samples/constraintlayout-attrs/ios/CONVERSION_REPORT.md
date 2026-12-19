# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **3**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** ConstraintExample1Activity -> WindowGroup(id: "constraintExample1") — The secondary Activity `ConstraintExample1Activity` was declared as the App scene `WindowGroup(id: "constraintExample1")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.
- **[Low]** ConstraintExample6Activity -> WindowGroup(id: "constraintExample6") — The secondary Activity `ConstraintExample6Activity` was declared as the App scene `WindowGroup(id: "constraintExample6")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- The source declares `minSdk = 21`, which maps to iOS 8 by release year; `IPHONEOS_DEPLOYMENT_TARGET` stays at the 16.0 default.
- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## ConstraintExample1  _(from `app/src/main/res/layout/constraint_example_1.xml`)_

Generated: `ConstraintExample1ViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of ConstraintExample1 — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Start/End constraints are leading/trailing anchors and Left/Right ones left/right anchors; a margin Android resolves by the layout direction (marginStart/marginEnd) is chosen at run time from the view's direction (remaining-issues 47). Verify the layout visually. Lifecycle callbacks (onCreate) are not translated on this Auto Layout path (ticket 24 translates them on the SwiftUI path only).

## ConstraintExample6  _(from `app/src/main/res/layout/constraint_example_6.xml`)_

Generated: `ConstraintExample6ViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of ConstraintExample6 — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Start/End constraints are leading/trailing anchors and Left/Right ones left/right anchors; a margin Android resolves by the layout direction (marginStart/marginEnd) is chosen at run time from the view's direction (remaining-issues 47). Verify the layout visually. Lifecycle callbacks (onCreate) are not translated on this Auto Layout path (ticket 24 translates them on the SwiftUI path only).

## ViewAttributes  _(from `app/src/main/res/layout/view_attributes.xml`)_

Generated: `ViewAttributesViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of ViewAttributes — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Start/End constraints are leading/trailing anchors and Left/Right ones left/right anchors; a margin Android resolves by the layout direction (marginStart/marginEnd) is chosen at run time from the view's direction (remaining-issues 47). Verify the layout visually. Lifecycle callbacks (onCreate) are not translated on this Auto Layout path (ticket 24 translates them on the SwiftUI path only).

