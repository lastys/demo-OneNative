# OneNative Conversion Report

Target platform: **Android**
Screens converted: **17**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** WindowGroup(id: "addFlower") -> AddFlowerActivity — The scene's root view `EmptyView` isn't one of the translated screens, so no Activity was generated — `openWindow(id: "addFlower")` call sites reference `AddFlowerActivity`, which must be created manually.
- **[Low]** WindowGroup(id: "flowerDetail") -> FlowerDetailActivity — The scene's root view `EmptyView` isn't one of the translated screens, so no Activity was generated — `openWindow(id: "flowerDetail")` call sites reference `FlowerDetailActivity`, which must be created manually.
- **[Medium]** Asset images — 1 image set(s) were copied to res/drawable-*dpi (the highest scale of each, names lower-cased to [a-z0-9_]): rose.
- **[Medium]** App icon — AppIcon.appiconset (1024x1024) was copied as-is to res/mipmap-xxxhdpi/ic_launcher.png and named by `android:icon`; Android expects 192x192 there and OneNative cannot resize it, so the launcher scales it. No adaptive (foreground/background) icon is generated.
- **[Medium]** Unmapped assets — Not converted: AccentColor.colorset: no readable sRGB color; AppIcon.appiconset: appiconset assets are not converted.

## Deployment target

`minSdk = 33`.

- The source declares iOS 16, which maps to Android API 33 by release year.
- Device coverage: `minSdk = 33` follows the release year of iOS 16 (the table pairs each iOS major with the Android API level that shipped the same year), so Android devices older than that release are not supported. If the app must reach more devices, lower `minSdk` by hand in `app/build.gradle.kts` (the generated code itself runs on 24).

## RecyclerViewKotlinAppRootView  _(from `Sources/RecyclerViewKotlin/RecyclerViewKotlinApp.swift`)_

Generated: `RecyclerViewKotlinAppRootViewScreen.kt`

- **[Low]** Scaffold composable — Navigation architecture differs substantially between platforms — treat as a structural stub, not a translation.
- **[Medium]** ActivityMainView -> ActivityMainViewScreen call — `ActivityMainView(...)` calls another View in this project that itself got generated as `ActivityMainViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ActivityMainViewScreen`'s own parameters were generated).

## ActivityMainView  _(from `Sources/RecyclerViewKotlin/Screens/ActivityMainView.swift`)_

Generated: `ActivityMainViewScreen.kt`

- **[Medium]** flowersListViewModel: FlowersListViewModel ViewModel bridging — `@StateObject var flowersListViewModel` was translated structurally: `FlowersListViewModel`'s `@Published` properties became a generated ViewModel class exposing StateFlow, hoisted here via collectAsState(). Its methods, computed properties and other stored properties were translated into the ViewModel (published state read and written through the StateFlow); any that couldn't be are TODO(...) bodies, listed in their own note. Code outside the class that assigns a published property goes through its generated setter (`vm.tab = x` → `vm.setTab(x)`); in-place mutation from outside (`vm.items.append(x)`) isn't rewritten.
- **[Medium]** flowersItems initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Medium]** local functions of ActivityMainView: globals → top-level declarations — The top-level declarations of ActivityMainView.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** toolbar item — A `Unparsed` inside `.toolbar { }` isn't a recognized `ToolbarItem(placement:)` — it was skipped; add it to the TopAppBar manually.
- **[Low]** navigationBarTitleDisplayMode dropped — `.navigationBarTitleDisplayMode` styles a navigation title, but this route has no `.navigationTitle` / `.toolbar` to build a top bar from, so there is nothing to style — dropped.
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .topLeading` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Low]** navigationDestination modifier — Not converted: `navigationDestination` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** toolbarBackground modifier — Not converted: `toolbarBackground` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** toolbarBackground modifier — Not converted: `toolbarBackground` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** toolbarColorScheme modifier — Not converted: `toolbarColorScheme` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** FlowersListView -> FlowersListViewScreen call — `FlowersListView(...)` calls another View in this project that itself got generated as `FlowersListViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FlowersListViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Button(icon) -> IconButton — A SwiftUI Button whose label is just an SF Symbol is borderless on iOS (the symbol in the app tint, no fill); it became Compose's chromeless `IconButton` tinted with the theme's primary color (a symbol with its own `.foregroundStyle` keeps that color).
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .bottomTrailing` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(Circle())` became `clip(CircleShape)`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (56).dp, height = (56).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** onChange -> LaunchedEffect — SwiftUI's .onChange(of:) was rewritten to Compose's LaunchedEffect(key) { ... }, re-running whenever the watched value changes; the previous value is remembered, so it does not run when the view appears — verify the effect's timing matches (LaunchedEffect does not necessarily run on the exact same occasions onChange would, depending on the source's own logic).
- **[Medium]** Parser note — `@StateObject private var flowersListViewModel = FlowersListViewModel(dataSource: DataSource.getDataSource(Resources.main))` was translated structurally: `FlowersListViewModel` became a generated ViewModel — its `@Published` properties exposed as StateFlow (hoisted here via collectAsState()), its methods and other members translated into the class, with any that couldn't be translated left as TODO(...) bodies.

## AddFlowerLayoutView  _(from `Sources/RecyclerViewKotlin/Screens/AddFlowerLayoutView.swift`)_

Generated: `AddFlowerLayoutViewScreen.kt`

- **[Low]** toolbar item — A `Unparsed` inside `.toolbar { }` isn't a recognized `ToolbarItem(placement:)` — it was skipped; add it to the TopAppBar manually.
- **[Low]** navigationBarTitleDisplayMode dropped — `.navigationBarTitleDisplayMode` styles a navigation title, but this route has no `.navigationTitle` / `.toolbar` to build a top bar from, so there is nothing to style — dropped.
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Low]** toolbarBackground modifier — Not converted: `toolbarBackground` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** toolbarBackground modifier — Not converted: `toolbarBackground` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** toolbarColorScheme modifier — Not converted: `toolbarColorScheme` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** font modifier — SwiftUI's .font(.system(size: 34)) became a literal TextStyle (androidx.compose.ui.text.TextStyle(fontSize = 34.sp)) — size in sp (points and sp are not identical), `.rounded` has no Compose family and uses the default sans-serif; verify the look.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** overlay -> Box — Compose has no direct Modifier equivalent for SwiftUI's view-content .overlay — rewritten to a Box with the overlay content in a layer sized to the base view (matchParentSize), aligned via contentAlignment = Alignment.BottomCenter — verify sizing/z-order match.
- **[Medium]** TextField -> OutlinedTextField — SwiftUI's TextField(_:text:) binds via $var; translated to OutlinedTextField's value/onValueChange pair plus a label composable — verify the binding writes back correctly and the label placement matches.
- **[Medium]** background(Shape) -> background(color, shape) — The shape behind the view, `RoundedRectangle(cornerRadius: 4).fill(Color.gray.opacity(0.12))`, became `background(Color(0xFF8E8E93).copy(alpha = 0.12f), RoundedCornerShape((4).dp))` — verify its corners and line.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (62).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).
- **[Medium]** Rectangle -> shape Box — SwiftUI's Rectangle().fill(...) was rewritten to a Box filling all available space, clipped to RectangleShape and given that color as its background — verify sizing (typically constrained by a chained .frame(width:height:), which still applies correctly on top).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((1).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** overlay -> Box — Compose has no direct Modifier equivalent for SwiftUI's view-content .overlay — rewritten to a Box with the overlay content in a layer sized to the base view (matchParentSize), aligned via contentAlignment = Alignment.BottomCenter — verify sizing/z-order match.
- **[Medium]** TextField -> OutlinedTextField — SwiftUI's TextField(_:text:) binds via $var; translated to OutlinedTextField's value/onValueChange pair plus a label composable — verify the binding writes back correctly and the label placement matches.
- **[Medium]** background(Shape) -> background(color, shape) — The shape behind the view, `RoundedRectangle(cornerRadius: 4).fill(Color.gray.opacity(0.12))`, became `background(Color(0xFF8E8E93).copy(alpha = 0.12f), RoundedCornerShape((4).dp))` — verify its corners and line.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (62).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).
- **[Medium]** Rectangle -> shape Box — SwiftUI's Rectangle().fill(...) was rewritten to a Box filling all available space, clipped to RectangleShape and given that color as its background — verify sizing (typically constrained by a chained .frame(width:height:), which still applies correctly on top).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((1).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.bordered) was translated to a choice of Compose composable (FilledTonalButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .center` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.width((240).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Low]** textCase modifier — Not converted: `textCase` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.

## FlowerItemView  _(from `Sources/RecyclerViewKotlin/Screens/FlowerItemView.swift`)_

Generated: `FlowerItemViewScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxHeight() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .center` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (48).dp, height = (48).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** font modifier — SwiftUI's .font(.system(size: 24)) became a literal TextStyle (androidx.compose.ui.text.TextStyle(fontSize = 24.sp)) — size in sp (points and sp are not identical), `.rounded` has no Compose family and uses the default sans-serif; verify the look.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxHeight().wrapContentHeight(Alignment.CenterVertically) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## FlowersListView  _(from `Sources/RecyclerViewKotlin/Screens/FlowersListView.swift`)_

Generated: `FlowersListViewScreen.kt`

- **[Medium]** LazyRow composable — SwiftUI's LazyHStack scrolls only inside a ScrollView; Compose's LazyRow scrolls by itself, so the two are written as one LazyRow and must not be put inside another scroll of the same direction (Compose throws when it is shown). Verify the scroll position and the padding.
- **[Medium]** HeaderItemView -> HeaderItemViewScreen call — `HeaderItemView(...)` calls another View in this project that itself got generated as `HeaderItemViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HeaderItemViewScreen`'s own parameters were generated).
- **[Medium]** ForEach item identity — SwiftUI's `id: \.offset` was dropped: `items(...)` is written without a `key`, because Compose throws when two items have the same one. Add `key = { ... }` if the ids are unique and the rows keep state or move.
- **[Medium]** FlowerItemView -> FlowerItemViewScreen call — `FlowerItemView(...)` calls another View in this project that itself got generated as `FlowerItemViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FlowerItemViewScreen`'s own parameters were generated).
- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** LazyVGrid in a shared ScrollView — The LazyVGrid is not the only content of a ScrollView of one axis, and a Compose lazy list cannot be inside a scroll modifier of its own direction, so it was written as a plain Column of Rows: every row is composed at once. For a long list, make the whole ScrollView one lazy list, with the other views as items of it.
- **[Medium]** Column composable — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** HeaderItemView -> HeaderItemViewScreen call — `HeaderItemView(...)` calls another View in this project that itself got generated as `HeaderItemViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HeaderItemViewScreen`'s own parameters were generated).
- **[Medium]** ForEach item identity — SwiftUI's `id: \.offset` was dropped: `items(...)` is written without a `key`, because Compose throws when two items have the same one. Add `key = { ... }` if the ids are unique and the rows keep state or move.
- **[Medium]** FlowerItemView -> FlowerItemViewScreen call — `FlowerItemView(...)` calls another View in this project that itself got generated as `FlowerItemViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FlowerItemViewScreen`'s own parameters were generated).
- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** listStyle modifier — Compose's LazyColumn has no list-style concept to map to — SwiftUI's list style variants (.plain/.grouped/.insetGrouped/etc.) mostly control background/section-spacing visuals that Compose's LazyColumn doesn't replicate automatically; dropped rather than guessed at — port any visual differences manually.
- **[Low]** environment modifier — Not converted: `environment` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** HeaderItemView -> HeaderItemViewScreen call — `HeaderItemView(...)` calls another View in this project that itself got generated as `HeaderItemViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HeaderItemViewScreen`'s own parameters were generated).
- **[Low]** listRowBackground modifier — Not converted: `listRowBackground` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** listRowBackground modifier — Not converted: `listRowBackground` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** ForEach item identity — SwiftUI's `id: \.offset` was dropped: `items(...)` is written without a `key`, because Compose throws when two items have the same one. Add `key = { ... }` if the ids are unique and the rows keep state or move.
- **[Medium]** FlowerItemView -> FlowerItemViewScreen call — `FlowerItemView(...)` calls another View in this project that itself got generated as `FlowerItemViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FlowerItemViewScreen`'s own parameters were generated).
- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Low]** listRowBackground modifier — Not converted: `listRowBackground` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** Parser note — `ForEach(Array(items.enumerated()), ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — `ForEach(Array(items.enumerated()), ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — `ForEach(Array(items.enumerated()), ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — Conditional view (`if columns > 1`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if horizontal`) was preserved structurally — verify the condition and branches compile as translated.

## HeaderItemView  _(from `Sources/RecyclerViewKotlin/Screens/HeaderItemView.swift`)_

Generated: `HeaderItemViewScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** font modifier — SwiftUI's .font(.system(size: 48)) became a literal TextStyle (androidx.compose.ui.text.TextStyle(fontSize = 48.sp)) — size in sp (points and sp are not identical), `.rounded` has no Compose family and uses the default sans-serif; verify the look.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** font modifier — SwiftUI's .font(.system(size: 20)) became a literal TextStyle (androidx.compose.ui.text.TextStyle(fontSize = 20.sp)) — size in sp (points and sp are not identical), `.rounded` has no Compose family and uses the default sans-serif; verify the look.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** fontWeight modifier — SwiftUI's .fontWeight(.medium) was mapped to FontWeight.Medium.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** font modifier — SwiftUI's .font(.system(size: 20)) became a literal TextStyle (androidx.compose.ui.text.TextStyle(fontSize = 20.sp)) — size in sp (points and sp are not identical), `.rounded` has no Compose family and uses the default sans-serif; verify the look.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** fontWeight modifier — SwiftUI's .fontWeight(.medium) was mapped to FontWeight.Medium.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## DataSourceClasses  _(from `Sources/RecyclerViewKotlin/Screens/DataSourceClasses.swift`)_

Generated: `DataSourceClasses.kt`

- **[Low]** DataSource: class → class — `DataSource` (from Sources/RecyclerViewKotlin/Screens/DataSourceClasses.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: init(...) (it does more than assign values to properties). Also: its constructor takes the properties without defaults, in declaration order.

## FlowerDetailViewModel  _(from `Sources/RecyclerViewKotlin/Screens/FlowerDetailViewModel.swift`)_

Generated: `FlowerDetailViewModel.kt`

- **[Low]** Type not translated (Sources/RecyclerViewKotlin/Screens/FlowerDetailViewModel.swift:5) — `FlowerDetailViewModel` (an `ObservableObject`) isn't translated — no converted SwiftUI screen holds it as a ViewModel OneNative can write; declare its Kotlin class by hand

## FlowersClasses  _(from `Sources/RecyclerViewKotlin/Screens/FlowersClasses.swift`)_

Generated: `FlowersClasses.kt`

- **[Medium]** top-level declarations in Sources/RecyclerViewKotlin/Screens/FlowersClasses.swift: globals → top-level declarations — The top-level declarations of Sources/RecyclerViewKotlin/Screens/FlowersClasses.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## FlowersListViewModel  _(from `Sources/RecyclerViewKotlin/Screens/FlowersListViewModel.swift`)_

Generated: `FlowersListViewModel_Screens.kt`

- **[Low]** FlowersListViewModel: extension → extension members — `FlowersListViewModel` (from Sources/RecyclerViewKotlin/Screens/FlowersListViewModel.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: static func make (Kotlin extensions can't add static members).
- **[Low]** Not in the output: `make` of `extension FlowersListViewModel` (Sources/RecyclerViewKotlin/Screens/FlowersListViewModel.swift:24) — no Kotlin function or property has this name; check that what the app does with it is in the output, or write it by hand

## ViewModelTypes  _(from `Sources/RecyclerViewKotlin/Screens/ViewModelTypes.swift`)_

Generated: `ViewModelTypes.kt`

- **[Medium]** Flower: struct → data class — `Flower` (from Sources/RecyclerViewKotlin/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).

## FlowersListViewModel  _(from `Sources/RecyclerViewKotlin/Screens/FlowersListViewModel.swift`)_

Generated: `FlowersListViewModel.kt`

- **[Low]** FlowersListViewModel ViewModel members — These parts of `FlowersListViewModel` couldn't be translated and are `TODO("port from Swift")` stubs (or comments) with the Swift kept alongside — calling one throws until it's ported: the property `flowersLiveData` (the type `LiveData`) — kept as `Any?` = null; `insertFlower` (the name `Int64`).
- **[Medium]** FlowersListViewModel dependencies — `FlowersListViewModel` takes `DataSource` through its constructor and a `FlowersListViewModel.factory(...)` ViewModelProvider.Factory. The dependency graph itself isn't generated: fill in the `TODO()` providers in AppDependencies.kt with real implementations.

## AppDependencies  _(from ``)_

Generated: `AppDependencies.kt`

- **[Low]** AppDependencies: crashes when the screen opens — This app crashes when the screen opens: `dataSource()` (a `DataSource`) is still `TODO("provide a DataSource implementation")` (needed by `FlowersListViewModel`). The Swift source builds these dependencies in no way the converter can reproduce (a variable, an `@Environment` value, a type that doesn't conform to the dependency, arguments that aren't constructions), so creating the ViewModel throws `NotImplementedError`. Return a real implementation in AppDependencies.kt before running.

## OneNativeOpacity  _(from ``)_

Generated: `OneNativeOpacity.kt`

- **[Medium]** Color.opacity — SwiftUI's `opacity(_:)` of a colour multiplies the transparency it has.

## OneNativeActivityResults  _(from ``)_

Generated: `OneNativeActivityResults.kt`

- **[Medium]** OneNativeActivityResult — The result code and the extras a started screen gave back, as the iOS app kept them.

## OneNativeResources  _(from ``)_

Generated: `OneNativeResources.kt`

- **[Medium]** Resources — The app's strings by their name, as the iOS app read them: a name the app has no string for is given back.

## OneNativeAppContext  _(from ``)_

Generated: `OneNativeAppContext.kt`

- **[Medium]** Application context — Code that reaches an app-wide service without a context in Swift (a SwiftData container) reads the application's context from `OneNativeAppContext`, set first by the generated Application class.

