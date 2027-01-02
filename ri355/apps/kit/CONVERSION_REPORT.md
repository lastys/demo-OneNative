# OneNative Conversion Report

Target platform: **Android**
Screens converted: **11**
Of these, **1** have a screen the app can open; the other **10** are model, helper or controller-class files whose UI was not translated.

## App lifecycle (AppDelegate/SceneDelegate)

Recognized `AppDelegate`/`SceneDelegate` app-launch and foreground/background events — merged into `Application.kt`/`MainActivity.kt` rather than a per-screen file (see `LOW_CONFIDENCE_CASES.md`, item J1):

- **[Low]** App lifecycle: AppDelegate.application(_:didFinishLaunchingWithOptions:) — Couldn't be translated and is a TODO(...) body with the Swift kept in a comment — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`).

## Texts  _(from `TextsKit/Texts.swift`)_

Generated: `Texts.kt`

- **[Medium]** Note: struct → data class — `Note` (from TextsKit/Texts.swift) was declared in Kotlin with its stored properties.
- **[Medium]** Title: struct → data class — `Title` (from TextsKit/Texts.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** Body: enum → sealed class — `Body` (from TextsKit/Texts.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Data: extension → extension members — `Data` (from TextsKit/Texts.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Texts: struct → data class — `Texts` (from TextsKit/Texts.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).

## HomeViewController  _(from `TextsKit/HomeViewController.swift`)_

Generated: `HomeViewController.kt`

- **[Medium]** HomeViewController: class → class — `HomeViewController` (from TextsKit/HomeViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## AppDelegate  _(from `TextsKit/AppDelegate.swift`)_

Generated: `AppDelegate.kt`

- **[Medium]** AppDelegate: class → class — `AppDelegate` (from TextsKit/AppDelegate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## HomeViewController  _(from `TextsKit/HomeViewController.swift`)_

Generated: `HomeViewControllerScreen.kt`

- **[Medium]** HomeViewController: runs as it is written — `HomeViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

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

## OneNativeAppContext  _(from ``)_

Generated: `OneNativeAppContext.kt`

- **[Medium]** Application context — Code that reaches an app-wide service without a context in Swift (a SwiftData container) reads the application's context from `OneNativeAppContext`, set first by the generated Application class.

