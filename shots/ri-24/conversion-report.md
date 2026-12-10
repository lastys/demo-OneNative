# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **7**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** App Shortcuts -> AppIntents — Android static App Shortcuts were translated to App Intents (AppIntents.swift): `new_memo` -> NewMemoIntent (opens `onenativedemo://ri24/new`). Each intent opens its shortcut's URI with the app running, so the app's `.onOpenURL` handler (the translation of the route's navDeepLink) routes it, and an AppShortcutsProvider makes them available to Siri, Shortcuts and Spotlight without setup. The URL scheme(s) `onenativedemo` are registered in the project's Info.plist. Shortcut icons, spoken phrases beyond the generated "<label> in <app>" and Assistant App Actions (actions.xml) aren't translated.

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 17.0`.

- `IPHONEOS_DEPLOYMENT_TARGET` raised from 16.0 to 17.0: the generated code uses SwiftData / TipKit, which needs iOS 17.
- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## MemoScreen  _(from `app\src\main\java\com\onenative\ri24\MemoScreen.kt`)_

Generated: `MemoScreenView.swift`

No review items — every construct used was a direct, unambiguous mapping.

## MemoViewModel  _(from `app\src\main\java\com\onenative\ri24\MemoViewModel.kt`)_

Generated: `MemoViewModel.swift`

- **[Medium]** MemoViewModel: ViewModel → ObservableObject — `MemoViewModel` (from app\src\main\java\com\onenative\ri24\MemoViewModel.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## ViewModelTypes  _(from ``)_

Generated: `ViewModelTypes.swift`

No review items — every construct used was a direct, unambiguous mapping.

## ViewModelScope  _(from ``)_

Generated: `ViewModelScope.swift`

No review items — every construct used was a direct, unambiguous mapping.

## MemoDaoStore  _(from ``)_

Generated: `MemoDaoStore.swift`

- **[Medium]** MemoDao -> MemoDaoStore — The Room DAO `MemoDao` became a struct over a SwiftData ModelContext (iOS 17+; `AppDependencies` provides it, `AppDatabase` holds the container). Migrations and `@Relation` are not translated.

## AppDatabase  _(from ``)_

Generated: `AppDatabase.swift`

No review items — every construct used was a direct, unambiguous mapping.

## AppDependencies  _(from ``)_

Generated: `AppDependencies.swift`

No review items — every construct used was a direct, unambiguous mapping.


## Type-check (swiftc -typecheck)

Type-check: 0 errors (type-checked against OneNative's API interface, not built with Xcode).

This does not prove linking, resources, storyboards or signing, and it is only as right as the interface: an API the interface declares wrongly passes or fails here differently from Xcode. An API the output uses that the interface does not declare is reported as an error (`cannot find ... in scope`, `has no member`, `no such module`). The interface has no availability, so a call newer than the deployment target passes. Off the Mac, Foundation is the open-source one, which differs from Apple's in places. Only the Swift sources under `Sources/` are checked (not a UI-test target). Whether the parameters of an `@objc` method or the type of an `@IBOutlet` can be represented in Objective-C is not checked, nor is the body of a `#Preview`.
