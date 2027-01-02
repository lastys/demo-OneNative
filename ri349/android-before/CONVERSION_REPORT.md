# OneNative Conversion Report

Target platform: **Android**
Screens converted: **1**
Screens found but not yet supported: **1**

## Found but not yet supported

OneNative saw these files and recognized what they are, but doesn't translate them yet — nothing was generated for them (they were not silently skipped; see `LOW_CONFIDENCE_CASES.md`, item H8, for the roadmap):

- `App/AppDelegate.swift` (**AppDelegate**) — AppDelegate — OneNative doesn't translate app-launch/foreground/background lifecycle events yet (didFinishLaunchingWithOptions, applicationDidBecomeActive, etc.). See LOW_CONFIDENCE_CASES.md, item J1, for the roadmap.

## FormViewController  _(from `App/Main.storyboard`)_

Generated: `FormViewControllerScreen.kt`

- **[Medium]** FormViewController: safe area — Constraints to the safe area add the window's system bar and display cutout insets (`WindowInsets.systemBars.union(WindowInsets.displayCutout)`, UIKit's safe area; not the gesture areas) of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.

