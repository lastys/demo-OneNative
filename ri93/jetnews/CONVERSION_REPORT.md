# OneNative Conversion Report

Target platform: **Android**
Screens converted: **92**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** Asset colors — 1 color(s) from the asset catalog became `support/AssetColors.kt` (`AssetColors.named("grey_base")`, light and dark); `UIColor(named:)` resolves through it.
- **[Medium]** Asset images — 16 vector (SVG or PDF) image set(s) became vector drawables in res/drawable: ic_account_circle, ic_add, ic_arrow_back, ic_bookmark, ic_bookmark_outline, ic_check, ic_home, ic_jetnews_logo, ic_jetnews_wordmark, ic_list_alt, ic_more_vert, ic_search, ic_share, ic_text_settings, ic_thumb_up, icon_post_background.
- **[Medium]** Asset images — 13 image set(s) were copied to res/drawable-*dpi (the highest scale of each, names lower-cased to [a-z0-9_]): placeholder_1_1, post_1, post_1_thumb, post_2, post_2_thumb, post_3, post_3_thumb, post_4, post_4_thumb, post_5, post_5_thumb, post_6, post_6_thumb.
- **[Medium]** App icon — AppIcon.appiconset (1024x1024) was copied as-is to res/mipmap-xxxhdpi/ic_launcher.png and named by `android:icon`; Android expects 192x192 there and OneNative cannot resize it, so the launcher scales it. No adaptive (foreground/background) icon is generated.
- **[Medium]** Unmapped assets — Not converted: AccentColor.colorset: no readable sRGB color; AppIcon.appiconset: appiconset assets are not converted.

## Deployment target

`minSdk = 33`.

- The source declares iOS 16, which maps to Android API 33 by release year.
- Device coverage: `minSdk = 33` follows the release year of iOS 16 (the table pairs each iOS major with the Android API level that shipped the same year), so Android devices older than that release are not supported. If the app must reach more devices, lower `minSdk` by hand in `app/build.gradle.kts` (the generated code itself runs on 24).

## JetNewsAppRootView  _(from `Sources/JetNews/JetNewsApp.swift`)_

Generated: `JetNewsAppRootViewScreen.kt`

- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** Parser note — Parsing stopped partway through a view body — the remainder was copied verbatim for manual review.

## JetNewsLogo  _(from `Sources/JetNews/Screens/AppDrawerClasses.swift`)_

Generated: `JetNewsLogoScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Low]** foregroundColor modifier — SwiftUI's .foregroundColor() applies to any view, but Compose's `color` parameter only exists on Text — attaching it to Image would be invalid Kotlin, so it was dropped here; wrap the affected content in one of those composables, or apply the equivalent styling another way, manually.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.width((8).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Low]** foregroundColor modifier — SwiftUI's .foregroundColor() applies to any view, but Compose's `color` parameter only exists on Text — attaching it to Image would be invalid Kotlin, so it was dropped here; wrap the affected content in one of those composables, or apply the equivalent styling another way, manually.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).

## AppDrawerView  _(from `Sources/JetNews/Screens/AppDrawerView.swift`)_

Generated: `AppDrawerViewScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** JetNewsLogo -> JetNewsLogoScreen call — `JetNewsLogo(...)` calls another View in this project that itself got generated as `JetNewsLogoScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JetNewsLogoScreen`'s own parameters were generated).
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Low]** background(Shape) not translated — The shape behind the view, `Capsule().fill(Color.accentColor.opacity((currentTopLevelKey == navigationItem.n…`, has a modifier with no counterpart in `background(color, shape)`, so it was left out; draw it by hand.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((56).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** Image composable — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Parser note — `ForEach(navigationItems, ...)` was preserved structurally — verify Compose iteration semantics.

## AppNavRailView  _(from `Sources/JetNews/Screens/AppNavRailView.swift`)_

Generated: `AppNavRailViewScreen.kt`

- **[Low]** EmptyView composable — Not in OneNative's component catalog — copied through as-is.

## AuthorAndReadTimeView  _(from `Sources/JetNews/Screens/AuthorAndReadTimeView.swift`)_

Generated: `AuthorAndReadTimeViewScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** font modifier — SwiftUI's .font(.callout) was mapped to MaterialTheme.typography.bodyMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.

## FavoriteButtonView  _(from `Sources/JetNews/Screens/FavoriteButtonView.swift`)_

Generated: `FavoriteButtonViewScreen.kt`

- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (48).dp, height = (48).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).

## HomeEntryContent  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `HomeEntryContentScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** HomeKey: struct → data class — `HomeKey` (from HomeEntryContent.swift) was declared in Kotlin with its stored properties.
- **[Medium]** top-level declarations in HomeEntryContent.swift: globals → top-level declarations — The top-level declarations of HomeEntryContent.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** homeViewModel: HomeViewModel ViewModel bridging — `@StateObject var homeViewModel` was translated structurally: `HomeViewModel`'s `@Published` properties became a generated ViewModel class exposing StateFlow, hoisted here via collectAsState(). Its methods, computed properties and other stored properties were translated into the ViewModel (published state read and written through the StateFlow); any that couldn't be are TODO(...) bodies, listed in their own note. Code outside the class that assigns a published property goes through its generated setter (`vm.tab = x` → `vm.setTab(x)`); in-place mutation from outside (`vm.items.append(x)`) isn't rewritten.
- **[Medium]** HomeScreenView -> HomeScreenViewScreen call — `HomeScreenView(...)` calls another View in this project that itself got generated as `HomeScreenViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HomeScreenViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — `@StateObject private var homeViewModel: HomeViewModel` was translated structurally: `HomeViewModel` became a generated ViewModel — its `@Published` properties exposed as StateFlow (hoisted here via collectAsState()), its methods and other members translated into the class, with any that couldn't be translated left as TODO(...) bodies.
- **[Low]** Not in the output: `homeEntry` of `extension EntryProviderScope` (Sources/JetNews/Screens/HomeScreensClasses.swift:6) — no Kotlin function or property has this name; check that what the app does with it is in the output, or write it by hand

## HomeEntryContentPlaceholder  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `HomeEntryContentPlaceholderScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** font modifier — SwiftUI's .font(.subheadline) was mapped to MaterialTheme.typography.titleSmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.

## HomeFeedScreen  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `HomeFeedScreenScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** HomeScreenWithList -> HomeScreenWithListScreen call — `HomeScreenWithList(...)` calls another View in this project that itself got generated as `HomeScreenWithListScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HomeScreenWithListScreen`'s own parameters were generated).
- **[Medium]** AnyView wrapper — SwiftUI's AnyView has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (AnyView only erases its content's static type at compile time; nothing about what actually renders changes).
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** PostList -> PostListScreen call — `PostList(...)` calls another View in this project that itself got generated as `PostListScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostListScreen`'s own parameters were generated).

## HomeScreenWithList  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `HomeScreenWithListScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling above the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** HomeTopAppBar -> HomeTopAppBarScreen call — `HomeTopAppBar(...)` calls another View in this project that itself got generated as `HomeTopAppBarScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HomeTopAppBarScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** LoadingContent -> LoadingContentScreen call — `LoadingContent(...)` calls another View in this project that itself got generated as `LoadingContentScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `LoadingContentScreen`'s own parameters were generated).
- **[Medium]** FullScreenLoading -> FullScreenLoadingScreen call — `FullScreenLoading(...)` calls another View in this project that itself got generated as `FullScreenLoadingScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FullScreenLoadingScreen`'s own parameters were generated).
- **[Medium]** Optional binding condition — Swift's `if let uiState = ...` was translated to a null check plus a force-unwrapped local — safe here since the check right above it already guarantees non-null, but this only handles a single, simple optional binding; verify that's really all the original condition was doing.
- **[Medium]** Optional binding condition — Swift's `if let uiState = ...` was translated to a null check plus a force-unwrapped local — safe here since the check right above it already guarantees non-null, but this only handles a single, simple optional binding; verify that's really all the original condition was doing.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** JetnewsSnackbarHostView -> JetnewsSnackbarHostViewScreen call — `JetnewsSnackbarHostView(...)` calls another View in this project that itself got generated as `JetnewsSnackbarHostViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JetnewsSnackbarHostViewScreen`'s own parameters were generated).
- **[Medium]** Color -> filled Box — SwiftUI's Color conforms to View directly (used as one, it fills all available space) — rewritten to a Box filling max size with that color as its background; verify sizing matches — a Color used inside an already-constrained parent (e.g. as an .overlay/.background's content) may not need the fillMaxSize() this adds by default.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (0).dp, height = (0).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** task -> LaunchedEffect — SwiftUI's .task was rewritten to Compose's LaunchedEffect(errorMessageText) { ... } — verify this runs/restarts at the intended time (LaunchedEffect restarts whenever its key changes, matching .task(id:)'s restart-on-id-change semantics; a plain .task with no id runs once per composition entry like .onAppear, and is auto-cancelled the same way SwiftUI cancels the underlying Task on disappearance).
- **[Medium]** Parser note — Conditional view (`if uiState.errorMessages.isEmpty`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if let uiState = uiState as? HomeUiState.NoPosts`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if let uiState = uiState as? HomeUiState.HasPosts`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if !uiState.errorMessages.isEmpty`) was preserved structurally — verify the condition and branches compile as translated.

## PostList  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `PostListScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** listStyle modifier — Compose's LazyColumn has no list-style concept to map to — SwiftUI's list style variants (.plain/.grouped/.insetGrouped/etc.) mostly control background/section-spacing visuals that Compose's LazyColumn doesn't replicate automatically; dropped rather than guessed at — port any visual differences manually.
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** Group wrapper modifiers — Group has 5 top-level children, so the modifier(s) chained onto Group itself (.listRowInsets, .listRowBackground) could not be reliably applied to all of them and were dropped — apply manually.
- **[Medium]** HomeSearch -> HomeSearchScreen call — `HomeSearch(...)` calls another View in this project that itself got generated as `HomeSearchScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HomeSearchScreen`'s own parameters were generated).
- **[Medium]** PostListTopSection -> PostListTopSectionScreen call — `PostListTopSection(...)` calls another View in this project that itself got generated as `PostListTopSectionScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostListTopSectionScreen`'s own parameters were generated).
- **[Medium]** PostListSimpleSection -> PostListSimpleSectionScreen call — `PostListSimpleSection(...)` calls another View in this project that itself got generated as `PostListSimpleSectionScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostListSimpleSectionScreen`'s own parameters were generated).
- **[Medium]** PostListPopularSection -> PostListPopularSectionScreen call — `PostListPopularSection(...)` calls another View in this project that itself got generated as `PostListPopularSectionScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostListPopularSectionScreen`'s own parameters were generated).
- **[Medium]** PostListHistorySection -> PostListHistorySectionScreen call — `PostListHistorySection(...)` calls another View in this project that itself got generated as `PostListHistorySectionScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostListHistorySectionScreen`'s own parameters were generated).
- **[Medium]** Parser note — Conditional view (`if showExpandedSearch`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if !postsFeed.recommendedPosts.isEmpty`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if !postsFeed.popularPosts.isEmpty && !showExpandedSearch`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if !postsFeed.recentPosts.isEmpty`) was preserved structurally — verify the condition and branches compile as translated.

## FullScreenLoading  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `FullScreenLoadingScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## HomeSearch  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `HomeSearchScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** TextField -> OutlinedTextField — SwiftUI's TextField(_:text:) binds via $var; translated to OutlinedTextField's value/onValueChange pair plus a label composable — verify the binding writes back correctly and the label placement matches.
- **[Medium]** onSubmit -> KeyboardActions — SwiftUI's .onSubmit was translated to KeyboardActions(onDone = { ... }) — the slot matching whichever ImeAction .submitLabel resolved (Done when no .submitLabel was present) — verify this fires at the intended time.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## HomeTopAppBar  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `HomeTopAppBarScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((64).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Low]** foregroundColor modifier — SwiftUI's .foregroundColor() applies to any view, but Compose's `color` parameter only exists on Text — attaching it to Image would be invalid Kotlin, so it was dropped here; wrap the affected content in one of those composables, or apply the equivalent styling another way, manually.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (48).dp, height = (48).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (48).dp, height = (48).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).

## LoadingContent  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `LoadingContentScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** refreshable -> PullToRefreshBox — SwiftUI's .refreshable was rewritten to Compose's Material3 PullToRefreshBox — verify the refresh body's suspend/coroutine behavior (only `await` was stripped; the call itself wasn't re-verified as a real Kotlin suspend function). PullToRefreshBox is experimental in Material3, so the screen function was annotated @OptIn(ExperimentalMaterial3Api::class).
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** Parser note — Conditional view (`if empty`) was preserved structurally — verify the condition and branches compile as translated.

## PostListHistorySection  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `PostListHistorySectionScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** PostCardHistory -> PostCardHistoryScreen call — `PostCardHistory(...)` calls another View in this project that itself got generated as `PostCardHistoryScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostCardHistoryScreen`'s own parameters were generated).
- **[Medium]** PostListDivider -> PostListDividerScreen call — `PostListDivider(...)` calls another View in this project that itself got generated as `PostListDividerScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostListDividerScreen`'s own parameters were generated).
- **[Medium]** Parser note — `ForEach(posts, ...)` was preserved structurally — verify Compose iteration semantics.

## PostListPopularSection  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `PostListPopularSectionScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** fillMaxHeight modifier
- **[Medium]** font modifier — SwiftUI's .font(.title3) was mapped to MaterialTheme.typography.titleLarge by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** Column composable — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** fixedSize modifier — SwiftUI's `.fixedSize`: the view has the size of its content, whatever room its parent offers.
- **[Medium]** PostCardPopularView -> PostCardPopularViewScreen call — `PostCardPopularView(...)` calls another View in this project that itself got generated as `PostCardPopularViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostCardPopularViewScreen`'s own parameters were generated).
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((16).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** PostListDivider -> PostListDividerScreen call — `PostListDivider(...)` calls another View in this project that itself got generated as `PostListDividerScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostListDividerScreen`'s own parameters were generated).
- **[Medium]** Parser note — `ForEach(posts, ...)` was preserved structurally — verify Compose iteration semantics.

## PostListSimpleSection  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `PostListSimpleSectionScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** PostCardSimple -> PostCardSimpleScreen call — `PostCardSimple(...)` calls another View in this project that itself got generated as `PostCardSimpleScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostCardSimpleScreen`'s own parameters were generated).
- **[Medium]** PostListDivider -> PostListDividerScreen call — `PostListDivider(...)` calls another View in this project that itself got generated as `PostListDividerScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostListDividerScreen`'s own parameters were generated).
- **[Medium]** Parser note — `ForEach(posts, ...)` was preserved structurally — verify Compose iteration semantics.

## PostListTopSection  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `PostListTopSectionScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** font modifier — SwiftUI's .font(.headline) was mapped to MaterialTheme.typography.titleMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** PostCardTopView -> PostCardTopViewScreen call — `PostCardTopView(...)` calls another View in this project that itself got generated as `PostCardTopViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostCardTopViewScreen`'s own parameters were generated).
- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** PostListDivider -> PostListDividerScreen call — `PostListDivider(...)` calls another View in this project that itself got generated as `PostListDividerScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostListDividerScreen`'s own parameters were generated).

## PostListDivider  _(from `Sources/JetNews/Screens/HomeScreensClasses.swift`)_

Generated: `PostListDividerScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Low]** foregroundColor modifier — SwiftUI's .foregroundColor() applies to any view, but Compose's `color` parameter only exists on Text — attaching it to Divider would be invalid Kotlin, so it was dropped here; wrap the affected content in one of those composables, or apply the equivalent styling another way, manually.

## HomeScreenView  _(from `Sources/JetNews/Screens/HomeScreenView.swift`)_

Generated: `HomeScreenViewScreen.kt`

- **[Medium]** homeViewModel: HomeViewModel ViewModel bridging — `@ObservedObject var homeViewModel` was translated structurally: `HomeViewModel`'s `@Published` properties became a generated ViewModel class exposing StateFlow, hoisted here via collectAsState(). Its methods, computed properties and other stored properties were translated into the ViewModel (published state read and written through the StateFlow); any that couldn't be are TODO(...) bodies, listed in their own note. Code outside the class that assigns a published property goes through its generated setter (`vm.tab = x` → `vm.setTab(x)`); in-place mutation from outside (`vm.items.append(x)`) isn't rewritten. Also pass a real instance down at whatever call site instantiates this composable (OneNative doesn't trace call sites across the composable hierarchy to wire this automatically).
- **[Medium]** HomeFeedScreen -> HomeFeedScreenScreen call — `HomeFeedScreen(...)` calls another View in this project that itself got generated as `HomeFeedScreenScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HomeFeedScreenScreen`'s own parameters were generated).
- **[Medium]** Parser note — `@ObservedObject var homeViewModel: HomeViewModel` was translated structurally: `HomeViewModel` became a generated ViewModel — its `@Published` properties exposed as StateFlow (hoisted here via collectAsState()), its methods and other members translated into the class, with any that couldn't be translated left as TODO(...) bodies.
- **[Low]** Parser note — `@StateObject private var snackbarHostState = SnackbarHostState()` was not translated — @StateObject has no direct Compose equivalent: it owns a reference-type ObservableObject, not a plain value — hoist a ViewModel and observe its state manually.

## InterestsEntryContent  _(from `Sources/JetNews/Screens/InterestsScreenClasses.swift`)_

Generated: `InterestsEntryContentScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** InterestsKey: struct → data class — `InterestsKey` (from InterestsEntryContent.swift) was declared in Kotlin with its stored properties.
- **[Low]** TabContent: class → class — `TabContent` (from InterestsEntryContent.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: 2 init(...) overloads. Also: its constructor takes the properties without defaults, in declaration order.
- **[Medium]** top-level declarations in InterestsEntryContent.swift: globals → top-level declarations — The top-level declarations of InterestsEntryContent.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** interestsViewModel: InterestsViewModel ViewModel bridging — `@StateObject var interestsViewModel` was translated structurally: `InterestsViewModel`'s `@Published` properties became a generated ViewModel class exposing StateFlow, hoisted here via collectAsState(). Its methods, computed properties and other stored properties were translated into the ViewModel (published state read and written through the StateFlow); any that couldn't be are TODO(...) bodies, listed in their own note. Code outside the class that assigns a published property goes through its generated setter (`vm.tab = x` → `vm.setTab(x)`); in-place mutation from outside (`vm.items.append(x)`) isn't rewritten.
- **[Medium]** InterestsScreenView -> InterestsScreenViewScreen call — `InterestsScreenView(...)` calls another View in this project that itself got generated as `InterestsScreenViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `InterestsScreenViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — `@StateObject private var interestsViewModel: InterestsViewModel` was translated structurally: `InterestsViewModel` became a generated ViewModel — its `@Published` properties exposed as StateFlow (hoisted here via collectAsState()), its methods and other members translated into the class, with any that couldn't be translated left as TODO(...) bodies.
- **[Low]** Not in the output: `interestsEntry` of `extension EntryProviderScope` (Sources/JetNews/Screens/InterestsScreenClasses.swift:6) — no Kotlin function or property has this name; check that what the app does with it is in the output, or write it by hand
- **[Low]** Not in the output: operator `==` of `TabContent` (Sources/JetNews/Screens/InterestsScreenClasses.swift:35) — `==` isn't translated: a Kotlin data class compares all its properties, any other class only whether both are the same object. Write an `equals` by hand when the Swift compares something else

## InterestScreenContent  _(from `Sources/JetNews/Screens/InterestsScreenClasses.swift`)_

Generated: `InterestScreenContentScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** InterestsTabRow -> InterestsTabRowScreen call — `InterestsTabRow(...)` calls another View in this project that itself got generated as `InterestsTabRowScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `InterestsTabRowScreen`'s own parameters were generated).
- **[Low]** foregroundColor modifier — SwiftUI's .foregroundColor() applies to any view, but Compose's `color` parameter only exists on Text — attaching it to Divider would be invalid Kotlin, so it was dropped here; wrap the affected content in one of those composables, or apply the equivalent styling another way, manually.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxHeight() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .top` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Low]** tabContent composable — Not in OneNative's component catalog — copied through as-is.
- **[Low]** Parser note — Parsing stopped partway through a view body — the remainder was copied verbatim for manual review.

## InterestsTabRow  _(from `Sources/JetNews/Screens/InterestsScreenClasses.swift`)_

Generated: `InterestsTabRowScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** InterestsTabRowContent -> InterestsTabRowContentScreen call — `InterestsTabRowContent(...)` calls another View in this project that itself got generated as `InterestsTabRowContentScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `InterestsTabRowContentScreen`'s own parameters were generated).
- **[Medium]** Column composable — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** InterestsTabRowContent -> InterestsTabRowContentScreen call — `InterestsTabRowContent(...)` calls another View in this project that itself got generated as `InterestsTabRowContentScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `InterestsTabRowContentScreen`'s own parameters were generated).
- **[Medium]** Parser note — Conditional view (`if isExpandedScreen == true`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if isExpandedScreen == false`) was preserved structurally — verify the condition and branches compile as translated.

## TabWithSections  _(from `Sources/JetNews/Screens/InterestsScreenClasses.swift`)_

Generated: `TabWithSectionsScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** Column composable — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** accessibilityAddTraits modifier — SwiftUI's `.accessibilityAddTraits`: talkBack reads the trait from the view's semantics.
- **[Medium]** font modifier — SwiftUI's .font(.headline) was mapped to MaterialTheme.typography.titleMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** InterestsAdaptiveContentLayout -> InterestsAdaptiveContentLayoutScreen call — `InterestsAdaptiveContentLayout(...)` calls another View in this project that itself got generated as `InterestsAdaptiveContentLayoutScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `InterestsAdaptiveContentLayoutScreen`'s own parameters were generated).
- **[Medium]** TopicItem -> TopicItemScreen call — `TopicItem(...)` calls another View in this project that itself got generated as `TopicItemScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `TopicItemScreen`'s own parameters were generated).
- **[Medium]** Parser note — `ForEach(sections, ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — `ForEach(topics, ...)` was preserved structurally — verify Compose iteration semantics.

## TabWithTopics  _(from `Sources/JetNews/Screens/InterestsScreenClasses.swift`)_

Generated: `TabWithTopicsScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** Column composable — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** InterestsAdaptiveContentLayout -> InterestsAdaptiveContentLayoutScreen call — `InterestsAdaptiveContentLayout(...)` calls another View in this project that itself got generated as `InterestsAdaptiveContentLayoutScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `InterestsAdaptiveContentLayoutScreen`'s own parameters were generated).
- **[Medium]** TopicItem -> TopicItemScreen call — `TopicItem(...)` calls another View in this project that itself got generated as `TopicItemScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `TopicItemScreen`'s own parameters were generated).
- **[Medium]** Parser note — `ForEach(topics, ...)` was preserved structurally — verify Compose iteration semantics.

## InterestsAdaptiveContentLayout  _(from `Sources/JetNews/Screens/InterestsScreenClasses.swift`)_

Generated: `InterestsAdaptiveContentLayoutScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.

## InterestsTabRowContent  _(from `Sources/JetNews/Screens/InterestsScreenClasses.swift`)_

Generated: `InterestsTabRowContentScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** ForEach item identity — SwiftUI's `id: \.offset` was dropped — this renders as a plain Kotlin for-loop, which has no per-item identity/diffing concept; wire up `items(..., key = { ... })` manually inside a LazyColumn/LazyRow if you need it.
- **[Medium]** overlay -> Box — Compose has no direct Modifier equivalent for SwiftUI's view-content .overlay — rewritten to a Box with the overlay content in a layer sized to the base view (matchParentSize), aligned via contentAlignment = Alignment.BottomCenter — verify sizing/z-order match.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (48).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** font modifier — SwiftUI's .font(.headline) was mapped to MaterialTheme.typography.titleMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Rectangle -> shape Box — SwiftUI's Rectangle().fill(...) was rewritten to a Box filling all available space, clipped to RectangleShape and given that color as its background — verify sizing (typically constrained by a chained .frame(width:height:), which still applies correctly on top).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((2).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Parser note — `ForEach(Array(tabContent.enumerated()), ...)` was preserved structurally — verify Compose iteration semantics.

## TopicItem  _(from `Sources/JetNews/Screens/InterestsScreenClasses.swift`)_

Generated: `TopicItemScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** accessibilityAddTraits modifier — SwiftUI's `.accessibilityAddTraits`: talkBack reads the trait from the view's semantics.
- **[Medium]** Image composable — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Low]** resizable modifier — Not converted: `resizable` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** scaledToFit modifier — Not converted: `scaledToFit` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** cornerRadius modifier — SwiftUI's .cornerRadius(4) was translated to clip(RoundedCornerShape(4.dp)) — verify the radius unit and that a plain rounded-rect clip is what was intended.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (56).dp, height = (56).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** font modifier — SwiftUI's .font(.headline) was mapped to MaterialTheme.typography.titleMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.width((16).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** SelectTopicButtonView -> SelectTopicButtonViewScreen call — `SelectTopicButtonView(...)` calls another View in this project that itself got generated as `SelectTopicButtonViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `SelectTopicButtonViewScreen`'s own parameters were generated).
- **[Low]** foregroundColor modifier — SwiftUI's .foregroundColor() applies to any view, but Compose's `color` parameter only exists on Text — attaching it to Divider would be invalid Kotlin, so it was dropped here; wrap the affected content in one of those composables, or apply the equivalent styling another way, manually.

## InterestsScreenView  _(from `Sources/JetNews/Screens/InterestsScreenView.swift`)_

Generated: `InterestsScreenViewScreen.kt`

- **[Medium]** interestsViewModel: InterestsViewModel ViewModel bridging — `@ObservedObject var interestsViewModel` was translated structurally: `InterestsViewModel`'s `@Published` properties became a generated ViewModel class exposing StateFlow, hoisted here via collectAsState(). Its methods, computed properties and other stored properties were translated into the ViewModel (published state read and written through the StateFlow); any that couldn't be are TODO(...) bodies, listed in their own note. Code outside the class that assigns a published property goes through its generated setter (`vm.tab = x` → `vm.setTab(x)`); in-place mutation from outside (`vm.items.append(x)`) isn't rewritten. Also pass a real instance down at whatever call site instantiates this composable (OneNative doesn't trace call sites across the composable hierarchy to wire this automatically).
- **[Medium]** InterestsScreenWithTabContentView -> InterestsScreenWithTabContentViewScreen call — `InterestsScreenWithTabContentView(...)` calls another View in this project that itself got generated as `InterestsScreenWithTabContentViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `InterestsScreenWithTabContentViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — `@ObservedObject var interestsViewModel: InterestsViewModel` was translated structurally: `InterestsViewModel` became a generated ViewModel — its `@Published` properties exposed as StateFlow (hoisted here via collectAsState()), its methods and other members translated into the class, with any that couldn't be translated left as TODO(...) bodies.
- **[Low]** Parser note — `@StateObject private var snackbarHostState = SnackbarHostState()` was not translated — @StateObject has no direct Compose equivalent: it owns a reference-type ObservableObject, not a plain value — hoist a ViewModel and observe its state manually.

## InterestsScreenWithTabContentView  _(from `Sources/JetNews/Screens/InterestsScreenWithTabContentView.swift`)_

Generated: `InterestsScreenWithTabContentViewScreen.kt`

- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling above the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((64).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** font modifier — SwiftUI's .font(.title3) was mapped to MaterialTheme.typography.titleLarge by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (48).dp, height = (48).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (48).dp, height = (48).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** InterestScreenContent -> InterestScreenContentScreen call — `InterestScreenContent(...)` calls another View in this project that itself got generated as `InterestScreenContentScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `InterestScreenContentScreen`'s own parameters were generated).
- **[Low]** SnackbarHost composable — Not in OneNative's component catalog — copied through as-is.

## JetnewsAppView  _(from `Sources/JetNews/Screens/JetnewsAppView.swift`)_

Generated: `JetnewsAppViewScreen.kt`

- **[Low]** JetnewsAppView: extension → extension members — `JetnewsAppView` (from JetnewsAppView.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: static func launched (Kotlin extensions can't add static members).
- **[Low]** JetnewsAppView: extension → extension members — `JetnewsAppView` (from JetnewsAppView.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: static func deepLinked (Kotlin extensions can't add static members).
- **[Low]** OneNativeDeepLinks: enum → enum class — `OneNativeDeepLinks` (from JetnewsAppView.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: a default value needing Swift type context (`[`); func backStack (the body uses `url.pathComponents` (Android's `pathSegments` has no leading "/", so indexes differ)).
- **[Medium]** Task{} -> actionScope.launch{} — A `Task { ... }` literal inside an action closure (a Button tap handler, .onTapGesture, etc.) was rewritten to `actionScope.launch { ... }` — `val actionScope = rememberCoroutineScope()` was hoisted to the top of this composable for it, since Compose's rememberCoroutineScope() can only be called from directly within the composable body, not from inside the action closure itself.
- **[Low]** Local value of a view — Local declaration `let isExpandedScreen: Bool = windowSizeClass == .regular` was not translated; what reads it needs it declared by hand.
- **[Medium]** JetnewsThemeView -> JetnewsThemeViewScreen call — `JetnewsThemeView(...)` calls another View in this project that itself got generated as `JetnewsThemeViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JetnewsThemeViewScreen`'s own parameters were generated).
- **[Low]** ModalNavigationDrawer composable — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** AppNavRailView -> AppNavRailViewScreen call — `AppNavRailView(...)` calls another View in this project that itself got generated as `AppNavRailViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `AppNavRailViewScreen`'s own parameters were generated).
- **[Medium]** JetnewsNavDisplayView -> JetnewsNavDisplayViewScreen call — `JetnewsNavDisplayView(...)` calls another View in this project that itself got generated as `JetnewsNavDisplayViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JetnewsNavDisplayViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — Conditional view (`if isExpandedScreen`) was preserved structurally — verify the condition and branches compile as translated.
- **[Low]** Parser note — `@Environment(\.horizontalSizeClass) private var windowSizeClass` was not translated — @Environment has no direct Compose equivalent: Compose's equivalent (a CompositionLocal) is read as `SomeLocal.current` inside the composable, not injected as a property — read it manually where needed.

## BookmarkButton  _(from `Sources/JetNews/Screens/JetnewsIconsClasses.swift`)_

Generated: `BookmarkButtonScreen.kt`

- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (48).dp, height = (48).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** accessibilityHint modifier — SwiftUI's `.accessibilityHint`: talkBack says the hint as what a double tap does ("double-tap to …").
- **[Medium]** Image composable — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Medium]** Image argument — Kotlin has no ternary operator — rewrote Swift's `cond ? a : b` to `if (cond) a else b`; verify both branches still read correctly.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.

## ShareButton  _(from `Sources/JetNews/Screens/JetnewsIconsClasses.swift`)_

Generated: `ShareButtonScreen.kt`

- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (48).dp, height = (48).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).

## TextSettingsButton  _(from `Sources/JetNews/Screens/JetnewsIconsClasses.swift`)_

Generated: `TextSettingsButtonScreen.kt`

- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (48).dp, height = (48).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).

## JetnewsNavDisplayView  _(from `Sources/JetNews/Screens/JetnewsNavDisplayView.swift`)_

Generated: `JetnewsNavDisplayViewScreen.kt`

- **[Low]** Local value of a view — Local declaration `let entryProvider: (NavKey) -> NavEntry<NavKey> = EntryProviderScope<NavKey>.pro…` was not translated; what reads it needs it declared by hand.
- **[Low]** NavDisplay composable — Not in OneNative's component catalog — copied through as-is.
- **[Low]** Parser note — `@ObservedObject private var oneNativeNavigation = OneNativeNavigation.shared   // the navigation state changes: entries are read again` was not translated — @ObservedObject has no direct Compose equivalent: it observes a reference-type ObservableObject, not a plain value — hoist a ViewModel and observe its state manually.

## JetnewsSnackbarHostView  _(from `Sources/JetNews/Screens/JetnewsSnackbarHostView.swift`)_

Generated: `JetnewsSnackbarHostViewScreen.kt`

- **[Low]** SnackbarHost composable — Not in OneNative's component catalog — copied through as-is.

## JetnewsThemeView  _(from `Sources/JetNews/Screens/JetnewsThemeView.swift`)_

Generated: `JetnewsThemeViewScreen.kt`

No review items — every construct used was a direct, unambiguous mapping.

## NewIntentEffectView  _(from `Sources/JetNews/Screens/NewIntentEffectView.swift`)_

Generated: `NewIntentEffectViewScreen.kt`

- **[Low]** EmptyView composable — Not in OneNative's component catalog — copied through as-is.

## PostCardPopularView  _(from `Sources/JetNews/Screens/PostCardPopularView.swift`)_

Generated: `PostCardPopularViewScreen.kt`

- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(RoundedRectangle(cornerRadius: 12))` became `clip(RoundedCornerShape((12).dp))`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.width((280).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** Image composable — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Low]** resizable modifier — Not converted: `resizable` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** scaledToFill modifier — Not converted: `scaledToFill` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((100).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().widthIn(min = (0).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** fillMaxHeight modifier
- **[Medium]** font modifier — SwiftUI's .font(.title2) was mapped to MaterialTheme.typography.headlineSmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxHeight() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** font modifier — SwiftUI's .font(.callout) was mapped to MaterialTheme.typography.bodyMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** font modifier — SwiftUI's .font(.footnote) was mapped to MaterialTheme.typography.bodySmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.

## PostCardHistory  _(from `Sources/JetNews/Screens/PostCardsClasses.swift`)_

Generated: `PostCardHistoryScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** PostImage -> PostImageScreen call — `PostImage(...)` calls another View in this project that itself got generated as `PostImageScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostImageScreen`'s own parameters were generated).
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** font modifier — SwiftUI's .font(.caption) was mapped to MaterialTheme.typography.labelMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** PostTitle -> PostTitleScreen call — `PostTitle(...)` calls another View in this project that itself got generated as `PostTitleScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostTitleScreen`'s own parameters were generated).
- **[Medium]** AuthorAndReadTimeView -> AuthorAndReadTimeViewScreen call — `AuthorAndReadTimeView(...)` calls another View in this project that itself got generated as `AuthorAndReadTimeViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `AuthorAndReadTimeViewScreen`'s own parameters were generated).
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (48).dp, height = (48).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).
- **[Medium]** alert -> AlertDialog — SwiftUI's .alert(_:isPresented:) was rewritten to a conditionally-shown Compose AlertDialog — verify each button's action/label and that the dismiss button (if two buttons were present) is the one actually intended as the cancel action (OneNative assumes source order: first = dismiss, last = confirm).

## PostCardSimple  _(from `Sources/JetNews/Screens/PostCardsClasses.swift`)_

Generated: `PostCardSimpleScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** accessibilityAction modifier — SwiftUI's .accessibilityAction { ... } was translated to Modifier.semantics { onClick { ...; true } } — Compose's real semantics property for the primary custom accessibility action a screen reader can invoke; verify it fires correctly.
- **[Medium]** PostImage -> PostImageScreen call — `PostImage(...)` calls another View in this project that itself got generated as `PostImageScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostImageScreen`'s own parameters were generated).
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** PostTitle -> PostTitleScreen call — `PostTitle(...)` calls another View in this project that itself got generated as `PostTitleScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostTitleScreen`'s own parameters were generated).
- **[Medium]** AuthorAndReadTimeView -> AuthorAndReadTimeViewScreen call — `AuthorAndReadTimeView(...)` calls another View in this project that itself got generated as `AuthorAndReadTimeViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `AuthorAndReadTimeViewScreen`'s own parameters were generated).
- **[Medium]** BookmarkButton -> BookmarkButtonScreen call — `BookmarkButton(...)` calls another View in this project that itself got generated as `BookmarkButtonScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `BookmarkButtonScreen`'s own parameters were generated).
- **[Medium]** accessibilityHidden modifier — SwiftUI's .accessibilityHidden(true) was translated to Modifier.clearAndSetSemantics {} — verify this node's children should ALSO be hidden from accessibility (clearAndSetSemantics hides the whole subtree, matching accessibilityHidden's own default behavior).

## PostImage  _(from `Sources/JetNews/Screens/PostCardsClasses.swift`)_

Generated: `PostImageScreen.kt`

- **[Medium]** Image composable — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Low]** resizable modifier — Not converted: `resizable` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** scaledToFit modifier — Not converted: `scaledToFit` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(RoundedRectangle(cornerRadius: 8))` became `clip(RoundedCornerShape((8).dp))`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (40).dp, height = (40).dp) with dp units appended automatically — verify the resulting layout matches.

## PostTitle  _(from `Sources/JetNews/Screens/PostCardsClasses.swift`)_

Generated: `PostTitleScreen.kt`

- **[Medium]** font modifier — SwiftUI's .font(.headline) was mapped to MaterialTheme.typography.titleMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.

## PostCardTopView  _(from `Sources/JetNews/Screens/PostCardTopView.swift`)_

Generated: `PostCardTopViewScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** Image composable — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Low]** resizable modifier — Not converted: `resizable` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** scaledToFill modifier — Not converted: `scaledToFill` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(RoundedRectangle(cornerRadius: 16))` became `clip(RoundedCornerShape((16).dp))`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (180).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().widthIn(min = (0).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((16).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** font modifier — SwiftUI's .font(.title3) was mapped to MaterialTheme.typography.titleLarge by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** font modifier — SwiftUI's .font(.subheadline) was mapped to MaterialTheme.typography.titleSmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** font modifier — SwiftUI's .font(.footnote) was mapped to MaterialTheme.typography.bodySmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.

## ParagraphView  _(from `Sources/JetNews/Screens/PostContentClasses.swift`)_

Generated: `ParagraphViewScreen.kt`

- **[Medium]** top-level declarations in ParagraphView.swift: globals → top-level declarations — The top-level declarations of ParagraphView.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** BulletParagraph -> BulletParagraphScreen call — `BulletParagraph(...)` calls another View in this project that itself got generated as `BulletParagraphScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `BulletParagraphScreen`'s own parameters were generated).
- **[Medium]** CodeBlockParagraph -> CodeBlockParagraphScreen call — `CodeBlockParagraph(...)` calls another View in this project that itself got generated as `CodeBlockParagraphScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `CodeBlockParagraphScreen`'s own parameters were generated).
- **[Low]** font modifier — `textStyle.merge(paragraphStyle)` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Low]** font modifier — `textStyle` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** Parser note — Conditional view (`if paragraph.type == ParagraphType.header`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if paragraph.type == ParagraphType.codeBlock`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if paragraph.type == ParagraphType.bullet`) was preserved structurally — verify the condition and branches compile as translated.

## PostHeaderImage  _(from `Sources/JetNews/Screens/PostContentClasses.swift`)_

Generated: `PostHeaderImageScreen.kt`

- **[Medium]** Image composable — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Low]** resizable modifier — Not converted: `resizable` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** scaledToFill modifier — Not converted: `scaledToFill` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(RoundedRectangle(cornerRadius: 16))` became `clip(RoundedCornerShape((16).dp))`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (180).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().widthIn(min = (0).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## PostMetadata  _(from `Sources/JetNews/Screens/PostContentClasses.swift`)_

Generated: `PostMetadataScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** accessibilityElement modifier — SwiftUI's `.accessibilityElement`: talkBack reads the views inside as one.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Low]** foregroundColor modifier — SwiftUI's .foregroundColor() applies to any view, but Compose's `color` parameter only exists on Text — attaching it to Image would be invalid Kotlin, so it was dropped here; wrap the affected content in one of those composables, or apply the equivalent styling another way, manually.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (40).dp, height = (40).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.width((8).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** font modifier — SwiftUI's .font(.subheadline) was mapped to MaterialTheme.typography.titleSmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** font modifier — SwiftUI's .font(.footnote) was mapped to MaterialTheme.typography.bodySmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.

## BulletParagraph  _(from `Sources/JetNews/Screens/PostContentClasses.swift`)_

Generated: `BulletParagraphScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** background(in:) -> background(color, shape) — SwiftUI's `.background(Color.primary, in: Circle())` became `background(MaterialTheme.colorScheme.onSurface, CircleShape)` — verify the corner radius (SwiftUI's `.continuous` corner style has no Compose counterpart).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (8).dp, height = (8).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Low]** font modifier — `textStyle.merge(paragraphStyle)` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## CodeBlockParagraph  _(from `Sources/JetNews/Screens/PostContentClasses.swift`)_

Generated: `CodeBlockParagraphScreen.kt`

- **[Low]** font modifier — `textStyle.merge(paragraphStyle)` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.Start) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.

## PostContentView  _(from `Sources/JetNews/Screens/PostContentView.swift`)_

Generated: `PostContentViewScreen.kt`

- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** listStyle modifier — Compose's LazyColumn has no list-style concept to map to — SwiftUI's list style variants (.plain/.grouped/.insetGrouped/etc.) mostly control background/section-spacing visuals that Compose's LazyColumn doesn't replicate automatically; dropped rather than guessed at — port any visual differences manually.
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** Group wrapper modifiers — Group has 7 top-level children, so the modifier(s) chained onto Group itself (.listRowInsets, .listRowBackground) could not be reliably applied to all of them and were dropped — apply manually.
- **[Medium]** PostHeaderImage -> PostHeaderImageScreen call — `PostHeaderImage(...)` calls another View in this project that itself got generated as `PostHeaderImageScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostHeaderImageScreen`'s own parameters were generated).
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((defaultSpacerSize).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** font modifier — SwiftUI's .font(.largeTitle) was mapped to MaterialTheme.typography.headlineLarge by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((8).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Optional binding condition — Swift's `if let subtitle = ...` was translated to a null check plus a force-unwrapped local — safe here since the check right above it already guarantees non-null, but this only handles a single, simple optional binding; verify that's really all the original condition was doing.
- **[Medium]** font modifier — SwiftUI's .font(.callout) was mapped to MaterialTheme.typography.bodyMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((defaultSpacerSize).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** PostMetadata -> PostMetadataScreen call — `PostMetadata(...)` calls another View in this project that itself got generated as `PostMetadataScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostMetadataScreen`'s own parameters were generated).
- **[Medium]** ParagraphView -> ParagraphViewScreen call — `ParagraphView(...)` calls another View in this project that itself got generated as `ParagraphViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ParagraphViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — Conditional view (`if let subtitle = post.subtitle`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `ForEach(post.paragraphs, ...)` was preserved structurally — verify Compose iteration semantics.

## PostEntryContent  _(from `Sources/JetNews/Screens/PostScreenClasses.swift`)_

Generated: `PostEntryContentScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** top-level declarations in PostEntryContent.swift: globals → top-level declarations — The top-level declarations of PostEntryContent.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** postViewModel: PostViewModel ViewModel bridging — `@StateObject var postViewModel` was translated structurally: `PostViewModel`'s `@Published` properties became a generated ViewModel class exposing StateFlow, hoisted here via collectAsState(). Its methods, computed properties and other stored properties were translated into the ViewModel (published state read and written through the StateFlow); any that couldn't be are TODO(...) bodies, listed in their own note. Code outside the class that assigns a published property goes through its generated setter (`vm.tab = x` → `vm.setTab(x)`); in-place mutation from outside (`vm.items.append(x)`) isn't rewritten.
- **[Medium]** PostScreenView -> PostScreenViewScreen call — `PostScreenView(...)` calls another View in this project that itself got generated as `PostScreenViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostScreenViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — `@StateObject private var postViewModel: PostViewModel` was translated structurally: `PostViewModel` became a generated ViewModel — its `@Published` properties exposed as StateFlow (hoisted here via collectAsState()), its methods and other members translated into the class, with any that couldn't be translated left as TODO(...) bodies.
- **[Low]** Not in the output: `postEntry` of `extension EntryProviderScope` (Sources/JetNews/Screens/PostScreenClasses.swift:3) — no Kotlin function or property has this name; check that what the app does with it is in the output, or write it by hand

## FunctionalityNotAvailablePopup  _(from `Sources/JetNews/Screens/PostScreenClasses.swift`)_

Generated: `FunctionalityNotAvailablePopupScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** Color -> filled Box — SwiftUI's Color conforms to View directly (used as one, it fills all available space) — rewritten to a Box filling max size with that color as its background; verify sizing matches — a Color used inside an already-constrained parent (e.g. as an .overlay/.background's content) may not need the fillMaxSize() this adds by default.
- **[Medium]** alert -> AlertDialog — SwiftUI's .alert(_:isPresented:) was rewritten to a conditionally-shown Compose AlertDialog — verify each button's action/label and that the dismiss button (if two buttons were present) is the one actually intended as the cancel action (OneNative assumes source order: first = dismiss, last = confirm).

## PostScreenContent  _(from `Sources/JetNews/Screens/PostScreenClasses.swift`)_

Generated: `PostScreenContentScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling above the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** TopAppBar -> TopAppBarScreen call — `TopAppBar(...)` calls another View in this project that itself got generated as `TopAppBarScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `TopAppBarScreen`'s own parameters were generated).
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling below the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** PostContentView -> PostContentViewScreen call — `PostContentView(...)` calls another View in this project that itself got generated as `PostContentViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostContentViewScreen`'s own parameters were generated).

## PostTopBar  _(from `Sources/JetNews/Screens/PostScreenClasses.swift`)_

Generated: `PostTopBarScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** overlay(Shape.strokeBorder) -> border — SwiftUI's stroked-shape overlay became Modifier.border(width, color, shape); it is drawn inside any padding applied before it in the chain — compare against the design.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(RoundedRectangle(cornerRadius: 8))` became `clip(RoundedCornerShape((8).dp))`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** FavoriteButtonView -> FavoriteButtonViewScreen call — `FavoriteButtonView(...)` calls another View in this project that itself got generated as `FavoriteButtonViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FavoriteButtonViewScreen`'s own parameters were generated).
- **[Medium]** BookmarkButton -> BookmarkButtonScreen call — `BookmarkButton(...)` calls another View in this project that itself got generated as `BookmarkButtonScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `BookmarkButtonScreen`'s own parameters were generated).
- **[Medium]** ShareButton -> ShareButtonScreen call — `ShareButton(...)` calls another View in this project that itself got generated as `ShareButtonScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ShareButtonScreen`'s own parameters were generated).
- **[Medium]** TextSettingsButton -> TextSettingsButtonScreen call — `TextSettingsButton(...)` calls another View in this project that itself got generated as `TextSettingsButtonScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `TextSettingsButtonScreen`'s own parameters were generated).

## TopAppBar  _(from `Sources/JetNews/Screens/PostScreenClasses.swift`)_

Generated: `TopAppBarScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((64).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(Circle())` became `clip(CircleShape)`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (36).dp, height = (36).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** font modifier — SwiftUI's .font(.subheadline) was mapped to MaterialTheme.typography.titleSmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.

## PostScreenView  _(from `Sources/JetNews/Screens/PostScreenView.swift`)_

Generated: `PostScreenViewScreen.kt`

- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.width((64).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Optional binding condition — Swift's `if let post = ...` was translated to a null check plus a force-unwrapped local — safe here since the check right above it already guarantees non-null, but this only handles a single, simple optional binding; verify that's really all the original condition was doing.
- **[Low]** EmptyView composable — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** PostScreenWithPostView -> PostScreenWithPostViewScreen call — `PostScreenWithPostView(...)` calls another View in this project that itself got generated as `PostScreenWithPostViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostScreenWithPostViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Parser note — Conditional view (`if let post = post`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if uiState.loading`) was preserved structurally — verify the condition and branches compile as translated.

## PostScreenWithPostView  _(from `Sources/JetNews/Screens/PostScreenWithPostView.swift`)_

Generated: `PostScreenWithPostViewScreen.kt`

- **[Medium]** weight modifier
- **[Medium]** FunctionalityNotAvailablePopup -> FunctionalityNotAvailablePopupScreen call — `FunctionalityNotAvailablePopup(...)` calls another View in this project that itself got generated as `FunctionalityNotAvailablePopupScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FunctionalityNotAvailablePopupScreen`'s own parameters were generated).
- **[Medium]** weight modifier
- **[Medium]** PostScreenContent -> PostScreenContentScreen call — `PostScreenContent(...)` calls another View in this project that itself got generated as `PostScreenContentScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostScreenContentScreen`'s own parameters were generated).
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (48).dp, height = (48).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Low]** foregroundColor modifier — SwiftUI's .foregroundColor() applies to any view, but Compose's `color` parameter only exists on Text — attaching it to Image would be invalid Kotlin, so it was dropped here; wrap the affected content in one of those composables, or apply the equivalent styling another way, manually.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((80).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** FavoriteButtonView -> FavoriteButtonViewScreen call — `FavoriteButtonView(...)` calls another View in this project that itself got generated as `FavoriteButtonViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FavoriteButtonViewScreen`'s own parameters were generated).
- **[Medium]** BookmarkButton -> BookmarkButtonScreen call — `BookmarkButton(...)` calls another View in this project that itself got generated as `BookmarkButtonScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `BookmarkButtonScreen`'s own parameters were generated).
- **[Medium]** ShareButton -> ShareButtonScreen call — `ShareButton(...)` calls another View in this project that itself got generated as `ShareButtonScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ShareButtonScreen`'s own parameters were generated).
- **[Medium]** TextSettingsButton -> TextSettingsButtonScreen call — `TextSettingsButton(...)` calls another View in this project that itself got generated as `TextSettingsButtonScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `TextSettingsButtonScreen`'s own parameters were generated).
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** PostTopBar -> PostTopBarScreen call — `PostTopBar(...)` calls another View in this project that itself got generated as `PostTopBarScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PostTopBarScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .trailing` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Parser note — Conditional view (`if showUnimplementedActionDialog`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if !isExpandedScreen`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if !isExpandedScreen`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if isExpandedScreen`) was preserved structurally — verify the condition and branches compile as translated.

## SelectTopicButtonView  _(from `Sources/JetNews/Screens/SelectTopicButtonView.swift`)_

Generated: `SelectTopicButtonViewScreen.kt`

- **[Medium]** Image composable — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Low]** resizable modifier — Not converted: `resizable` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** scaledToFit modifier — Not converted: `scaledToFit` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** foregroundColor modifier — SwiftUI's .foregroundColor() applies to any view, but Compose's `color` parameter only exists on Text — attaching it to Image would be invalid Kotlin, so it was dropped here; wrap the affected content in one of those composables, or apply the equivalent styling another way, manually.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (36).dp, height = (36).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.

## AppContainerImplClasses  _(from `Sources/JetNews/Screens/AppContainerImplClasses.swift`)_

Generated: `AppContainerImplClasses.kt`

- **[Medium]** AppContainer: protocol → interface — `AppContainer` (from Sources/JetNews/Screens/AppContainerImplClasses.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Low]** AppContainerImpl: class → class — `AppContainerImpl` (from Sources/JetNews/Screens/AppContainerImplClasses.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: 2 init(...) overloads. Also: its constructor takes the properties without defaults, in declaration order.

## AppDependencies  _(from `Sources/JetNews/Screens/AppDependencies.swift`)_

Generated: `AppDependencies_Screens.kt`

- **[Medium]** AppDependencies: enum → enum class — `AppDependencies` (from Sources/JetNews/Screens/AppDependencies.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## FakeInterestsRepositoryClasses  _(from `Sources/JetNews/Screens/FakeInterestsRepositoryClasses.swift`)_

Generated: `FakeInterestsRepositoryClasses.kt`

- **[Low]** FakeInterestsRepository: class → class — `FakeInterestsRepository` (from Sources/JetNews/Screens/FakeInterestsRepositoryClasses.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func getTopics (part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding)); func getPeople (part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding)); func getPublications (part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding)).

## FakePostsRepositoryClasses  _(from `Sources/JetNews/Screens/FakePostsRepositoryClasses.swift`)_

Generated: `FakePostsRepositoryClasses.kt`

- **[Low]** FakePostsRepository: class → class — `FakePostsRepository` (from Sources/JetNews/Screens/FakePostsRepositoryClasses.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func getPost (part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding)); func getPostsFeed (the body uses `Task.sleep(nanoseconds: UInt64(800) * 1_000_000)`).

## HomeViewModel  _(from `Sources/JetNews/Screens/HomeViewModel.swift`)_

Generated: `HomeViewModel_Screens.kt`

- **[Low]** HomeViewModel: extension → extension members — `HomeViewModel` (from Sources/JetNews/Screens/HomeViewModel.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: static func make (Kotlin extensions can't add static members).

## HomeViewModelClasses  _(from `Sources/JetNews/Screens/HomeViewModelClasses.swift`)_

Generated: `HomeViewModelClasses.kt`

- **[Low]** HomeUiState: class → class — `HomeUiState` (from Sources/JetNews/Screens/HomeViewModelClasses.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: 2 init(...) overloads; 2 init(...) overloads. Also: its constructor takes the properties without defaults, in declaration order; its superclass `HomeUiState` wasn't carried over (it has several init(...) overloads); its constructor takes the properties without defaults, in declaration order; its superclass `HomeUiState` wasn't carried over (it has several init(...) overloads).

## InterestsScreen  _(from `Sources/JetNews/Screens/InterestsScreen.swift`)_

Generated: `InterestsScreen.kt`

- **[Medium]** Sections: enum → enum class — `Sections` (from Sources/JetNews/Screens/InterestsScreen.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## InterestsViewModel  _(from `Sources/JetNews/Screens/InterestsViewModel.swift`)_

Generated: `InterestsViewModel_Screens.kt`

- **[Low]** InterestsViewModel: extension → extension members — `InterestsViewModel` (from Sources/JetNews/Screens/InterestsViewModel.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: static func make (Kotlin extensions can't add static members).

## JetnewsAppClasses  _(from `Sources/JetNews/Screens/JetnewsAppClasses.swift`)_

Generated: `JetnewsAppClasses.kt`

- **[Medium]** top-level declarations in Sources/JetNews/Screens/JetnewsAppClasses.swift: globals → top-level declarations — The top-level declarations of Sources/JetNews/Screens/JetnewsAppClasses.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## KotlinExtensions  _(from `Sources/JetNews/Screens/KotlinExtensions.swift`)_

Generated: `KotlinExtensions.kt`

- **[Low]** Set: extension → extension members — `Set` (from Sources/JetNews/Screens/KotlinExtensions.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func addOrRemove (the body uses an array `insert`/`remove(at:)`).
- **[Medium]** IllegalArgumentException: struct → data class — `IllegalArgumentException` (from Sources/JetNews/Screens/KotlinExtensions.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** IllegalStateException: struct → data class — `IllegalStateException` (from Sources/JetNews/Screens/KotlinExtensions.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).

## NavigationItem  _(from `Sources/JetNews/Screens/NavigationItem.swift`)_

Generated: `NavigationItem.kt`

- **[Medium]** NavigationItem: struct → data class — `NavigationItem` (from Sources/JetNews/Screens/NavigationItem.swift) was declared in Kotlin with its stored properties.

## NavigationItemClasses  _(from `Sources/JetNews/Screens/NavigationItemClasses.swift`)_

Generated: `NavigationItemClasses.kt`

- **[Medium]** top-level declarations in Sources/JetNews/Screens/NavigationItemClasses.swift: globals → top-level declarations — The top-level declarations of Sources/JetNews/Screens/NavigationItemClasses.swift were declared in Kotlin with its stored properties.

## NavigationStateClasses  _(from `Sources/JetNews/Screens/NavigationStateClasses.swift`)_

Generated: `NavigationStateClasses.kt`

- **[Low]** NavigationState: class → class — `NavigationState` (from Sources/JetNews/Screens/NavigationStateClasses.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: 2 init(...) overloads. Also: its constructor takes the properties without defaults, in declaration order.
- **[Medium]** top-level declarations in Sources/JetNews/Screens/NavigationStateClasses.swift: globals → top-level declarations — The top-level declarations of Sources/JetNews/Screens/NavigationStateClasses.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Navigator  _(from `Sources/JetNews/Screens/Navigator.swift`)_

Generated: `Navigator.kt`

- **[Medium]** PopUpTo: struct → data class — `PopUpTo` (from Sources/JetNews/Screens/Navigator.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).

## NavigatorClasses  _(from `Sources/JetNews/Screens/NavigatorClasses.swift`)_

Generated: `NavigatorClasses.kt`

- **[Low]** Navigator: class → class — `Navigator` (from Sources/JetNews/Screens/NavigatorClasses.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: 2 init(...) overloads; func navigate (part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding)). Also: its constructor takes the properties without defaults, in declaration order.

## PostContent  _(from `Sources/JetNews/Screens/PostContent.swift`)_

Generated: `PostContent.kt`

- **[Medium]** ParagraphStyling: struct → data class — `ParagraphStyling` (from Sources/JetNews/Screens/PostContent.swift) was declared in Kotlin with its stored properties.

## PostScreen  _(from `Sources/JetNews/Screens/PostScreen.swift`)_

Generated: `PostScreen.kt`

- **[Medium]** PostKey: struct → data class — `PostKey` (from Sources/JetNews/Screens/PostScreen.swift) was declared in Kotlin with its stored properties.

## PostsDataClasses  _(from `Sources/JetNews/Screens/PostsDataClasses.swift`)_

Generated: `PostsDataClasses.kt`

- **[Medium]** top-level declarations in Sources/JetNews/Screens/PostsDataClasses.swift: globals → top-level declarations — The top-level declarations of Sources/JetNews/Screens/PostsDataClasses.swift were declared in Kotlin with its stored properties.

## PostViewModel  _(from `Sources/JetNews/Screens/PostViewModel.swift`)_

Generated: `PostViewModel_Screens.kt`

- **[Low]** PostViewModel: extension → extension members — `PostViewModel` (from Sources/JetNews/Screens/PostViewModel.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: static func make (Kotlin extensions can't add static members).

## ProjectExtensions  _(from `Sources/JetNews/Screens/ProjectExtensions.swift`)_

Generated: `ProjectExtensions.kt`

- **[Medium]** MaterialColorScheme: extension → extension members — `MaterialColorScheme` (from Sources/JetNews/Screens/ProjectExtensions.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** ParagraphType: extension → extension members — `ParagraphType` (from Sources/JetNews/Screens/ProjectExtensions.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Markup: extension → extension members — `Markup` (from Sources/JetNews/Screens/ProjectExtensions.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** LazyListState: extension → extension members — `LazyListState` (from Sources/JetNews/Screens/ProjectExtensions.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Result  _(from `Sources/JetNews/Screens/Result.swift`)_

Generated: `Result.kt`

- **[Medium]** Success: struct → data class — `Success` (from Sources/JetNews/Screens/Result.swift) was declared in Kotlin with its stored properties.

## ShareSheet  _(from `Sources/JetNews/Screens/ShareSheet.swift`)_

Generated: `ShareSheet.kt`

- **[Low]** ShareSheet: enum → enum class — `ShareSheet` (from Sources/JetNews/Screens/ShareSheet.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func present (the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`)).

## ViewModelScope  _(from `Sources/JetNews/Screens/ViewModelScope.swift`)_

Generated: `ViewModelScope.kt`

- **[Low]** ViewModelScope: class → class — `ViewModelScope` (from Sources/JetNews/Screens/ViewModelScope.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func launch (part of the body has no direct Kotlin spelling). Also: its conformance(s) to @unchecked Sendable weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface); its `deinit` is not run: Android has no destructor (its Swift is kept as a comment; a timer with `[weak self]` ends with the object by itself).

## ViewModelTypes  _(from `Sources/JetNews/Screens/ViewModelTypes.swift`)_

Generated: `ViewModelTypes.kt`

- **[Medium]** ErrorMessage: struct → data class — `ErrorMessage` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** HomeViewModelState: struct → data class — `HomeViewModelState` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** InterestSection: struct → data class — `InterestSection` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** InterestsRepository: protocol → interface — `InterestsRepository` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** InterestsUiState: struct → data class — `InterestsUiState` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** Markup: struct → data class — `Markup` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** MarkupType: enum → enum class — `MarkupType` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties.
- **[Medium]** Metadata: struct → data class — `Metadata` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** Paragraph: struct → data class — `Paragraph` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** ParagraphType: enum → enum class — `ParagraphType` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties.
- **[Medium]** Post: struct → data class — `Post` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** PostAuthor: struct → data class — `PostAuthor` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** PostUiState: struct → data class — `PostUiState` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** PostsFeed: struct → data class — `PostsFeed` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** PostsRepository: protocol → interface — `PostsRepository` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** Publication: struct → data class — `Publication` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** TopicSelection: struct → data class — `TopicSelection` (from Sources/JetNews/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).

## HomeViewModel  _(from `Sources/JetNews/Screens/HomeViewModel.swift`)_

Generated: `HomeViewModel.kt`

- **[Low]** HomeViewModel ViewModel members — These parts of `HomeViewModel` couldn't be translated and are `TODO("port from Swift")` stubs (or comments) with the Swift kept alongside — calling one throws until it's ported: the `init(postsRepository:)` constructor: the type of `postsRepository` (the class has no constructor parameters; build it by hand); the property `postsRepository` (its type) — kept as `Any?` = null; `refreshPosts` (unexpected `(`); `toggleFavourite` (a trailing closure passed to `launch`); `errorShown` (unexpected `(`); `onSearchInputChanged` (unexpected `(`).

## InterestsViewModel  _(from `Sources/JetNews/Screens/InterestsViewModel.swift`)_

Generated: `InterestsViewModel.kt`

- **[Medium]** InterestsViewModel ViewModel state — These `@Published` properties were typed by a text approximation rather than the checked translator: `selectedTopics`; `selectedPeople`; `selectedPublications`.
- **[Low]** InterestsViewModel ViewModel members — These parts of `InterestsViewModel` couldn't be translated and are `TODO("port from Swift")` stubs (or comments) with the Swift kept alongside — calling one throws until it's ported: the `init(interestsRepository:)` constructor: the type of `interestsRepository` (the class has no constructor parameters; build it by hand); the property `interestsRepository` (its type) — kept as `Any?` = null; `toggleTopicSelection` (a trailing closure passed to `launch`); `togglePersonSelected` (a trailing closure passed to `launch`); `togglePublicationSelected` (a trailing closure passed to `launch`); `refreshAll` (unexpected `(`).

## PostViewModel  _(from `Sources/JetNews/Screens/PostViewModel.swift`)_

Generated: `PostViewModel.kt`

- **[Low]** PostViewModel ViewModel members — These parts of `PostViewModel` couldn't be translated and are `TODO("port from Swift")` stubs (or comments) with the Swift kept alongside — calling one throws until it's ported: the `init(postsRepository:, postId:)` constructor: the type of `postsRepository` (the class has no constructor parameters; build it by hand); the property `postsRepository` (its type) — kept as `Any?` = null; the property `postId` (no initial value) — kept as `Any?` = null; `toggleFavorite` (a trailing closure passed to `launch`); `onScroll` (unexpected `(`).

## OneNativeLayout  _(from ``)_

Generated: `OneNativeLayout.kt`

- **[Medium]** SwiftUI layout modifiers -> OneNativeLayout — `fixedSize`, `ignoresSafeArea`, `containerRelativeFrame` and `allowsHitTesting` are Compose layout and input modifiers of the same names.

## OneNativeBinding  _(from ``)_

Generated: `OneNativeBinding.kt`

- **[Medium]** Binding -> OneNativeBinding — SwiftUI's `Binding` used as a value is a Kotlin `Binding` of a getter and a setter (`OneNativeBinding.kt`); a view's `$state` passed as one reads and writes the composable's state.

## OneNativeStrings  _(from ``)_

Generated: `OneNativeStrings.kt`

No review items — every construct used was a direct, unambiguous mapping.

## OneNativeSystemColors  _(from ``)_

Generated: `OneNativeSystemColors.kt`

- **[Medium]** UIColor's system colours -> IosColors — `Color(.systemBackground)` and the others have iOS's values for the light and the dark theme. One held in a state (`@State`) keeps the value it was given; and in a view with `.environment(\.colorScheme, …)` they follow the app's scheme, not that view's.

## OneNativeOpacity  _(from ``)_

Generated: `OneNativeOpacity.kt`

- **[Medium]** Color.opacity — SwiftUI's `opacity(_:)` of a colour multiplies the transparency it has.

## Tuples  _(from ``)_

Generated: `Tuples.kt`

- **[Medium]** Swift tuples of four or more elements — Kotlin has `Pair` and `Triple` only, so a Swift tuple of 2 or 3 elements became one of those (labels dropped: read `.0` / `.1` / `.2` as `first` / `second` / `third`) and a tuple of 4 or more became a generated generic data class in Tuples.kt: `Tuple4<...>` read by position (`first` ... `fourth`), or `Tuple_x_y_w_h<...>` with the labels as properties when every element was labelled. A labelled tuple of 2 or 3 elements is read by label in Swift (`value.toggle`), which a `Pair` does not have: those reads are for the reviewer. Not compiled.

