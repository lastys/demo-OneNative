# OneNative Conversion Report

Target platform: **Android**
Screens converted: **11**
Of these, **1** have a screen the app can open; the other **10** are model, helper or controller-class files whose UI was not translated.

## App lifecycle (AppDelegate/SceneDelegate)

Recognized `AppDelegate`/`SceneDelegate` app-launch and foreground/background events — merged into `Application.kt`/`MainActivity.kt` rather than a per-screen file (see `LOW_CONFIDENCE_CASES.md`, item J1):

- **[Low]** App lifecycle: AppDelegate.application(_:didFinishLaunchingWithOptions:) — Couldn't be translated and is a TODO(...) body with the Swift kept in a comment — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`).

## ProfileController  _(from `App/ProfileController.swift`)_

Generated: `ProfileController.kt`

- **[Medium]** ProfileController: class → class — `ProfileController` (from App/ProfileController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `ProfileController` conforms to `UITableViewDataSource` but declares no member named `numberOfSections`, `tableViewTitleForHeaderInSection`, `tableViewTitleForFooterInSection` — the generated `ProfileController : UITableViewDataSource` won't compile until it does.

## AppDelegate  _(from `App/AppDelegate.swift`)_

Generated: `AppDelegate.kt`

- **[Medium]** AppDelegate: class → class — `AppDelegate` (from App/AppDelegate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## ProfileController  _(from `App/ProfileController.swift`)_

Generated: `ProfileControllerScreen.kt`

- **[Medium]** ProfileController: runs as it is written — `ProfileController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## OneNativeNavigation  _(from ``)_

Generated: `OneNativeNavigation.kt`

- **[Medium]** OneNativeNavigation.kt — The coordinators' `UINavigationController`, `UIWindow` and controllers are objects of this file, and the app's NavHost follows them: a push, a presentation, a dismissal and a change of the root are routes. UIKit's own transitions are the NavHost's fade.

## OneNativeOutlets  _(from ``)_

Generated: `OneNativeOutlets.kt`

- **[Medium]** OneNativeOutlets.kt — The outlets of a controller whose own code runs behind its screen: the views the code sets, which the screen shows, and RxCocoa's sources and sinks on them. A table's row is the storyboard's cell over the outlets of its own class, or else the text of its cell.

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

## OneNativeLazyProperties  _(from ``)_

Generated: `OneNativeLazyProperties.kt`

- **[Medium]** OneNativeLazyProperties.kt — A `lazy var`: its value is made when it is first read, and it can be given another one (remaining-issues 345).

## OneNativeAppContext  _(from ``)_

Generated: `OneNativeAppContext.kt`

- **[Medium]** Application context — Code that reaches an app-wide service without a context in Swift (a SwiftData container) reads the application's context from `OneNativeAppContext`, set first by the generated Application class.

