# OneNative Conversion Report

Target platform: **Android**
Screens converted: **10**
Of these, **2** have a screen the app can open; the other **8** are model, helper or controller-class files whose UI was not translated.
Screens found but not yet supported: **1**

## Found but not yet supported

OneNative saw these files and recognized what they are, but doesn't translate them yet — nothing was generated for them (they were not silently skipped; see `LOW_CONFIDENCE_CASES.md`, item H8, for the roadmap):

- `App/SceneDelegate.swift` (**SceneDelegate**) — SceneDelegate — OneNative doesn't translate scene-connect/foreground/background lifecycle events yet (scene(_:willConnectTo:...), sceneDidBecomeActive, etc.). See LOW_CONFIDENCE_CASES.md, item J1, for the roadmap.

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** Declined: IBAction — 4 use(s) of IBAction, a non-goal (docs/known-non-goals.md), were NOT translated: `App/Controllers.swift:46`, `App/Controllers.swift:51`, `App/Controllers.swift:56`, `App/Controllers.swift:72`.
- **[Low]** Declined: IBOutlet — 4 use(s) of IBOutlet, a non-goal (docs/known-non-goals.md), were NOT translated: `App/Controllers.swift:16`, `App/Controllers.swift:17`, `App/Controllers.swift:18`, `App/Controllers.swift:63`.

## Controllers  _(from `App/Controllers.swift`)_

Generated: `Controllers.kt`

- **[Low]** Declaration not translated — `extension Storyboarded where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** DetailViewController: class → class — `DetailViewController` (from App/Controllers.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** HomeViewController: class → class — `HomeViewController` (from App/Controllers.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Start screen — The first screen could not be read from `rootViewController = navigationController`; no screen was converted, so the app starts on a placeholder.

## MainCoordinator  _(from `App/MainCoordinator.swift`)_

Generated: `MainCoordinator.kt`

- **[Medium]** Coordinator: protocol → interface — `Coordinator` (from App/MainCoordinator.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** MainCoordinator: class → class — `MainCoordinator` (from App/MainCoordinator.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## SceneDelegate  _(from `App/SceneDelegate.swift`)_

Generated: `SceneDelegate.kt`

- **[Medium]** SceneDelegate: class → class — `SceneDelegate` (from App/SceneDelegate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** AppDelegate: class → class — `AppDelegate` (from App/SceneDelegate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## HomeViewController  _(from `App/Main.storyboard`)_

Generated: `HomeViewControllerScreen.kt`

- **[Medium]** HomeViewController: safe area — Constraints to the safe area add the window's system bar and display cutout insets (`WindowInsets.systemBars.union(WindowInsets.displayCutout)`, UIKit's safe area; not the gesture areas) of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.
- **[Medium]** HomeViewController: lifecycle — viewDidLoad: its body is not translated (`stopField.addTarget(self, action: #selector(stopDone), for: .editingDi...` is outside the translated handler statements (text and switch state, locals, if/else); `goField.addTarget(self, action: #selector(goDone), for: .editingDidEnd...` is outside the translated handler statements (text and switch state, locals, if/else); `show()` is outside the translated handler statements (text and switch state, locals, if/else)).
- **[Medium]** Storyboard Main: scene HomeViewController — Main.storyboard names no initial view controller, so it is a library of scenes that the app's code instantiates by storyboard identifier. This scene is joined to no other by a segue, so it is a screen of its own; where the Swift code shows it, call this composable.

## DetailViewController  _(from `App/Main.storyboard`)_

Generated: `DetailViewControllerScreen.kt`

- **[Medium]** DetailViewController: safe area — Constraints to the safe area add the window's system bar and display cutout insets (`WindowInsets.systemBars.union(WindowInsets.displayCutout)`, UIKit's safe area; not the gesture areas) of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.
- **[Medium]** DetailViewController: lifecycle — viewDidLoad: its body is not translated (`title = "Detail"` is outside the translated handler statements (text and switch state, locals, if/else); the expression `taps` is not a literal, a local or a view's text/isOn).
- **[Medium]** Storyboard Main: scene DetailViewController — Main.storyboard names no initial view controller, so it is a library of scenes that the app's code instantiates by storyboard identifier. This scene is joined to no other by a segue, so it is a screen of its own; where the Swift code shows it, call this composable.

## OneNativeNavigation  _(from ``)_

Generated: `OneNativeNavigation.kt`

- **[Medium]** OneNativeNavigation.kt — The coordinators' `UINavigationController`, `UIWindow` and controllers are objects of this file, and the app's NavHost follows them: a push, a presentation, a dismissal and a change of the root are routes. UIKit's own transitions are the NavHost's fade.

## OneNativeOutlets  _(from ``)_

Generated: `OneNativeOutlets.kt`

- **[Medium]** OneNativeOutlets.kt — The outlets of a controller whose own code runs behind its screen: the views the code sets, which the screen shows, and RxCocoa's sources and sinks on them. A table's row is the storyboard's cell over the outlets of its own class, or else the text of its cell.

## OneNativeTables  _(from ``)_

Generated: `OneNativeTables.kt`

- **[Medium]** OneNativeTables.kt — `UITableView` and `UICollectionView` with a data source and a delegate, and the flow layout. The rows are the views the app's cells build. Editing, moving and swiping rows, and headers that stay at the top, are not carried.

## OneNativeHardwareEnter  _(from ``)_

Generated: `OneNativeHardwareEnter.kt`

- **[Medium]** A hardware Enter in a text field -> OneNativeHardwareEnter — A text field whose Return or Search runs code, a field of a live controller, and a one-line field whose return key is Next take a hardware keyboard's Enter themselves and run that code (or move the focus on) once, as the key is let go, so that the rest of the key does not press the next control.

## OneNativeAppContext  _(from ``)_

Generated: `OneNativeAppContext.kt`

- **[Medium]** Application context — Code that reaches an app-wide service without a context in Swift (a SwiftData container) reads the application's context from `OneNativeAppContext`, set first by the generated Application class.

