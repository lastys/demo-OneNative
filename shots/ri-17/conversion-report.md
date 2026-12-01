# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **5**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** ProfileActivity -> WindowGroup(id: "profile") — The secondary Activity `ProfileActivity` was declared as the App scene `WindowGroup(id: "profile")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.
- **[Medium]** Resource folders not converted — These Android resource folders are of a kind no converter reads (`drawable`, `font`, `layout`, `mipmap`, `navigation`, `values` are), so nothing was generated from them: res/xml: scene_complete.xml, scene_decelerate.xml, scene_spring.xml.

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## Profile  _(from `ObservableObjects.kt`)_

Generated: `Profile.swift`

- **[Medium]** Profile: ViewModel → ObservableObject — `Profile` (from ObservableObjects.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## ActivityProfile  _(from `app\src\main\res\layout\activity_profile.xml`)_

Generated: `ActivityProfileView.swift`

- **[Medium]** user: hiltViewModel() → @StateObject — `user: Profile = hiltViewModel()` is now a `@StateObject` owning the translated `Profile` (Profile.swift), built by `Profile.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Low]** .font modifier — `.system(size: 24)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Low]** .font modifier — `.system(size: 24)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — Lifecycle callback onCreate is not translated (it has no SwiftUI counterpart here)

## SwipeComplete  _(from `app\src\main\res\layout\swipe_complete.xml`)_

Generated: `SwipeCompleteViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of SwipeComplete — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Left/Right constraints are taken as Start/End (exact for left-to-right layouts). Verify the layout visually.
- **[Medium]** MotionLayout — MotionLayout: the start ConstraintSet ('start') is shown and the end ConstraintSet ('end') is swapped in with an animation of 1s by its OnClick and OnSwipe triggers (a swipe follows the finger as the animation's progress; a key attribute sets alpha, scale, rotation or translation along it)

## SwipeDecelerate  _(from `app\src\main\res\layout\swipe_decelerate.xml`)_

Generated: `SwipeDecelerateViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of SwipeDecelerate — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Left/Right constraints are taken as Start/End (exact for left-to-right layouts). Verify the layout visually.
- **[Medium]** MotionLayout — MotionLayout: the start ConstraintSet ('start') is shown and the end ConstraintSet ('end') is swapped in with an animation of 1s by its OnClick and OnSwipe triggers (a swipe follows the finger as the animation's progress; a key attribute sets alpha, scale, rotation or translation along it)

## SwipeSpring  _(from `app\src\main\res\layout\swipe_spring.xml`)_

Generated: `SwipeSpringViewController.swift`

- **[Medium]** UIKit/Auto Layout translation of SwipeSpring — Translated from an Android XML ConstraintLayout to a programmatic UIKit UIViewController + Auto Layout anchors (ticket 05). Left/Right constraints are taken as Start/End (exact for left-to-right layouts). Verify the layout visually.
- **[Medium]** MotionLayout — MotionLayout: the start ConstraintSet ('start') is shown and the end ConstraintSet ('end') is swapped in with an animation of 1s by its OnClick and OnSwipe triggers (a swipe follows the finger as the animation's progress; a key attribute sets alpha, scale, rotation or translation along it)

