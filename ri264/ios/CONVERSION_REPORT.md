# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **11**

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 17.0`.

- The source declares `minSdk = 24`, which maps to iOS 10 by release year; `IPHONEOS_DEPLOYMENT_TARGET` stays at the 16.0 default.
- `IPHONEOS_DEPLOYMENT_TARGET` raised from 16.0 to 17.0: the generated code uses the two-parameter `.onChange` closure, which needs iOS 17.
- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## AloneTabScreen  _(from `app/src/main/java/com/onenative/k3/screens/AloneTabScreen.kt`)_

Generated: `AloneTabScreenView.swift`

- **[Medium]** NavHost back stack -> @SceneStorage path restoration — Navigation Compose restores the back stack after process death by itself; SwiftUI does not, so the path of this stack was persisted in a `@SceneStorage` Data? (navigationPathData), restored in `.onAppear` while the stack is still empty and saved in `.onChange`, and `AloneTabScreenRoute` became `Codable`. A route enum case added later must keep Codable payloads; the `.onChange(of:) { _, newValue in }` form needs iOS 17. Pass `--no-state-restoration` to leave the stack unrestored.
- **[Medium]** NavHost -> NavigationStack — Compose's NavHost route graph was translated into a NavigationStack with a generated Route enum and one .navigationDestination(for:) case per composable("...") route — verify the graph shape (start route, nesting) matches; navigate()/popBackStack() calls are reported separately.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** navigate() call — navController.navigate("castView") was translated to navigationPath.append(.castView) — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** CastViewScreen -> CastViewScreenView call — `CastViewScreen(...)` calls another composable in this project that itself got generated as `CastViewScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `CastViewScreenView`'s own parameters were generated).
- **[Low]** Parser note — `safeDrawingPadding(...)` was left out: SwiftUI keeps a view inside the safe area by itself.

## CastViewScreen  _(from `app/src/main/java/com/onenative/k3/screens/CastViewScreen.kt`)_

Generated: `CastViewScreenView.swift`

No review items — every construct used was a direct, unambiguous mapping.

## HomeViewScreen  _(from `app/src/main/java/com/onenative/k3/screens/HomeViewScreen.kt`)_

Generated: `HomeViewScreenView.swift`

- **[Medium]** Scaffold(bottomBar = NavigationBar) -> TabView — Compose's Scaffold with a bottom NavigationBar and a when-switch over the selected tab (this tool's own forward-direction shape for a TabView, and also Compose's own standard bottom-navigation idiom in its own right) was rewritten back to SwiftUI's TabView { ... } — verify each tab's icon/label resolved correctly and tab switching still works.
- **[Medium]** ListTabScreen -> ListTabScreenView call — `ListTabScreen(...)` calls another composable in this project that itself got generated as `ListTabScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `ListTabScreenView`'s own parameters were generated).
- **[Medium]** .tabItem modifier — Recovered from a Compose NavigationBarItem's icon/label arguments — verify the icon resolved to the correct SF Symbol and the label text is still accurate.
- **[Medium]** PagesTabScreen -> PagesTabScreenView call — `PagesTabScreen(...)` calls another composable in this project that itself got generated as `PagesTabScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `PagesTabScreenView`'s own parameters were generated).
- **[Medium]** .tabItem modifier — Recovered from a Compose NavigationBarItem's icon/label arguments — verify the icon resolved to the correct SF Symbol and the label text is still accurate.
- **[Medium]** AloneTabScreen -> AloneTabScreenView call — `AloneTabScreen(...)` calls another composable in this project that itself got generated as `AloneTabScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `AloneTabScreenView`'s own parameters were generated).
- **[Medium]** .tabItem modifier — Recovered from a Compose NavigationBarItem's icon/label arguments — verify the icon resolved to the correct SF Symbol and the label text is still accurate.

## ListTabScreen  _(from `app/src/main/java/com/onenative/k3/screens/ListTabScreen.kt`)_

Generated: `ListTabScreenView.swift`

- **[Medium]** Scaffold(topBar = TopAppBar) -> NavigationStack + .navigationTitle/.toolbar — Compose's Scaffold with a top TopAppBar (this tool's own forward-direction shape for a NavigationStack with .navigationTitle/.toolbar) was rewritten back to SwiftUI's real .navigationTitle/.toolbar { ToolbarItem(placement:) { ... } } — verify each toolbar item's icon/action and the title's styling; multiple original leading/trailing items were bucketed into ONE ToolbarItem per placement each, matching the forward direction's own bucketing.
- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** Surface wrapper — Compose's Surface has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color/elevation/shape with environment modifiers (.background(), .shadow(), .clipShape()) manually.
- **[Medium]** MovieRowScreen -> MovieRowScreenView call — `MovieRowScreen(...)` calls another composable in this project that itself got generated as `MovieRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `MovieRowScreenView`'s own parameters were generated).
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .navigationTitle modifier — Recovered from a Compose Scaffold's TopAppBar title argument — verify the text still matches what you want shown in the navigation bar.
- **[Medium]** ModalBottomSheet -> .sheet — Compose's conditionally-shown ModalBottomSheet was rewritten to SwiftUI's .sheet(isPresented:) — verify the presented content and that dismissal (swipe-down, tap-outside, back button) also resets the binding.
- **[Medium]** bottom sheet state -> presentation modifiers — The ModalBottomSheet's state became the matching presentation modifiers: `skipPartiallyExpanded = true` is `[.large]`, a `confirmValueChange` refusing `SheetValue.Expanded` is `[.medium]`, and anything else the Compose default `[.medium, .large]`; a `dragHandle` argument became `.presentationDragIndicator`.
- **[Medium]** SheetViewScreen -> SheetViewScreenView call — `SheetViewScreen(...)` calls another composable in this project that itself got generated as `SheetViewScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `SheetViewScreenView`'s own parameters were generated).
- **[Medium]** .consumeWindowInsets modifier declined — Declined (no iOS form): `consumeWindowInsets` (`.consumeWindowInsets(WindowInsets.statusBars)`) is a Compose modifier with no SwiftUI form: it is a comment where it stood in the modifier chain, and the view is drawn without it.
- **[Medium]** Parser note — `for (movie in movies)` loop was preserved structurally — verify SwiftUI ForEach iteration semantics.

## MovieDetailScreen  _(from `app/src/main/java/com/onenative/k3/screens/MovieDetailScreen.kt`)_

Generated: `MovieDetailScreenView.swift`

- **[Medium]** NavHost back stack -> @SceneStorage path restoration — Navigation Compose restores the back stack after process death by itself; SwiftUI does not, so the path of this stack was persisted in a `@SceneStorage` Data? (navigationPathData), restored in `.onAppear` while the stack is still empty and saved in `.onChange`, and `MovieDetailScreenRoute` became `Codable`. A route enum case added later must keep Codable payloads; the `.onChange(of:) { _, newValue in }` form needs iOS 17. Pass `--no-state-restoration` to leave the stack unrestored.
- **[Medium]** NavHost -> NavigationStack — Compose's NavHost route graph was translated into a NavigationStack with a generated Route enum and one .navigationDestination(for:) case per composable("...") route — verify the graph shape (start route, nesting) matches; navigate()/popBackStack() calls are reported separately.
- **[Medium]** Scaffold(topBar = TopAppBar) -> NavigationStack + .navigationTitle/.toolbar — Compose's Scaffold with a top TopAppBar (this tool's own forward-direction shape for a NavigationStack with .navigationTitle/.toolbar) was rewritten back to SwiftUI's real .navigationTitle/.toolbar { ToolbarItem(placement:) { ... } } — verify each toolbar item's icon/action and the title's styling; multiple original leading/trailing items were bucketed into ONE ToolbarItem per placement each, matching the forward direction's own bucketing.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** navigate() call — navController.navigate("castView") was translated to navigationPath.append(.castView) — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .navigationTitle modifier — Recovered from a Compose Scaffold's TopAppBar title argument — verify the text still matches what you want shown in the navigation bar.
- **[Medium]** CastViewScreen -> CastViewScreenView call — `CastViewScreen(...)` calls another composable in this project that itself got generated as `CastViewScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `CastViewScreenView`'s own parameters were generated).

## MovieRowScreen  _(from `app/src/main/java/com/onenative/k3/screens/MovieRowScreen.kt`)_

Generated: `MovieRowScreenView.swift`

- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** MovieDetailScreen -> MovieDetailScreenView call — `MovieDetailScreen(...)` calls another composable in this project that itself got generated as `MovieDetailScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `MovieDetailScreenView`'s own parameters were generated).

## MoviesListScreen  _(from `app/src/main/java/com/onenative/k3/screens/MoviesListScreen.kt`)_

Generated: `MoviesListScreenView.swift`

- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** Surface wrapper — Compose's Surface has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color/elevation/shape with environment modifiers (.background(), .shadow(), .clipShape()) manually.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Icon tint — `tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f)` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(16.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** MovieDetailScreen -> MovieDetailScreenView call — `MovieDetailScreen(...)` calls another composable in this project that itself got generated as `MovieDetailScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `MovieDetailScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Parser note — `for (movie in movies)` loop was preserved structurally — verify SwiftUI ForEach iteration semantics.
- **[Low]** Parser note — `safeDrawingPadding(...)` was left out: SwiftUI keeps a view inside the safe area by itself.

## PagesTabScreen  _(from `app/src/main/java/com/onenative/k3/screens/PagesTabScreen.kt`)_

Generated: `PagesTabScreenView.swift`

- **[Low]** pagerState property — Local value `val pagerState = androidx.compose.foundation.pager.rememberPagerState() { pagerItems.size }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pagerState` are at least declared; replace its type and add the real logic manually.
- **[Medium]** Scaffold(topBar = TopAppBar) -> NavigationStack + .navigationTitle/.toolbar — Compose's Scaffold with a top TopAppBar (this tool's own forward-direction shape for a NavigationStack with .navigationTitle/.toolbar) was rewritten back to SwiftUI's real .navigationTitle/.toolbar { ToolbarItem(placement:) { ... } } — verify each toolbar item's icon/action and the title's styling; multiple original leading/trailing items were bucketed into ONE ToolbarItem per placement each, matching the forward direction's own bucketing.
- **[Medium]** HorizontalPager composable — Not converted: `HorizontalPager` has no entry in OneNative's component catalog, so it was replaced by `EmptyView()` (its arguments and content are not carried over) instead of being written in the source spelling, which does not compile. Rebuild this part by hand.
- **[Medium]** .consumeWindowInsets modifier declined — Declined (no iOS form): `consumeWindowInsets` (`.consumeWindowInsets(innerPadding)`) is a Compose modifier with no SwiftUI form: it is a comment where it stood in the modifier chain, and the view is drawn without it.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .navigationTitle modifier — Recovered from a Compose Scaffold's TopAppBar title argument — verify the text still matches what you want shown in the navigation bar.
- **[Low]** Parser note — `when (page) { ... }` was written as an if / else if chain — verify each branch's condition.

## SheetViewScreen  _(from `app/src/main/java/com/onenative/k3/screens/SheetViewScreen.kt`)_

Generated: `SheetViewScreenView.swift`

- **[Low]** NavigationStack view — Navigation architecture differs substantially between platforms — treat as a structural stub, not a translation.
- **[Medium]** MovieRowScreen -> MovieRowScreenView call — `MovieRowScreen(...)` calls another composable in this project that itself got generated as `MovieRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `MovieRowScreenView`'s own parameters were generated).

## K3Theme  _(from `app/src/main/java/com/onenative/k3/ui/theme/Theme.kt`)_

Generated: `K3ThemeView.swift`

- **[Medium]** content parameter — Compose's trailing-content-lambda parameter `content: @Composable () -> Unit` was recognized as this composable's own child-content builder — the struct was made generic (`<Content: View>`) with `content` declared `@ViewBuilder`; verify every call site now supplies a trailing closure (`K3ThemeView { ... }`) instead of passing a value positionally.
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

## MovieDetailScreen  _(from `app/src/main/java/com/onenative/k3/screens/MovieDetailScreen.kt`)_

Generated: `MovieDetailScreen.swift`

- **[Medium]** Movie: data class → struct — `Movie` (from app/src/main/java/com/onenative/k3/screens/MovieDetailScreen.kt) was declared as a Swift struct with its stored properties.

