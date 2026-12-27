# OneNative Conversion Report

Target platform: **Android**
Screens converted: **5**
Screens found but not yet supported: **1**

## Found but not yet supported

OneNative saw these files and recognized what they are, but doesn't translate them yet — nothing was generated for them (they were not silently skipped; see `LOW_CONFIDENCE_CASES.md`, item H8, for the roadmap):

- `App/OtherView.swift` (**Refused**) — UIViewControllerRepresentable not converted: `Refused.makeUIViewController`: `controller.view.alpha = 0.5` is not translated (a plain controller's background colour, and a value of the wrapper set on a property of a converted controller, are)

## DetailView  _(from `App/DetailView.swift`)_

Generated: `DetailViewScreen.kt`

- **[Medium]** DetailWrap -> DetailWrapScreen call — `DetailWrap(...)` calls another View in this project that itself got generated as `DetailWrapScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DetailWrapScreen`'s own parameters were generated).

## OtherView  _(from `App/OtherView.swift`)_

Generated: `OtherViewScreen.kt`

- **[Low]** Refused not converted — `Refused` wraps a UIKit view or view controller that was not converted (see "Found but not yet supported"): it is an empty `Box` here, which shows nothing.

## DetailController  _(from `App/DetailController.swift`)_

Generated: `DetailController.kt`

- **[Medium]** DetailControllerDelegate: protocol → interface — `DetailControllerDelegate` (from App/DetailController.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`. Also: `detailController` leaves out `controller: DetailController`: that view controller is a screen here, which is no value that can be handed over; `detailControllerDidCancel` leaves out `controller: DetailController`: that view controller is a screen here, which is no value that can be handed over.

## DetailController  _(from `App/DetailController.swift`)_

Generated: `DetailControllerScreen.kt`

- **[Medium]** DetailController: safe area — Constraints to the safe area add the window's system bar and display cutout insets (`WindowInsets.systemBars.union(WindowInsets.displayCutout)`, UIKit's safe area; not the gesture areas) of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.
- **[Low]** DetailController: UILabel 'label' — No `.text` assignment was found for this view — rendered with empty text.
- **[Medium]** DetailController: views built in code — The controller's views, constraints and actions were read from its Swift (its properties, `viewDidLoad` and the functions it calls, and its base classes in the project) and written as a Compose `ConstraintLayout`. Swift that is not translated is a `TODO` stub.

## DetailWrapScreen  _(from `App/DetailView.swift`)_

Generated: `DetailWrapScreen.kt`

- **[Medium]** DetailWrapScreen: UIViewControllerRepresentable — `DetailWrap` wraps the view controller `DetailController`, so `DetailWrapScreen` shows its converted screen `DetailControllerScreen` with `name`; a new value is there the next time the screen reads it. What the controller tells its delegate, the coordinator, is a callback of the screen: `onDetailControllerDidPick`, `onDetailControllerDidCancel`.

