# OneNative Conversion Report

Target platform: **Android**
Screens converted: **2**
Of these, **1** have a screen the app can open; the other **1** are model, helper or controller-class files whose UI was not translated.
Screens found but not yet supported: **1**

## Found but not yet supported

OneNative saw these files and recognized what they are, but doesn't translate them yet — nothing was generated for them (they were not silently skipped; see `LOW_CONFIDENCE_CASES.md`, item H8, for the roadmap):

- `SceneDelegate.swift` (**SceneDelegate**) — SceneDelegate — OneNative doesn't translate scene-connect/foreground/background lifecycle events yet (scene(_:willConnectTo:...), sceneDidBecomeActive, etc.). See LOW_CONFIDENCE_CASES.md, item J1, for the roadmap.

## UIColor+Pictures  _(from `UIColor+Pictures.swift`)_

Generated: `UIColorPictures.kt`

- **[Medium]** UIColor: extension → extension members — `UIColor` (from UIColor+Pictures.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## PicturesViewController  _(from `PicturesViewController.swift`)_

Generated: `PicturesViewControllerScreen.kt`

- **[Medium]** PicturesViewController: safe area — Constraints to the safe area's top and bottom edges use the Scaffold's content padding (below the top bar, above the system bars), so they add no further inset; only the leading / trailing sides add the window's safe-content inset.
- **[Medium]** PicturesViewController: UIImageView 'filled' picture — Shows the picture a handler draws in code (`filledPicture`, a `UIImage` of the support library drawn by the app's own translated extension member) with the content mode scaleToFill as `ContentScale.FillBounds`. It appears once the handler has run (after the first frame, for `viewDidLoad`).
- **[Medium]** PicturesViewController: UIImageView 'centered' picture — Shows the picture a handler draws in code (`centeredPicture`, a `UIImage` of the support library drawn by the app's own translated extension member) with the content mode center as `ContentScale.None`. It appears once the handler has run (after the first frame, for `viewDidLoad`).
- **[Medium]** PicturesViewController: UIImageView 'fitted' picture — Shows the picture a handler draws in code (`fittedPicture`, a `UIImage` of the support library drawn by the app's own translated extension member) with the content mode scaleAspectFit as `ContentScale.Fit`. It appears once the handler has run (after the first frame, for `viewDidLoad`).
- **[Medium]** PicturesViewController: UIImageView 'topLeft' picture — Shows the picture a handler draws in code (`topLeftPicture`, a `UIImage` of the support library drawn by the app's own translated extension member) with the content mode topLeft as `ContentScale.None`. It appears once the handler has run (after the first frame, for `viewDidLoad`).
- **[Medium]** PicturesViewController: UIButton 'backgroundButton' — The button `backgroundButton` has an exact height of 44dp, below Material's 48dp minimum touch target; it keeps that size, as on iOS, so its touch target is smaller than Android's guideline.
- **[Medium]** PicturesViewController: lifecycle — `backgroundButton.setBackgroundImage` is not carried: the view keeps its Android look.
- **[Medium]** PicturesViewController: views built in code — The controller's views, constraints and actions were read from its Swift (its properties, `viewDidLoad` and the functions it calls, and its base classes in the project) and written as a Compose `ConstraintLayout`. Swift that is not translated is a `TODO` stub.

