# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **8**

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- The source declares `minSdk = 24`, which maps to iOS 10 by release year; `IPHONEOS_DEPLOYMENT_TARGET` stays at the 16.0 default.
- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## BoxesViewScreen  _(from `app/src/main/java/com/onenative/original/screens/BoxesViewScreen.kt`)_

Generated: `BoxesViewScreenView.swift`

- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** RxSwift package — The Swift imports RxSwift (the iOS originals of the Rx types that the Android support library emulates), so the Xcode project depends on the RxSwift package (https://github.com/ReactiveX/RxSwift.git, from 6.0.0). Xcode resolves it when the project is opened, which needs network access then. The package reference was written from Xcode 15's project format and has not been opened in Xcode.

## RecipesViewScreen  _(from `app/src/main/java/com/onenative/original/screens/RecipesViewScreen.kt`)_

Generated: `RecipesViewScreenView.swift`

- **[Medium]** navigation state not restored — The Android NavHost restored its back stack after the app was killed in the background (Navigation Compose saves it by default), but the NavigationStack for `RecipesViewScreenRoute` is not restored on iOS: a destination reads `selectedRecipe!`, a state of the root screen that is not kept, so a restored path would close the app. After a relaunch the app opens on the root screen; make the payload Codable and persist the path in a `@SceneStorage` Data? by hand to match Android.
- **[Medium]** recipes initial value — Swift has no `listOf(...)`/`arrayOf(...)` collection syntax — rewrote Kotlin's factory call to a bracket array literal `[e1, e2, ...]`; verify the element type is inferred correctly.
- **[Medium]** NavHost -> NavigationStack — Compose's NavHost route graph was translated into a NavigationStack with a generated Route enum and one .navigationDestination(for:) case per composable("...") route — verify the graph shape (start route, nesting) matches; navigate()/popBackStack() calls are reported separately.
- **[Medium]** Scaffold(topBar = TopAppBar) -> NavigationStack + .navigationTitle/.toolbar — Compose's Scaffold with a top TopAppBar (this tool's own forward-direction shape for a NavigationStack with .navigationTitle/.toolbar) was rewritten back to SwiftUI's real .navigationTitle/.toolbar { ToolbarItem(placement:) { ... } } — verify each toolbar item's icon/action and the title's styling; multiple original leading/trailing items were bucketed into ONE ToolbarItem per placement each, matching the forward direction's own bucketing.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** navigate() call — navController.navigate("recipeView") was translated to navigationPath.append(.recipeView) — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Icon tint — `tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f)` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(16.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** navigate() call — navController.navigate("boxesView") was translated to navigationPath.append(.boxesView) — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Icon tint — `tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f)` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(16.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** navigate() call — navController.navigate("shopView") was translated to navigationPath.append(.shopView) — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Icon tint — `tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f)` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(16.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Low]** OneNativeActionSheet view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .navigationTitle modifier — Recovered from a Compose Scaffold's TopAppBar title argument — verify the text still matches what you want shown in the navigation bar.
- **[Medium]** .toolbar modifier — Recovered from a Compose Scaffold's TopAppBar navigationIcon/actions arguments — verify each toolbar item's icon/action still fires correctly and the leading/trailing placement matches the original intent.
- **[Medium]** RecipeViewScreen -> RecipeViewScreenView call — `RecipeViewScreen(...)` calls another composable in this project that itself got generated as `RecipeViewScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `RecipeViewScreenView`'s own parameters were generated).
- **[Medium]** BoxesViewScreen -> BoxesViewScreenView call — `BoxesViewScreen(...)` calls another composable in this project that itself got generated as `BoxesViewScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `BoxesViewScreenView`'s own parameters were generated).
- **[Medium]** ShopViewScreen -> ShopViewScreenView call — `ShopViewScreen(...)` calls another composable in this project that itself got generated as `ShopViewScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `ShopViewScreenView`'s own parameters were generated).
- **[Medium]** Parser note — `for (recipe in cheapest)` loop was preserved structurally — verify SwiftUI ForEach iteration semantics.
- **[Medium]** Parser note — Conditional composable (`if (isSorting)`) was preserved structurally — verify the condition and branches compile as translated.

## RecipeViewScreen  _(from `app/src/main/java/com/onenative/original/screens/RecipeViewScreen.kt`)_

Generated: `RecipeViewScreenView.swift`

- **[Low]** OneNativeNumberField view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** OneNativeGeometryReader view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** .position modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.

## ShopViewScreen  _(from `app/src/main/java/com/onenative/original/screens/ShopViewScreen.kt`)_

Generated: `ShopViewScreenView.swift`

- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** CompositionLocalProvider wrapper — Compose's CompositionLocalProvider has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate the provided environment value manually (e.g. a custom SwiftUI EnvironmentKey) if its children actually depend on it.
- **[Medium]** Switch -> Toggle — Compose's Switch has no built-in label, so an empty placeholder title was used here — fill in real text. The binding was taken from the `checked` argument; verify `onCheckedChange` only flipped that same value (OneNative didn't re-parse its body).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:) with the plain button style; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** Parser note — `for (fruit in fruits)` loop was preserved structurally — verify SwiftUI ForEach iteration semantics.
- **[Low]** Parser note — `horizontalArrangement = Arrangement.SpaceBetween` was not translated — only Arrangement.spacedBy(...) round-trips to SwiftUI spacing.
- **[Medium]** Parser note — `for (number in 1..<21)` loop was preserved structurally — verify SwiftUI ForEach iteration semantics.

## OriginalTheme  _(from `app/src/main/java/com/onenative/original/ui/theme/Theme.kt`)_

Generated: `OriginalThemeView.swift`

- **[Medium]** content parameter — Compose's trailing-content-lambda parameter `content: @Composable () -> Unit` was recognized as this composable's own child-content builder — the struct was made generic (`<Content: View>`) with `content` declared `@ViewBuilder`; verify every call site now supplies a trailing closure (`OriginalThemeView { ... }`) instead of passing a value positionally.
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

## RecipesViewScreen  _(from `app/src/main/java/com/onenative/original/screens/RecipesViewScreen.kt`)_

Generated: `RecipesViewScreen.swift`

- **[Medium]** Recipe: data class → struct — `Recipe` (from app/src/main/java/com/onenative/original/screens/RecipesViewScreen.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** RecipeSort: enum class → enum — `RecipeSort` (from app/src/main/java/com/onenative/original/screens/RecipesViewScreen.kt) was declared as a Swift enum with its cases.

## ProjectExtensions  _(from ``)_

Generated: `ProjectExtensions.swift`

- **[Low]** Extensions of project types -> ProjectExtensions.swift — The Kotlin extension properties and functions of ActionSheet are written as Swift extensions because the generated Swift calls them. A body that could not be translated is a `fatalError` stub with its Kotlin as a comment.

## DesignTokens  _(from ``)_

Generated: `DesignTokens.swift`

No review items — every construct used was a direct, unambiguous mapping.

