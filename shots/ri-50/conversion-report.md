# OneNative Conversion Report

Target platform: **Android**
Screens converted: **5**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** Declined: IBOutlet — 2 use(s) of IBOutlet, a non-goal (docs/known-non-goals.md), were NOT translated: `Ri50Controllers.swift:10`, `Ri50Controllers.swift:11`.

## Ri50LibraryNav  _(from `Ri50Library.storyboard`)_

Generated: `Ri50LibraryNavScreen.kt`

- **[Medium]** Storyboard Ri50Library -> NavHost — Scenes became Compose screens and button segues became navigate/popBackStack. A modal `presentation` segue is a navigation destination here (no sheet or full-screen-cover semantics), navigation bars and titles are not translated, and IBOutlet/IBAction code and prepare(for:) are ticket 15.
- **[Medium]** Storyboard Ri50Library: start of the flow — Ri50Library.storyboard names no initial view controller (the app's code instantiates its scenes), so the NavHost starts at Ri50ListViewController, the only scene its segues join that no segue leads to. The scenes no segue joins are screens of their own: Ri50AboutViewController.

## Ri50ListViewController  _(from `Ri50Library.storyboard`)_

Generated: `Ri50ListViewControllerScreen.kt`

- **[Medium]** Ri50ListViewController: safe area — Constraints to the safe area add the window's system bar and display cutout insets (`WindowInsets.systemBars.union(WindowInsets.displayCutout)`, UIKit's safe area; not the gesture areas) of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.

## Ri50DetailViewController  _(from `Ri50Library.storyboard`)_

Generated: `Ri50DetailViewControllerScreen.kt`

- **[Medium]** Ri50DetailViewController: safe area — Constraints to the safe area add the window's system bar and display cutout insets (`WindowInsets.systemBars.union(WindowInsets.displayCutout)`, UIKit's safe area; not the gesture areas) of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.

## Ri50AboutViewController  _(from `Ri50Library.storyboard`)_

Generated: `Ri50AboutViewControllerScreen.kt`

- **[Medium]** Ri50AboutViewController: safe area — Constraints to the safe area add the window's system bar and display cutout insets (`WindowInsets.systemBars.union(WindowInsets.displayCutout)`, UIKit's safe area; not the gesture areas) of that edge to their constant, measured at run time (zero where the activity is not drawn edge-to-edge, as UIKit's are zero without a notch or bar). A constraint to the screen's own edge adds nothing.
- **[Medium]** Storyboard Ri50Library: scene Ri50AboutViewController — Ri50Library.storyboard names no initial view controller, so it is a library of scenes that the app's code instantiates by storyboard identifier. This scene is joined to no other by a segue, so it is a screen of its own; where the Swift code shows it, call this composable.

## Ri50BadgeView  _(from `Ri50BadgeView.xib`)_

Generated: `Ri50BadgeViewScreen.kt`

- **[Medium]** Ri50BadgeView: view XIB — The XIB's top-level view is of class `Ri50BadgeView` and its File's Owner has none (the view is loaded with `UINib(nibName:).instantiate(withOwner: nil)`), so the XIB is that view's layout: a storyboard or XIB that places a `Ri50BadgeView` shows this composable. The class's own Swift (`awakeFromNib`, its properties and setters) is not translated.

