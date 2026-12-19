# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **6**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** ConstraintExample2Activity -> WindowGroup(id: "constraintExample2") — The secondary Activity `ConstraintExample2Activity` was declared as the App scene `WindowGroup(id: "constraintExample2")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.
- **[Low]** ConstraintExample3Activity -> WindowGroup(id: "constraintExample3") — The secondary Activity `ConstraintExample3Activity` was declared as the App scene `WindowGroup(id: "constraintExample3")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.
- **[Low]** ConstraintExample5Activity -> WindowGroup(id: "constraintExample5") — The secondary Activity `ConstraintExample5Activity` was declared as the App scene `WindowGroup(id: "constraintExample5")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.
- **[Low]** ConstraintExampleX1Activity -> WindowGroup(id: "constraintExampleX1") — The secondary Activity `ConstraintExampleX1Activity` was declared as the App scene `WindowGroup(id: "constraintExampleX1")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.
- **[Low]** ConstraintsetExampleMainActivity -> WindowGroup(id: "constraintsetExampleMain") — The secondary Activity `ConstraintsetExampleMainActivity` was declared as the App scene `WindowGroup(id: "constraintsetExampleMain")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- The source declares `minSdk = 21`, which maps to iOS 8 by release year; `IPHONEOS_DEPLOYMENT_TARGET` stays at the 16.0 default.
- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## ConstraintExample2  _(from `app/src/main/res/layout/constraint_example_2.xml`)_

Generated: `ConstraintExample2ViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of ConstraintExample2 — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Start/End constraints are leading/trailing anchors and Left/Right ones left/right anchors; a margin Android resolves by the layout direction (marginStart/marginEnd) is chosen at run time from the view's direction (remaining-issues 47). Verify the layout visually. Lifecycle callbacks (onCreate) are not translated on this Auto Layout path (ticket 24 translates them on the SwiftUI path only).

## ConstraintExample3  _(from `app/src/main/res/layout/constraint_example_3.xml`)_

Generated: `ConstraintExample3ViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of ConstraintExample3 — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Start/End constraints are leading/trailing anchors and Left/Right ones left/right anchors; a margin Android resolves by the layout direction (marginStart/marginEnd) is chosen at run time from the view's direction (remaining-issues 47). Verify the layout visually. Lifecycle callbacks (onCreate) are not translated on this Auto Layout path (ticket 24 translates them on the SwiftUI path only).

## ConstraintExample5  _(from `app/src/main/res/layout/constraint_example_5.xml`)_

Generated: `ConstraintExample5ViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of ConstraintExample5 — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Start/End constraints are leading/trailing anchors and Left/Right ones left/right anchors; a margin Android resolves by the layout direction (marginStart/marginEnd) is chosen at run time from the view's direction (remaining-issues 47). Verify the layout visually. Lifecycle callbacks (onCreate) are not translated on this Auto Layout path (ticket 24 translates them on the SwiftUI path only).

## ConstraintExampleX1  _(from `app/src/main/res/layout/constraint_example_x1.xml`)_

Generated: `ConstraintExampleX1ViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of ConstraintExampleX1 — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Start/End constraints are leading/trailing anchors and Left/Right ones left/right anchors; a margin Android resolves by the layout direction (marginStart/marginEnd) is chosen at run time from the view's direction (remaining-issues 47). Verify the layout visually. Lifecycle callbacks (onCreate) are not translated on this Auto Layout path (ticket 24 translates them on the SwiftUI path only).

## ConstraintsetExampleMain  _(from `app/src/main/res/layout/constraintset_example_main.xml`)_

Generated: `ConstraintsetExampleMainViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of ConstraintsetExampleMain — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Start/End constraints are leading/trailing anchors and Left/Right ones left/right anchors; a margin Android resolves by the layout direction (marginStart/marginEnd) is chosen at run time from the view's direction (remaining-issues 47). Verify the layout visually. Lifecycle callbacks (onCreate) are not translated on this Auto Layout path (ticket 24 translates them on the SwiftUI path only).

## RatioCases  _(from `app/src/main/res/layout/ratio_cases.xml`)_

Generated: `RatioCasesViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of RatioCases — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Start/End constraints are leading/trailing anchors and Left/Right ones left/right anchors; a margin Android resolves by the layout direction (marginStart/marginEnd) is chosen at run time from the view's direction (remaining-issues 47). Verify the layout visually. Lifecycle callbacks (onCreate) are not translated on this Auto Layout path (ticket 24 translates them on the SwiftUI path only).

