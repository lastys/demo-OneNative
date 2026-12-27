# OneNative Conversion Report

Target platform: **Android**
Screens converted: **6**
Of these, **3** have a screen the app can open; the other **3** are model, helper or controller-class files whose UI was not translated.

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** Declined: IBAction — 6 use(s) of IBAction, a non-goal (docs/known-non-goals.md), were NOT translated: `Ri256MainViewController.swift:28`, `Ri256MainViewController.swift:32`, `Ri256MainViewController.swift:36`, `Ri256MainViewController.swift:40`, `Ri256MainViewController.swift:44`, `Ri256MainViewController.swift:53`.
- **[Low]** Declined: IBOutlet — 1 use(s) of IBOutlet, a non-goal (docs/known-non-goals.md), were NOT translated: `Ri256MainViewController.swift:5`.

## Ri256MainViewController  _(from `Ri256MainViewController.swift`)_

Generated: `Ri256MainViewController.kt`

- **[Medium]** Ri256Failure: enum → sealed class — `Ri256Failure` (from Ri256MainViewController.swift) was declared in Kotlin with its stored properties.

## Ri256Router  _(from `Ri256Router.swift`)_

Generated: `Ri256Router.kt`

- **[Medium]** Ri256Router: class → class — `Ri256Router` (from Ri256Router.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Ri256Router..openTopic declined — `Ri256Router..openTopic` is not translated: it opens `Ri256HelpViewController` from outside a screen and gives the controller values before it is shown (`vc.topic`): the navigation host opens a screen of the storyboard by its route alone (remaining-issues 331). It was replaced by a TODO stub (the generated code is kept as a comment).

## Ri256AppDelegate  _(from `Ri256AppDelegate.swift`)_

Generated: `Ri256AppDelegate.kt`

- **[Medium]** AppDelegate: class → class — `AppDelegate` (from Ri256AppDelegate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `AppDelegate` is written with the values and methods other code uses. `mainController`, `mainNavigationController`, `mainViewController`: not part of it (a controller the navigation host shows, or made of UIKit, a player or an SDK); what needs one is a stub.

## MainNav  _(from `Main.storyboard`)_

Generated: `MainNavScreen.kt`

- **[Medium]** Storyboard Main -> NavHost — Scenes became Compose screens and button segues became navigate/popBackStack. A modal `presentation` segue is a navigation destination here (no sheet or full-screen-cover semantics), navigation bars and titles are not translated, and IBOutlet/IBAction code and prepare(for:) are ticket 15.

## Ri256MainViewController  _(from `Main.storyboard`)_

Generated: `Ri256MainViewControllerScreen.kt`

- **[Medium]** Ri256MainViewController: lifecycle — viewDidLoad: its body is not translated (`AppDelegate.shared.mainViewController = self` is outside the translated handler statements (text and switch state, locals, if/else); `AppDelegate.shared.mainNavigationController = navigationController` is outside the translated handler statements (text and switch state, locals, if/else)).

## Ri256HelpViewController  _(from `Main.storyboard`)_

Generated: `Ri256HelpViewControllerScreen.kt`

- **[Medium]** UIKit/Auto Layout translation of Ri256HelpViewController — Translated from UIKit/Auto Layout (programmatic Swift or a Storyboard — not SwiftUI) to a Compose ConstraintLayout — a newer, bounded translation path (H8b/H8c); verify the generated layout visually before relying on it the way the mature SwiftUI path is trusted.

