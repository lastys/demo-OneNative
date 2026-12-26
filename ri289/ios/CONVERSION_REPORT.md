# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **7**

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- The source declares `minSdk = 24`, which maps to iOS 10 by release year; `IPHONEOS_DEPLOYMENT_TARGET` stays at the 16.0 default.
- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## HomeViewScreen  _(from `app/src/main/java/com/onenative/j1/screens/HomeViewScreen.kt`)_

Generated: `HomeViewScreenView.swift`

- **[Medium]** shop: hiltViewModel() → @StateObject — `shop: Shop = hiltViewModel()` is now a `@StateObject` owning the translated `Shop` (Shop.swift), built by `Shop.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Medium]** on: collectAsState() → property — `val on by shop.on.collectAsState()` became `on`, a computed property over the ViewModel's `@Published on` — SwiftUI re-renders whenever it changes, exactly as Compose recomposes on the collected state.
- **[Medium]** count: collectAsState() → property — `val count by shop.count.collectAsState()` became `count`, a computed property over the ViewModel's `@Published count` — SwiftUI re-renders whenever it changes, exactly as Compose recomposes on the collected state.
- **[Medium]** shopOptions: collectAsState() → property — `val shopOptions by shop.options.collectAsState()` became `shopOptions`, a computed property over the ViewModel's `@Published options` — SwiftUI re-renders whenever it changes, exactly as Compose recomposes on the collected state.
- **[Medium]** flags: collectAsState() → property — `val flags by shop.flags.collectAsState()` became `flags`, a computed property over the ViewModel's `@Published flags` — SwiftUI re-renders whenever it changes, exactly as Compose recomposes on the collected state.
- **[Medium]** items: collectAsState() → property — `val items by shop.items.collectAsState()` became `items`, a computed property over the ViewModel's `@Published items` — SwiftUI re-renders whenever it changes, exactly as Compose recomposes on the collected state.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** Text argument — Swift has no `if`-as-expression (in the subset this tool targets) — rewrote Kotlin's `if (cond) a else b` to `cond ? a : b`; verify both branches still read correctly.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** PanelScreen -> PanelScreenView call — `PanelScreen(...)` calls another composable in this project that itself got generated as `PanelScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `PanelScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Parser note — `for (item in items)` loop was preserved structurally — verify SwiftUI ForEach iteration semantics.
- **[Low]** Parser note — `safeDrawingPadding(...)` was left out: SwiftUI keeps a view inside the safe area by itself.

## PanelScreen  _(from `app/src/main/java/com/onenative/j1/screens/PanelScreen.kt`)_

Generated: `PanelScreenView.swift`

- **[Medium]** on: collectAsState() → property — `val on by shop.on.collectAsState()` became `on`, a computed property over the ViewModel's `@Published on` — SwiftUI re-renders whenever it changes, exactly as Compose recomposes on the collected state.
- **[Medium]** count: collectAsState() → property — `val count by shop.count.collectAsState()` became `count`, a computed property over the ViewModel's `@Published count` — SwiftUI re-renders whenever it changes, exactly as Compose recomposes on the collected state.
- **[Medium]** options: collectAsState() → property — `val options by shop.options.collectAsState()` became `options`, a computed property over the ViewModel's `@Published options` — SwiftUI re-renders whenever it changes, exactly as Compose recomposes on the collected state.
- **[Medium]** flags: collectAsState() → property — `val flags by shop.flags.collectAsState()` became `flags`, a computed property over the ViewModel's `@Published flags` — SwiftUI re-renders whenever it changes, exactly as Compose recomposes on the collected state.
- **[Medium]** items: collectAsState() → property — `val items by shop.items.collectAsState()` became `items`, a computed property over the ViewModel's `@Published items` — SwiftUI re-renders whenever it changes, exactly as Compose recomposes on the collected state.
- **[Medium]** Text argument — Swift has no `if`-as-expression (in the subset this tool targets) — rewrote Kotlin's `if (cond) a else b` to `cond ? a : b`; verify both branches still read correctly.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.

## J1Theme  _(from `app/src/main/java/com/onenative/j1/ui/theme/Theme.kt`)_

Generated: `J1ThemeView.swift`

- **[Medium]** content parameter — Compose's trailing-content-lambda parameter `content: @Composable () -> Unit` was recognized as this composable's own child-content builder — the struct was made generic (`<Content: View>`) with `content` declared `@ViewBuilder`; verify every call site now supplies a trailing closure (`J1ThemeView { ... }`) instead of passing a value positionally.
- **[Low]** colorScheme property — Local value `val colorScheme = when {
        dynamicColor && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S -> {
            val context = LocalContext.current
            if (darkTheme) dynamicDarkColorScheme(context) else dynamicLightColorScheme(context)
        }
        darkTheme -> DarkColorScheme
        else -> LightColorScheme
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `colorScheme` are at least declared; replace its type and add the real logic manually.
- **[Medium]** MaterialTheme wrapper — Compose's MaterialTheme has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color scheme/typography with environment modifiers (.tint(), custom Font) manually.
- **[Low]** WindowColors: composable not written — The composable `WindowColors` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `WindowColors`. Write it by hand if the app should show it.

## Shop  _(from `app/src/main/java/com/onenative/j1/screens/Shop.kt`)_

Generated: `Shop.swift`

- **[Medium]** Shop: ViewModel → ObservableObject — `Shop` (from app/src/main/java/com/onenative/j1/screens/Shop.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## ViewModelTypes  _(from ``)_

Generated: `ViewModelTypes.swift`

- **[Medium]** Item: data class → struct — `Item` (from app/src/main/java/com/onenative/j1/screens/PanelScreen.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Options: data class → struct — `Options` (from app/src/main/java/com/onenative/j1/screens/PanelScreen.kt) was declared as a Swift struct with its stored properties.

## PanelScreen  _(from `app/src/main/java/com/onenative/j1/screens/PanelScreen.kt`)_

Generated: `PanelScreen.swift`

- **[Medium]** Level: enum class → enum — `Level` (from app/src/main/java/com/onenative/j1/screens/PanelScreen.kt) was declared as a Swift enum with its cases and the raw type String.

## DesignTokens  _(from ``)_

Generated: `DesignTokens.swift`

No review items — every construct used was a direct, unambiguous mapping.

