# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **7**

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## NewsApp  _(from `app/src/main/java/com/example/news/ui/Screens.kt`)_

Generated: `NewsAppView.swift`

- **[Low]** NewsNavDisplay view — Not in OneNative's component catalog — copied through as-is.

## Navigator  _(from `app/src/main/java/com/example/news/navigation/Navigator.kt`)_

Generated: `Navigator.swift`

- **[Medium]** PopUpTo: data class → struct — `PopUpTo` (from app/src/main/java/com/example/news/navigation/Navigator.kt) was declared as a Swift struct with its stored properties.

## NewsApp  _(from `app/src/main/java/com/example/news/ui/Screens.kt`)_

Generated: `NewsApp.swift`

- **[Medium]** PostKey: data class → struct — `PostKey` (from app/src/main/java/com/example/news/ui/Screens.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to NavKey weren't carried over — reverse interface translation isn't attempted by this pass.

## Screens  _(from `app/src/main/java/com/example/news/ui/Screens.kt`)_

Generated: `ScreensClasses.swift`

- **[Low]** NavDisplay view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** HomeScreen view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** InterestsScreen view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** PostScreen view — Not in OneNative's component catalog — copied through as-is.

## Navigator  _(from `app/src/main/java/com/example/news/navigation/Navigator.kt`)_

Generated: `NavigatorClasses.swift`

- **[Medium]** Navigator: class → class — `Navigator` (from app/src/main/java/com/example/news/navigation/Navigator.kt) was declared in Swift because the generated Swift refers to it.

## NavigationState  _(from `app/src/main/java/com/example/news/navigation/NavigationState.kt`)_

Generated: `NavigationStateClasses.swift`

- **[Medium]** rememberNavigationState: top-level function → func — `rememberNavigationState` (from app/src/main/java/com/example/news/navigation/NavigationState.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.
- **[Medium]** NavigationState: class → class — `NavigationState` (from app/src/main/java/com/example/news/navigation/NavigationState.kt) was declared in Swift because the generated Swift refers to it.

## OneNativeNavigation3  _(from ``)_

Generated: `OneNativeNavigation3.swift`

- **[Medium]** Navigation 3 -> OneNativeNavigation3.swift — The app keeps its own Navigation 3 state, so its Swift uses Navigation 3's model, given in OneNativeNavigation3.swift: a key is any Hashable value (`NavKey` is `AnyHashable`), `NavBackStack` and `MutableState` tell the views that show them when they change, `entryProvider` / `entry(T.self)` choose a key's view by its type, and `NavDisplay` shows the entries as a NavigationStack whose pops call `onBack`. A list-detail scene (two panes on a wide screen) is part of it; entry decorators, transitions and predictive back are not. Not run on a device.

