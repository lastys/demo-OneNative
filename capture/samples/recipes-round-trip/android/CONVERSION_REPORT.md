# OneNative Conversion Report

Target platform: **Android**
Screens converted: **15**

## RecipesView  _(from `Sources/App.swift`)_

Generated: `RecipesViewScreen.kt`

- **[Medium]** Recipe: struct → data class — `Recipe` (from RecipesView.swift) was declared in Kotlin with its stored properties.
- **[Medium]** RecipeSort: enum → enum class — `RecipeSort` (from RecipesView.swift) was declared in Kotlin with its stored properties.
- **[Medium]** ActionSheet: extension → extension members — `ActionSheet` (from RecipesView.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** recipes initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Medium]** local functions of RecipesView: globals → top-level declarations — The top-level declarations of RecipesView.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** NavigationLink -> NavHost — This screen used lone NavigationLink(destination:) calls with no NavigationStack/.navigationDestination graph of their own, so OneNative synthesized a self-contained NavHost wrapping this screen's content as the start route and each destination as its own route — this gives the screen its own private nav stack instead of participating in the app's real shared navigation graph (if it has one); verify that's acceptable or wire these routes into the real graph manually.
- **[Medium]** navigationTitle (automatic) on the stack root -> LargeTopAppBar — iOS draws the first screen of a NavigationStack with a large title unless told otherwise, so the root got a `LargeTopAppBar` that collapses as the content scrolls (pushed screens keep the plain bar). Set `.navigationBarTitleDisplayMode(.inline)` on the root to keep it compact.
- **[Medium]** navigationBarTitleDisplayMode(.large) -> LargeTopAppBar — A large navigation title became a `LargeTopAppBar` with `TopAppBarDefaults.exitUntilCollapsedScrollBehavior()` wired to the Scaffold through `Modifier.nestedScroll`, so it collapses as the content scrolls like iOS's large title. The collapse only happens when the route's content scrolls (a LazyColumn or verticalScroll).
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.recipeView) was translated to navController.navigate("recipeView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.boxesView) was translated to navController.navigate("boxesView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.shopView) was translated to navController.navigate("shopView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** RecipeView -> RecipeViewScreen call — `RecipeView(...)` calls another View in this project that itself got generated as `RecipeViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `RecipeViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** BoxesView -> BoxesViewScreen call — `BoxesView(...)` calls another View in this project that itself got generated as `BoxesViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `BoxesViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** ShopView -> ShopViewScreen call — `ShopView(...)` calls another View in this project that itself got generated as `ShopViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ShopViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — `ForEach(cheapest, ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — 3 NavigationLink(destination:) use(s) inside this screen's own NavigationStack was translated structurally: the stack became a NavHost holding each destination as a route, which is the same self-contained stack the SwiftUI source declares.

## RecipeView  _(from `Sources/App.swift`)_

Generated: `RecipeViewScreen.kt`

- **[Medium]** TextField -> OutlinedTextField — SwiftUI's TextField(_:text:) binds via $var; translated to OutlinedTextField's value/onValueChange pair plus a label composable — verify the binding writes back correctly and the label placement matches.
- **[Medium]** weight modifier
- **[Medium]** position -> Modifier.position — SwiftUI's `.position(x:y:)` puts the middle of the view at a point of the space it is given; the generated `OneNativeGeometryReader.kt` does the same.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.

## BoxesView  _(from `Sources/App.swift`)_

Generated: `BoxesViewScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** padding modifier — SwiftUI's bare .padding() applies the platform's own standard padding (not zero, which Compose's own all-defaults `Modifier.padding()` would otherwise mean) — mapped to a fixed 16.dp; verify it matches the reference design.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.End) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (120).dp, height = (60).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.

## ShopView  _(from `Sources/App.swift`)_

Generated: `ShopViewScreen.kt`

- **[Medium]** fruits initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** weight modifier
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.
- **[Medium]** Toggle -> Switch — Compose's Switch has no built-in label, so the Toggle's label was re-attached by wrapping it with the label in a Row instead of dropping it — verify spacing/alignment.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** Parser note — `ForEach(fruits, ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — `ForEach(1..<21, ...)` was preserved structurally — verify Compose iteration semantics.

## DesignTokens  _(from `Sources/App.swift`)_

Generated: `DesignTokens.kt`

- **[Medium]** Design tokens -> Color.Companion / TextStyle.Companion extensions — 1 theme token(s) from `extension Color` / `extension Font` were written to DesignTokens.kt: colors are snapshots of the asset-catalog values (a dark appearance follows `isSystemInDarkTheme()`; other appearance variants such as high contrast are ignored), font factories became `TextStyle.Companion` members. Verify the colors against the app — display-p3 assets were read as sRGB.

## OneNativeComputed  _(from ``)_

Generated: `OneNativeComputed.kt`

- **[Medium]** Computed properties of a view -> OneNativeComputed — A read-only computed property of a SwiftUI view is a local of its composable delegated to its getter (`val x: T by OneNativeComputed(::xGetter)`), read again on each use as Swift's getter is.

## OneNativeGeometryReader  _(from ``)_

Generated: `OneNativeGeometryReader.kt`

- **[Medium]** GeometryReader -> OneNativeGeometryReader — A `GeometryReader` whose proxy is handed on, or read by its frame or safe area, gives its content a `GeometryProxy` of the same members, in dp.

## OneNativeGeometry  _(from ``)_

Generated: `OneNativeGeometry.kt`

- **[Medium]** CGSize, CGPoint -> OneNativeGeometry — The CoreGraphics values a view computes with, in dp.

## OneNativeActionSheet  _(from ``)_

Generated: `OneNativeActionSheet.kt`

- **[Medium]** SwiftUI action sheet values -> OneNativeActionSheet — `ActionSheet` and `Alert.Button` are Kotlin types of the same names, and the sheet is a Compose ModalBottomSheet with one row per button, the cancel button last.

## OneNativeRowSelection  _(from ``)_

Generated: `OneNativeRowSelection.kt`

- **[Medium]** Row of a NavigationLink -> OneNativeRowSelection — The row a `NavigationLink(destination:)` was tapped in is kept in a remembered state, typed by Kotlin from the list's own collection, and read by the pushed screen.

## OneNativeNumberField  _(from ``)_

Generated: `OneNativeNumberField.kt`

- **[Medium]** TextField(value:format:) -> OneNativeNumberField — A text field of a number shows it in its format and reads what was typed when the user leaves the field or presses its button, as SwiftUI does.

## OneNativeNumbers  _(from ``)_

Generated: `OneNativeNumbers.kt`

- **[Medium]** NumberFormatter, number styles and Decimal -> OneNativeNumbers.kt — `Decimal` is `BigDecimal` with Swift's rounding; `NumberFormatter` and the number styles write their text with ICU, as Foundation does. Dividing a `Decimal` by zero throws here and is `NaN` in Swift.

## OneNativeDates  _(from ``)_

Generated: `OneNativeDates.kt`

- **[Medium]** date formatters and Calendar -> OneNativeDates.kt — Foundation's `Calendar`, `DateComponents` and date formatters. The text comes from ICU, as on iOS; the version of the device's language data can change a separator.

## OneNativeHaptics  _(from ``)_

Generated: `OneNativeHaptics.kt`

- **[Medium]** Feedback generators -> OneNativeHaptics — UIKit's selection, impact and notification feedback are short vibrations; the manifest asks for the VIBRATE permission.

## OneNativeAppContext  _(from ``)_

Generated: `OneNativeAppContext.kt`

- **[Medium]** Application context — Code that reaches an app-wide service without a context in Swift (a SwiftData container) reads the application's context from `OneNativeAppContext`, set first by the generated Application class.

