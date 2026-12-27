# OneNative Conversion Report

Target platform: **Android**
Screens converted: **24**
Of these, **7** have a screen the app can open; the other **17** are model, helper or controller-class files whose UI was not translated.

## App lifecycle (AppDelegate/SceneDelegate)

Recognized `AppDelegate`/`SceneDelegate` app-launch and foreground/background events — merged into `Application.kt`/`MainActivity.kt` rather than a per-screen file (see `LOW_CONFIDENCE_CASES.md`, item J1):

- **[Low]** App lifecycle: Ri261AppDelegate.application(_:didFinishLaunchingWithOptions:) — Couldn't be translated and is a TODO(...) body with the Swift kept in a comment — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`).

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** Manifest permission INTERNET — `android.permission.INTERNET` was added because the source uses URLSession/Moya/Alamofire.

## Ri261PagesController  _(from `Ri261/Ri261PagesController.swift`)_

Generated: `Ri261PagesController.kt`

- **[Medium]** Ri261PagesController: class → class — `Ri261PagesController` (from Ri261/Ri261PagesController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** System API `JSONDecoder().decode(_:from:)` — Decodes through the generated Codable codecs. `keyDecodingStrategy` and `dateDecodingStrategy` are, but for `.custom` and a formatter made elsewhere; a type without a codec fails at runtime as Swift's `decode` does.

## Ri261CounterController  _(from `Ri261/Ri261CounterController.swift`)_

Generated: `Ri261CounterController.kt`

- **[Medium]** Ri261CounterController: class → class — `Ri261CounterController` (from Ri261/Ri261CounterController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Ri261DetailController  _(from `Ri261/Ri261DetailController.swift`)_

Generated: `Ri261DetailController.kt`

- **[Medium]** Ri261DetailController: class → class — `Ri261DetailController` (from Ri261/Ri261DetailController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Ri261FormController  _(from `Ri261/Ri261FormController.swift`)_

Generated: `Ri261FormController.kt`

- **[Medium]** Ri261FormController: class → class — `Ri261FormController` (from Ri261/Ri261FormController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `Ri261FormController` conforms to `UIImagePickerControllerDelegate` but declares no member named `imagePickerControllerDidCancel` — the generated `Ri261FormController : UIImagePickerControllerDelegate` won't compile until it does.

## Ri261GridController  _(from `Ri261/Ri261GridController.swift`)_

Generated: `Ri261GridController.kt`

- **[Low]** Ri261GridController: class → class — `Ri261GridController` (from Ri261/Ri261GridController.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func viewDidLoad (the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`); also not translatable as an expression tree: `super` - `super.viewDidLoad()`).
- **[Low]** Ri261GridController.dataSource declined — `Ri261GridController.dataSource` uses `UICollectionViewDiffableDataSource`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## Ri261MenuController  _(from `Ri261/Ri261MenuController.swift`)_

Generated: `Ri261MenuController.kt`

- **[Medium]** Ri261MenuController: class → class — `Ri261MenuController` (from Ri261/Ri261MenuController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Ri261SearchController  _(from `Ri261/Ri261SearchController.swift`)_

Generated: `Ri261SearchController.kt`

- **[Medium]** Ri261SearchController: class → class — `Ri261SearchController` (from Ri261/Ri261SearchController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `Ri261SearchController` conforms to `UITableViewDataSource` but declares no member named `numberOfSections`, `tableViewTitleForHeaderInSection`, `tableViewTitleForFooterInSection` — the generated `Ri261SearchController : UITableViewDataSource` won't compile until it does; `Ri261SearchController` conforms to `UITableViewDelegate` but declares no member named `tableViewHeightForRowAt`, `tableViewEstimatedHeightForRowAt`, `tableViewHeightForHeaderInSection`, `tableViewHeightForFooterInSection`, `tableViewViewForHeaderInSection`, `tableViewViewForFooterInSection`, `tableViewLeadingSwipeActionsConfigurationForRowAt`, `tableViewTrailingSwipeActionsConfigurationForRowAt` — the generated `Ri261SearchController : UITableViewDelegate` won't compile until it does.

## Ri261WelcomeController  _(from `Ri261/Ri261WelcomeController.swift`)_

Generated: `Ri261WelcomeController.kt`

- **[Medium]** Ri261WelcomeController: class → class — `Ri261WelcomeController` (from Ri261/Ri261WelcomeController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Ri261AppDelegate  _(from `Ri261/Ri261AppDelegate.swift`)_

Generated: `Ri261AppDelegate.kt`

- **[Medium]** Ri261AppDelegate: class → class — `Ri261AppDelegate` (from Ri261/Ri261AppDelegate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Ri261CounterController  _(from `Ri261/Ri261CounterController.swift`)_

Generated: `Ri261CounterControllerScreen.kt`

- **[Medium]** Ri261CounterController: runs as it is written — `Ri261CounterController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## Ri261DetailController  _(from `Ri261/Ri261DetailController.swift`)_

Generated: `Ri261DetailControllerScreen.kt`

- **[Medium]** Ri261DetailController: runs as it is written — `Ri261DetailController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## Ri261FormController  _(from `Ri261/Ri261FormController.swift`)_

Generated: `Ri261FormControllerScreen.kt`

- **[Medium]** Ri261FormController: runs as it is written — `Ri261FormController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## Ri261GridController  _(from `Ri261/Ri261GridController.swift`)_

Generated: `Ri261GridControllerScreen.kt`

- **[Medium]** Ri261GridController: runs as it is written — `Ri261GridController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## Ri261MenuController  _(from `Ri261/Ri261MenuController.swift`)_

Generated: `Ri261MenuControllerScreen.kt`

- **[Medium]** Ri261MenuController: runs as it is written — `Ri261MenuController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## Ri261SearchController  _(from `Ri261/Ri261SearchController.swift`)_

Generated: `Ri261SearchControllerScreen.kt`

- **[Medium]** Ri261SearchController: runs as it is written — `Ri261SearchController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## Ri261WelcomeController  _(from `Ri261/Ri261WelcomeController.swift`)_

Generated: `Ri261WelcomeControllerScreen.kt`

- **[Medium]** Ri261WelcomeController: runs as it is written — `Ri261WelcomeController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## OneNativeNavigation  _(from ``)_

Generated: `OneNativeNavigation.kt`

- **[Medium]** OneNativeNavigation.kt — The coordinators' `UINavigationController`, `UIWindow` and controllers are objects of this file, and the app's NavHost follows them: a push, a presentation, a dismissal and a change of the root are routes. UIKit's own transitions are the NavHost's fade.

## OneNativeOutlets  _(from ``)_

Generated: `OneNativeOutlets.kt`

- **[Medium]** OneNativeOutlets.kt — The outlets of a controller whose own code runs behind its screen: the views the code sets, which the screen shows, and RxCocoa's sources and sinks on them. A table's row is the text of its cell; a cell class of the project is not drawn.

## OneNativeTables  _(from ``)_

Generated: `OneNativeTables.kt`

- **[Medium]** OneNativeTables.kt — `UITableView` and `UICollectionView` with a data source and a delegate, and the flow layout. The rows are the views the app's cells build. Editing, moving and swiping rows, and headers that stay at the top, are not carried.

## OneNativeScreens  _(from ``)_

Generated: `OneNativeScreens.kt`

- **[Medium]** OneNativeScreens.kt — The screen of a controller that builds its views in code: its view under the navigation bar and over the tab bar, with the safe area UIKit gives it.

## OneNativeSearch  _(from ``)_

Generated: `OneNativeSearch.kt`

- **[Medium]** OneNativeSearch.kt — `UISearchBar`, `UISearchController` and the web view.

## OneNativeControls  _(from ``)_

Generated: `OneNativeControls.kt`

- **[Medium]** OneNativeControls.kt — `UISegmentedControl`, `UIPageViewController` and `UIImagePickerController` (remaining-issues 261): a page turns with a drag across, at once; the picker is Android's photo picker, or the camera app's picture for `.camera`. A segment's image and width, a page curl, and a picker's editing, camera overlay and video are not carried.

## OneNativeSystemEvents  _(from ``)_

Generated: `OneNativeSystemEvents.kt`

- **[Medium]** Apple system types -> OneNativeSystemEvents — The Apple enums the lifecycle and notification code names are declared in OneNativeSystemEvents.kt, with their cases.

## OneNativeAppContext  _(from ``)_

Generated: `OneNativeAppContext.kt`

- **[Medium]** Application context — Code that reaches an app-wide service without a context in Swift (a SwiftData container) reads the application's context from `OneNativeAppContext`, set first by the generated Application class.

