# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **2**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** ActionsActivity -> WindowGroup(id: "actions") — The secondary Activity `ActionsActivity` was declared as the App scene `WindowGroup(id: "actions")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## ActionsViewModel  _(from `app\src\main\java\com\example\ri19\ActionsViewModel.kt`)_

Generated: `ActionsViewModel.swift`

- **[Medium]** ActionsViewModel: ViewModel → ObservableObject — `ActionsViewModel` (from app\src\main\java\com\example\ri19\ActionsViewModel.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## ActivityActions  _(from `app\src\main\res\layout\activity_actions.xml`)_

Generated: `ActivityActionsView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: ActionsViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `ActionsViewModel` (ActionsViewModel.swift), built by `ActionsViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Low]** .font modifier — `.system(size: 18)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** OutlinedTextField -> TextField — Compose's OutlinedTextField(value:, onValueChange:, label:) was translated to SwiftUI's TextField(_:text:) — verify the binding writes back correctly and the label text matches (onValueChange's body wasn't re-parsed; only a plain `= it` assignment is assumed).
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.

