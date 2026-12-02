# OneNative Conversion Report

Target platform: **Android**
Screens converted: **4**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** Declined: IBOutlet — 6 use(s) of IBOutlet, a non-goal (docs/known-non-goals.md), were NOT translated: `Ri21ContactsViewController.swift:32`, `Ri21ContactsViewController.swift:33`, `Ri21DetailViewController.swift:6`, `Ri21DetailViewController.swift:7`, `Ri21DetailViewController.swift:17`, `Ri21DetailViewController.swift:18`.
- **[Low]** Declined: custom segue — 1 use(s) of custom segue, a non-goal (docs/known-non-goals.md), were NOT translated: `Ri21ContactsViewController.swift:24`.

## Ri21MainNav  _(from `Ri21Main.storyboard`)_

Generated: `Ri21MainNavScreen.kt`

- **[Medium]** Storyboard Ri21Main -> NavHost — Scenes became Compose screens and button segues became navigate/popBackStack. A modal `presentation` segue is a navigation destination here (no sheet or full-screen-cover semantics), navigation bars and titles are not translated, and IBOutlet/IBAction code and prepare(for:) are ticket 15.

## Ri21ContactsViewController  _(from `Ri21Main.storyboard`)_

Generated: `Ri21ContactsViewControllerScreen.kt`

- **[Medium]** UIKit/Auto Layout translation of Ri21ContactsViewController — Translated from UIKit/Auto Layout (programmatic Swift or a Storyboard — not SwiftUI) to a Compose ConstraintLayout — a newer, bounded translation path (H8b/H8c); verify the generated layout visually before relying on it the way the mature SwiftUI path is trusted.

## Ri21DetailViewController  _(from `Ri21Main.storyboard`)_

Generated: `Ri21DetailViewControllerScreen.kt`

- **[Medium]** Ri21DetailViewController: safe area — Constraints to the safe area add the window's `WindowInsets.safeContent` of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.
- **[Medium]** Ri21DetailViewController: safe area — Constraints to the safe area's top and bottom edges use the Scaffold's content padding (below the top bar, above the system bars), so they add no further inset; only the leading / trailing sides add the window's safe-content inset.
- **[Medium]** Ri21DetailViewController: content hugging and compression resistance — Content hugging priorities decide which of two flexible views in a row stretches: the one with the lower priority does (UIKit's per-class defaults otherwise: 251 for a label or image view, 250 for the rest), and a view pinned at both ends of an axis stretches between its pins. Compression resistance (which view shrinks first when the content does not fit) is read but not reproduced, because ConstraintLayout has no priorities: the stretching view gives way and the other keeps its content width.
- **[Medium]** Ri21DetailViewController: custom view 'badgeView' — The view of class Ri21BadgeView is the screen of its XIB (Ri21BadgeViewScreen) in a Box. The XIB screen runs as an independent composable: the class's own code (properties set from outside, `draw(_:)`, gestures it adds) is not translated.

## Ri21BadgeView  _(from `Ri21BadgeView.xib`)_

Generated: `Ri21BadgeViewScreen.kt`

- **[Medium]** Ri21BadgeView: content hugging and compression resistance — Content hugging priorities decide which of two flexible views in a row stretches: the one with the lower priority does (UIKit's per-class defaults otherwise: 251 for a label or image view, 250 for the rest), and a view pinned at both ends of an axis stretches between its pins. Compression resistance (which view shrinks first when the content does not fit) is read but not reproduced, because ConstraintLayout has no priorities: the stretching view gives way and the other keeps its content width.

