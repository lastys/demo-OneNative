# OneNative Conversion Report

Target platform: **Android**
Screens converted: **3**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** Declined: IBOutlet — 1 use(s) of IBOutlet, a non-goal (docs/known-non-goals.md), were NOT translated: `Ri20HomeViewController.swift:6`.

## Ri20MainNav  _(from `Ri20Main.storyboard`)_

Generated: `Ri20MainNavScreen.kt`

- **[Medium]** Storyboard Ri20Main -> NavHost — Scenes became Compose screens and button segues became navigate/popBackStack. A modal `presentation` segue is a navigation destination here (no sheet or full-screen-cover semantics), navigation bars and titles are not translated, and IBOutlet/IBAction code and prepare(for:) are ticket 15.

## Ri20HomeViewController  _(from `Ri20Main.storyboard`)_

Generated: `Ri20HomeViewControllerScreen.kt`

- **[Medium]** Ri20HomeViewController: safe area — Constraints to the safe area add the window's `WindowInsets.safeContent` of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.
- **[Medium]** Ri20HomeViewController: safe area — Constraints to the safe area's top and bottom edges use the Scaffold's content padding (below the top bar, above the system bars), so they add no further inset; only the leading / trailing sides add the window's safe-content inset.
- **[Medium]** Ri20HomeViewController: content hugging and compression resistance — Content hugging priorities decide which of two flexible views in a row stretches: the one with the lower priority does (UIKit's per-class defaults otherwise: 251 for a label or image view, 250 for the rest), and a view pinned at both ends of an axis stretches between its pins. Compression resistance (which view shrinks first when the content does not fit) is read but not reproduced, because ConstraintLayout has no priorities: the stretching view gives way and the other keeps its content width.

## Ri20DetailViewController  _(from `Ri20Main.storyboard`)_

Generated: `Ri20DetailViewControllerScreen.kt`

- **[Medium]** Ri20DetailViewController: safe area — Constraints to the safe area add the window's `WindowInsets.safeContent` of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.
- **[Medium]** Ri20DetailViewController: safe area — Constraints to the safe area's top and bottom edges use the Scaffold's content padding (below the top bar, above the system bars), so they add no further inset; only the leading / trailing sides add the window's safe-content inset.
- **[Medium]** Ri20DetailViewController: content hugging and compression resistance — Content hugging priorities decide which of two flexible views in a row stretches: the one with the lower priority does (UIKit's per-class defaults otherwise: 251 for a label or image view, 250 for the rest), and a view pinned at both ends of an axis stretches between its pins. Compression resistance (which view shrinks first when the content does not fit) is read but not reproduced, because ConstraintLayout has no priorities: the stretching view gives way and the other keeps its content width.

