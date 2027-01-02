# OneNative Conversion Report

Target platform: **Android**
Screens converted: **2**
Of these, **1** have a screen the app can open; the other **1** are model, helper or controller-class files whose UI was not translated.
Screens found but not yet supported: **1**

## Found but not yet supported

OneNative saw these files and recognized what they are, but doesn't translate them yet — nothing was generated for them (they were not silently skipped; see `LOW_CONFIDENCE_CASES.md`, item H8, for the roadmap):

- `App/AppDelegate.swift` (**AppDelegate**) — AppDelegate — OneNative doesn't translate app-launch/foreground/background lifecycle events yet (didFinishLaunchingWithOptions, applicationDidBecomeActive, etc.). See LOW_CONFIDENCE_CASES.md, item J1, for the roadmap.

## FormViewController  _(from `App/Main.storyboard`)_

Generated: `FormViewControllerScreen.kt`

- **[Medium]** FormViewController: safe area — Constraints to the safe area add the window's system bar and display cutout insets (`WindowInsets.systemBars.union(WindowInsets.displayCutout)`, UIKit's safe area; not the gesture areas) of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.

## OneNativeHardwareEnter  _(from ``)_

Generated: `OneNativeHardwareEnter.kt`

- **[Medium]** A hardware Enter in a text field -> OneNativeHardwareEnter — A text field whose Return or Search runs code, a field of a live controller, and a one-line field whose return key is Next take a hardware keyboard's Enter themselves and run that code (or move the focus on) once, as the key is let go, so that the rest of the key does not press the next control.

