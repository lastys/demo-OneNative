# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **15**

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 17.0`.

- The source declares `minSdk = 24`, which maps to iOS 10 by release year; `IPHONEOS_DEPLOYMENT_TARGET` stays at the 16.0 default.
- `IPHONEOS_DEPLOYMENT_TARGET` raised from 16.0 to 17.0: the generated code uses the two-parameter `.onChange` closure, which needs iOS 17.
- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## ButtonRowScreen  _(from `app/src/main/java/com/onenative/e299/screens/ButtonRowScreen.kt`)_

Generated: `ButtonRowScreenView.swift`

- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.

## DetailViewScreen  _(from `app/src/main/java/com/onenative/e299/screens/DetailViewScreen.kt`)_

Generated: `DetailViewScreenView.swift`

No review items — every construct used was a direct, unambiguous mapping.

## FadeRowScreen  _(from `app/src/main/java/com/onenative/e299/screens/FadeRowScreen.kt`)_

Generated: `FadeRowScreenView.swift`

- **[Low]** .rotate modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Low]** .scale modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.

## FormViewScreen  _(from `app/src/main/java/com/onenative/e299/screens/FormViewScreen.kt`)_

Generated: `FormViewScreenView.swift`

- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** CompositionLocalProvider wrapper — Compose's CompositionLocalProvider has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate the provided environment value manually (e.g. a custom SwiftUI EnvironmentKey) if its children actually depend on it.
- **[Medium]** Switch -> Toggle — Compose's Switch has no built-in label, so an empty placeholder title was used here — fill in real text. The binding was taken from the `checked` argument; verify `onCheckedChange` only flipped that same value (OneNative didn't re-parse its body).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** SwitchRowScreen -> SwitchRowScreenView call — `SwitchRowScreen(...)` calls another composable in this project that itself got generated as `SwitchRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `SwitchRowScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** TitleRowScreen -> TitleRowScreenView call — `TitleRowScreen(...)` calls another composable in this project that itself got generated as `TitleRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `TitleRowScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Low]** Parser note — `horizontalArrangement = Arrangement.SpaceBetween` was not translated — only Arrangement.spacedBy(...) round-trips to SwiftUI spacing.

## HomeViewScreen  _(from `app/src/main/java/com/onenative/e299/screens/HomeViewScreen.kt`)_

Generated: `HomeViewScreenView.swift`

- **[Medium]** NavHost back stack -> @SceneStorage path restoration — Navigation Compose restores the back stack after process death by itself; SwiftUI does not, so the path of this stack was persisted in a `@SceneStorage` Data? (navigationPathData), restored in `.onAppear` while the stack is still empty and saved in `.onChange`, and `HomeViewScreenRoute` became `Codable`. A route enum case added later must keep Codable payloads; the `.onChange(of:) { _, newValue in }` form needs iOS 17. Pass `--no-state-restoration` to leave the stack unrestored.
- **[Medium]** NavHost -> NavigationStack — Compose's NavHost route graph was translated into a NavigationStack with a generated Route enum and one .navigationDestination(for:) case per composable("...") route — verify the graph shape (start route, nesting) matches; navigate()/popBackStack() calls are reported separately.
- **[Medium]** Scaffold(topBar = TopAppBar) -> NavigationStack + .navigationTitle/.toolbar — Compose's Scaffold with a top TopAppBar (this tool's own forward-direction shape for a NavigationStack with .navigationTitle/.toolbar) was rewritten back to SwiftUI's real .navigationTitle/.toolbar { ToolbarItem(placement:) { ... } } — verify each toolbar item's icon/action and the title's styling; multiple original leading/trailing items were bucketed into ONE ToolbarItem per placement each, matching the forward direction's own bucketing.
- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** TitleRowScreen -> TitleRowScreenView call — `TitleRowScreen(...)` calls another composable in this project that itself got generated as `TitleRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `TitleRowScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** ButtonRowScreen -> ButtonRowScreenView call — `ButtonRowScreen(...)` calls another composable in this project that itself got generated as `ButtonRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `ButtonRowScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** navigate() call — navController.navigate("detailView") was translated to navigationPath.append(.detailView) — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Icon tint — `tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f)` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(16.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** navigate() call — navController.navigate("detailView2") was translated to navigationPath.append(.detailView2) — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** MovieRowScreen -> MovieRowScreenView call — `MovieRowScreen(...)` calls another composable in this project that itself got generated as `MovieRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `MovieRowScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Icon tint — `tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f)` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(16.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** LinkRowScreen -> LinkRowScreenView call — `LinkRowScreen(...)` calls another composable in this project that itself got generated as `LinkRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `LinkRowScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** MovieRowScreen -> MovieRowScreenView call — `MovieRowScreen(...)` calls another composable in this project that itself got generated as `MovieRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `MovieRowScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** TitleRowScreen -> TitleRowScreenView call — `TitleRowScreen(...)` calls another composable in this project that itself got generated as `TitleRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `TitleRowScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** FadeRowScreen -> FadeRowScreenView call — `FadeRowScreen(...)` calls another composable in this project that itself got generated as `FadeRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `FadeRowScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** TitleRowScreen -> TitleRowScreenView call — `TitleRowScreen(...)` calls another composable in this project that itself got generated as `TitleRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `TitleRowScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** TitleRowScreen -> TitleRowScreenView call — `TitleRowScreen(...)` calls another composable in this project that itself got generated as `TitleRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `TitleRowScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .navigationTitle modifier — Recovered from a Compose Scaffold's TopAppBar title argument — verify the text still matches what you want shown in the navigation bar.
- **[Medium]** DetailViewScreen -> DetailViewScreenView call — `DetailViewScreen(...)` calls another composable in this project that itself got generated as `DetailViewScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `DetailViewScreenView`'s own parameters were generated).
- **[Medium]** DetailViewScreen -> DetailViewScreenView call — `DetailViewScreen(...)` calls another composable in this project that itself got generated as `DetailViewScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `DetailViewScreenView`'s own parameters were generated).
- **[Medium]** Parser note — `for (movie in movies)` loop was preserved structurally — verify SwiftUI ForEach iteration semantics.
- **[Medium]** Parser note — Conditional composable (`if (count > 0)`) was preserved structurally — verify the condition and branches compile as translated.

## LinkRowScreen  _(from `app/src/main/java/com/onenative/e299/screens/LinkRowScreen.kt`)_

Generated: `LinkRowScreenView.swift`

- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** TitleRowScreen -> TitleRowScreenView call — `TitleRowScreen(...)` calls another composable in this project that itself got generated as `TitleRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `TitleRowScreenView`'s own parameters were generated).
- **[Medium]** DetailViewScreen -> DetailViewScreenView call — `DetailViewScreen(...)` calls another composable in this project that itself got generated as `DetailViewScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `DetailViewScreenView`'s own parameters were generated).

## MovieRowScreen  _(from `app/src/main/java/com/onenative/e299/screens/MovieRowScreen.kt`)_

Generated: `MovieRowScreenView.swift`

- **[Medium]** Icon -> Image(systemName:) — `Icon(if (movie.score > 0.5) Icons.Default.Star else Icons.Default.StarBorder)` is the SF Symbol named by `movie.score > 0.5 ? "star.fill" : "star"` — verify visually, symbol shapes aren't pixel-identical to Material icons.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.

## PlainViewScreen  _(from `app/src/main/java/com/onenative/e299/screens/PlainViewScreen.kt`)_

Generated: `PlainViewScreenView.swift`

- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** MovieRowScreen -> MovieRowScreenView call — `MovieRowScreen(...)` calls another composable in this project that itself got generated as `MovieRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `MovieRowScreenView`'s own parameters were generated).
- **[Medium]** Parser note — `items(movies, ...)` was preserved structurally as ForEach — verify SwiftUI ForEach iteration semantics.

## SecondViewScreen  _(from `app/src/main/java/com/onenative/e299/screens/SecondViewScreen.kt`)_

Generated: `SecondViewScreenView.swift`

- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** MovieRowScreen -> MovieRowScreenView call — `MovieRowScreen(...)` calls another composable in this project that itself got generated as `MovieRowScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `MovieRowScreenView`'s own parameters were generated).
- **[Medium]** Parser note — `items(movies, ...)` was preserved structurally as ForEach — verify SwiftUI ForEach iteration semantics.

## SwitchRowScreen  _(from `app/src/main/java/com/onenative/e299/screens/SwitchRowScreen.kt`)_

Generated: `SwitchRowScreenView.swift`

- **[Medium]** Switch -> Toggle — Compose's Switch has no built-in label, so an empty placeholder title was used here — fill in real text. The binding was taken from the `checked` argument; verify `onCheckedChange` only flipped that same value (OneNative didn't re-parse its body).

## TheAppRootViewScreen  _(from `app/src/main/java/com/onenative/e299/screens/TheAppRootViewScreen.kt`)_

Generated: `TheAppRootViewScreenView.swift`

- **[Medium]** Scaffold(bottomBar = NavigationBar) -> TabView — Compose's Scaffold with a bottom NavigationBar and a when-switch over the selected tab (this tool's own forward-direction shape for a TabView, and also Compose's own standard bottom-navigation idiom in its own right) was rewritten back to SwiftUI's TabView { ... } — verify each tab's icon/label resolved correctly and tab switching still works.
- **[Medium]** HomeViewScreen -> HomeViewScreenView call — `HomeViewScreen(...)` calls another composable in this project that itself got generated as `HomeViewScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeViewScreenView`'s own parameters were generated).
- **[Medium]** .tabItem modifier — Recovered from a Compose NavigationBarItem's icon/label arguments — verify the icon resolved to the correct SF Symbol and the label text is still accurate.
- **[Medium]** SecondViewScreen -> SecondViewScreenView call — `SecondViewScreen(...)` calls another composable in this project that itself got generated as `SecondViewScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `SecondViewScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .tabItem modifier — Recovered from a Compose NavigationBarItem's icon/label arguments — verify the icon resolved to the correct SF Symbol and the label text is still accurate.
- **[Medium]** PlainViewScreen -> PlainViewScreenView call — `PlainViewScreen(...)` calls another composable in this project that itself got generated as `PlainViewScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `PlainViewScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .tabItem modifier — Recovered from a Compose NavigationBarItem's icon/label arguments — verify the icon resolved to the correct SF Symbol and the label text is still accurate.
- **[Medium]** FormViewScreen -> FormViewScreenView call — `FormViewScreen(...)` calls another composable in this project that itself got generated as `FormViewScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `FormViewScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .tabItem modifier — Recovered from a Compose NavigationBarItem's icon/label arguments — verify the icon resolved to the correct SF Symbol and the label text is still accurate.

## TitleRowScreen  _(from `app/src/main/java/com/onenative/e299/screens/TitleRowScreen.kt`)_

Generated: `TitleRowScreenView.swift`

No review items — every construct used was a direct, unambiguous mapping.

## E299Theme  _(from `app/src/main/java/com/onenative/e299/ui/theme/Theme.kt`)_

Generated: `E299ThemeView.swift`

- **[Medium]** content parameter — Compose's trailing-content-lambda parameter `content: @Composable () -> Unit` was recognized as this composable's own child-content builder — the struct was made generic (`<Content: View>`) with `content` declared `@ViewBuilder`; verify every call site now supplies a trailing closure (`E299ThemeView { ... }`) instead of passing a value positionally.
- **[Low]** colorScheme property — Local value `val colorScheme = when {
        dynamicColor && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S -> {
            val context = LocalContext.current
            if (darkTheme) dynamicDarkColorScheme(context) else dynamicLightColorScheme(context)
        }
        darkTheme -> DarkColorScheme
        else -> LightColorScheme
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `colorScheme` are at least declared; replace its type and add the real logic manually.
- **[Medium]** MaterialTheme wrapper — Compose's MaterialTheme has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color scheme/typography with environment modifiers (.tint(), custom Font) manually.
- **[Low]** content view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** WindowColors: composable not written — The composable `WindowColors` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `WindowColors`. Write it by hand if the app should show it.

## MovieRowScreen  _(from `app/src/main/java/com/onenative/e299/screens/MovieRowScreen.kt`)_

Generated: `MovieRowScreen.swift`

- **[Medium]** Movie: data class → struct — `Movie` (from app/src/main/java/com/onenative/e299/screens/MovieRowScreen.kt) was declared as a Swift struct with its stored properties.

## MovieRowScreen  _(from `app/src/main/java/com/onenative/e299/screens/MovieRowScreen.kt`)_

Generated: `MovieRowScreenClasses.swift`

- **[Medium]** movies: top-level val → let — `movies` (from app/src/main/java/com/onenative/e299/screens/MovieRowScreen.kt) was declared in Swift because the generated Swift refers to it.

