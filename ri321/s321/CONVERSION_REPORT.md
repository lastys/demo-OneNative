# OneNative Conversion Report

Target platform: **Android**
Screens converted: **3**
Screens found but not yet supported: **1**

## Found but not yet supported

OneNative saw these files and recognized what they are, but doesn't translate them yet — nothing was generated for them (they were not silently skipped; see `LOW_CONFIDENCE_CASES.md`, item H8, for the roadmap):

- `App/DetailView.swift` (**DetailWrap**) — UIViewControllerRepresentable not converted: `DetailWrap` hands what happens in its controller back through a coordinator (`makeCoordinator`), and the converted screen has no delegate to call

## DetailView  _(from `App/DetailView.swift`)_

Generated: `DetailViewScreen.kt`

- **[Low]** DetailWrap composable — Not in OneNative's component catalog — copied through as-is.

## DetailController  _(from `App/DetailController.swift`)_

Generated: `DetailController.kt`

- **[Medium]** DetailControllerDelegate: protocol → interface — `DetailControllerDelegate` (from App/DetailController.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.

## DetailController  _(from `App/DetailController.swift`)_

Generated: `DetailControllerScreen.kt`

- **[Medium]** DetailController: safe area — Constraints to the safe area add the window's system bar and display cutout insets (`WindowInsets.systemBars.union(WindowInsets.displayCutout)`, UIKit's safe area; not the gesture areas) of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.
- **[Low]** DetailController: UILabel 'label' — No `.text` assignment was found for this view — rendered with empty text.
- **[Low]** DetailController: `picked` not translated — `picked` is a `TODO` stub with its Swift in a comment: using its control shows "Not translated yet" and does nothing (ADR 0036). Why: `delegate?.detailController(...)`: no controller of the storyboard sets this controller's delegate to itself (`let x = segue.destination as! Class` or `let x = Class()`, then `x.delegate = self`), so the result has no receiver; only the screens of a storyboard app are linked this way
- **[Low]** DetailController: `cancelled` not translated — `cancelled` is a `TODO` stub with its Swift in a comment: using its control shows "Not translated yet" and does nothing (ADR 0036). Why: `delegate?.detailControllerDidCancel(...)`: no controller of the storyboard sets this controller's delegate to itself (`let x = segue.destination as! Class` or `let x = Class()`, then `x.delegate = self`), so the result has no receiver; only the screens of a storyboard app are linked this way
- **[Medium]** DetailController: views built in code — The controller's views, constraints and actions were read from its Swift (its properties, `viewDidLoad` and the functions it calls, and its base classes in the project) and written as a Compose `ConstraintLayout`. Swift that is not translated is a `TODO` stub.

