# OneNative Conversion Report

Target platform: **Android**
Screens converted: **12**
Of these, **4** have a screen the app can open; the other **8** are model, helper or controller-class files whose UI was not translated.
Screens found but not yet supported: **1**

## Found but not yet supported

OneNative saw these files and recognized what they are, but doesn't translate them yet — nothing was generated for them (they were not silently skipped; see `LOW_CONFIDENCE_CASES.md`, item H8, for the roadmap):

- `SceneDelegate.swift` (**SceneDelegate**) — SceneDelegate — OneNative doesn't translate scene-connect/foreground/background lifecycle events yet (scene(_:willConnectTo:...), sceneDidBecomeActive, etc.). See LOW_CONFIDENCE_CASES.md, item J1, for the roadmap.

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[High]** UIUserInterfaceStyle — The Info.plist keeps the app light (`UIUserInterfaceStyle` = Light): the theme, the window, the system colours, the asset catalog's colours and the icons of the system bars are those of the light appearance whatever the device's. A picture with a dark variant (`drawable-night`) still follows the device.
- **[Low]** Declined: IBAction — 7 use(s) of IBAction, a non-goal (docs/known-non-goals.md), were NOT translated: `Controllers.swift:27`, `Controllers.swift:32`, `Controllers.swift:36`, `Controllers.swift:40`, `Controllers.swift:56`, `Controllers.swift:64`, `Controllers.swift:77`.
- **[Low]** Declined: IBOutlet — 2 use(s) of IBOutlet, a non-goal (docs/known-non-goals.md), were NOT translated: `Controllers.swift:16`, `Controllers.swift:46`.

## Controllers  _(from `Controllers.swift`)_

Generated: `Controllers.kt`

- **[Low]** Declaration not translated — `extension Storyboarded where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** HelpViewController: class → class — `HelpViewController` (from Controllers.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** FixedViewController: class → class — `FixedViewController` (from Controllers.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** DetailViewController: class → class — `DetailViewController` (from Controllers.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** HomeViewController: class → class — `HomeViewController` (from Controllers.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Start screen — The first screen could not be read from `rootViewController = navigationController`; no screen was converted, so the app starts on a placeholder.

## FlowCoordinator  _(from `FlowCoordinator.swift`)_

Generated: `FlowCoordinator.kt`

- **[Medium]** FlowCoordinator: class → class — `FlowCoordinator` (from FlowCoordinator.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## MainCoordinator  _(from `MainCoordinator.swift`)_

Generated: `MainCoordinator.kt`

- **[Medium]** Coordinator: protocol → interface — `Coordinator` (from MainCoordinator.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** MainCoordinator: class → class — `MainCoordinator` (from MainCoordinator.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## SceneDelegate  _(from `SceneDelegate.swift`)_

Generated: `SceneDelegate.kt`

- **[Medium]** SceneDelegate: class → class — `SceneDelegate` (from SceneDelegate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** AppDelegate: class → class — `AppDelegate` (from SceneDelegate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## HomeViewController  _(from `Main.storyboard`)_

Generated: `HomeViewControllerScreen.kt`

- **[Medium]** HomeViewController: safe area — Constraints to the safe area add the window's system bar and display cutout insets (`WindowInsets.systemBars.union(WindowInsets.displayCutout)`, UIKit's safe area; not the gesture areas) of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.
- **[Medium]** HomeViewController: lifecycle — viewDidLoad: its body is not translated (the expression `count` is not a literal, a local or a view's text/isOn).
- **[Medium]** Storyboard Main: scene HomeViewController — Main.storyboard names no initial view controller, so it is a library of scenes that the app's code instantiates by storyboard identifier. This scene is joined to no other by a segue, so it is a screen of its own; where the Swift code shows it, call this composable.

## DetailViewController  _(from `Main.storyboard`)_

Generated: `DetailViewControllerScreen.kt`

- **[Medium]** DetailViewController: safe area — Constraints to the safe area add the window's system bar and display cutout insets (`WindowInsets.systemBars.union(WindowInsets.displayCutout)`, UIKit's safe area; not the gesture areas) of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.
- **[Medium]** DetailViewController: lifecycle — viewDidLoad: its body is not translated (`title = "Detail"` is outside the translated handler statements (text and switch state, locals, if/else); the expression `count` is not a literal, a local or a view's text/isOn).
- **[Medium]** Storyboard Main: scene DetailViewController — Main.storyboard names no initial view controller, so it is a library of scenes that the app's code instantiates by storyboard identifier. This scene is joined to no other by a segue, so it is a screen of its own; where the Swift code shows it, call this composable.

## HelpViewController  _(from `Main.storyboard`)_

Generated: `HelpViewControllerScreen.kt`

- **[Medium]** HelpViewController: safe area — Constraints to the safe area add the window's system bar and display cutout insets (`WindowInsets.systemBars.union(WindowInsets.displayCutout)`, UIKit's safe area; not the gesture areas) of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.
- **[Medium]** Storyboard Main: scene HelpViewController — Main.storyboard names no initial view controller, so it is a library of scenes that the app's code instantiates by storyboard identifier. This scene is joined to no other by a segue, so it is a screen of its own; where the Swift code shows it, call this composable.

## FixedViewController  _(from `Main.storyboard`)_

Generated: `FixedViewControllerScreen.kt`

- **[Medium]** FixedViewController: safe area — Constraints to the safe area add the window's system bar and display cutout insets (`WindowInsets.systemBars.union(WindowInsets.displayCutout)`, UIKit's safe area; not the gesture areas) of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.
- **[Medium]** FixedViewController: lifecycle — viewDidLoad: its body is not translated (`title = "Fixed colours"` is outside the translated handler statements (text and switch state, locals, if/else)).
- **[Medium]** Storyboard Main: scene FixedViewController — Main.storyboard names no initial view controller, so it is a library of scenes that the app's code instantiates by storyboard identifier. This scene is joined to no other by a segue, so it is a screen of its own; where the Swift code shows it, call this composable.

## OneNativeNavigation  _(from ``)_

Generated: `OneNativeNavigation.kt`

- **[Medium]** OneNativeNavigation.kt — The coordinators' `UINavigationController`, `UIWindow` and controllers are objects of this file, and the app's NavHost follows them: a push, a presentation, a dismissal and a change of the root are routes. UIKit's own transitions are the NavHost's fade.

## OneNativeOutlets  _(from ``)_

Generated: `OneNativeOutlets.kt`

- **[Medium]** OneNativeOutlets.kt — The outlets of a controller whose own code runs behind its screen: the views the code sets, which the screen shows, and RxCocoa's sources and sinks on them. A table's row is the text of its cell; a cell class of the project is not drawn.

## OneNativeTables  _(from ``)_

Generated: `OneNativeTables.kt`

- **[Medium]** OneNativeTables.kt — `UITableView` and `UICollectionView` with a data source and a delegate, and the flow layout. The rows are the views the app's cells build. Editing, moving and swiping rows, and headers that stay at the top, are not carried.

## OneNativeAppContext  _(from ``)_

Generated: `OneNativeAppContext.kt`

- **[Medium]** Application context — Code that reaches an app-wide service without a context in Swift (a SwiftData container) reads the application's context from `OneNativeAppContext`, set first by the generated Application class.

