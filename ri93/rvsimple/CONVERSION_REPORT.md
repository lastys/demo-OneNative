# OneNative Conversion Report

Target platform: **Android**
Screens converted: **5**

## Deployment target

`minSdk = 33`.

- The source declares iOS 16, which maps to Android API 33 by release year.
- Device coverage: `minSdk = 33` follows the release year of iOS 16 (the table pairs each iOS major with the Android API level that shipped the same year), so Android devices older than that release are not supported. If the app must reach more devices, lower `minSdk` by hand in `app/build.gradle.kts` (the generated code itself runs on 24).

## RecyclerViewSimpleAppRootView  _(from `Sources/RecyclerViewSimple/RecyclerViewSimpleApp.swift`)_

Generated: `RecyclerViewSimpleAppRootViewScreen.kt`

- **[Low]** Scaffold composable — Navigation architecture differs substantially between platforms — treat as a structural stub, not a translation.
- **[Medium]** ActivityMainView -> ActivityMainViewScreen call — `ActivityMainView(...)` calls another View in this project that itself got generated as `ActivityMainViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ActivityMainViewScreen`'s own parameters were generated).

## ActivityMainView  _(from `Sources/RecyclerViewSimple/Screens/ActivityMainView.swift`)_

Generated: `ActivityMainViewScreen.kt`

- **[Medium]** flowerItems initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Low]** toolbar item — A `Unparsed` inside `.toolbar { }` isn't a recognized `ToolbarItem(placement:)` — it was skipped; add it to the TopAppBar manually.
- **[Low]** navigationBarTitleDisplayMode dropped — `.navigationBarTitleDisplayMode` styles a navigation title, but this route has no `.navigationTitle` / `.toolbar` to build a top bar from, so there is nothing to style — dropped.
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .topLeading` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Low]** toolbarBackground modifier — Not converted: `toolbarBackground` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** toolbarBackground modifier — Not converted: `toolbarBackground` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** toolbarColorScheme modifier — Not converted: `toolbarColorScheme` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** FlowerListView -> FlowerListViewScreen call — `FlowerListView(...)` calls another View in this project that itself got generated as `FlowerListViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FlowerListViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## FlowerItemView  _(from `Sources/RecyclerViewSimple/Screens/FlowerItemView.swift`)_

Generated: `FlowerItemViewScreen.kt`

- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .topLeading` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** font modifier — SwiftUI's .font(.system(size: 50)) became a literal TextStyle (androidx.compose.ui.text.TextStyle(fontSize = 50.sp)) — size in sp (points and sp are not identical), `.rounded` has no Compose family and uses the default sans-serif; verify the look.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.

## FlowerListView  _(from `Sources/RecyclerViewSimple/Screens/FlowerListView.swift`)_

Generated: `FlowerListViewScreen.kt`

- **[Medium]** LazyRow composable — SwiftUI's LazyHStack scrolls only inside a ScrollView; Compose's LazyRow scrolls by itself, so the two are written as one LazyRow and must not be put inside another scroll of the same direction (Compose throws when it is shown). Verify the scroll position and the padding.
- **[Medium]** ForEach item identity — SwiftUI's `id: \.offset` was dropped: `items(...)` is written without a `key`, because Compose throws when two items have the same one. Add `key = { ... }` if the ids are unique and the rows keep state or move.
- **[Medium]** FlowerItemView -> FlowerItemViewScreen call — `FlowerItemView(...)` calls another View in this project that itself got generated as `FlowerItemViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FlowerItemViewScreen`'s own parameters were generated).
- **[Medium]** LazyVGrid -> LazyVerticalGrid — SwiftUI's `columns: [GridItem(...)]` and Compose's `columns = GridCells.Fixed(n)`/`GridCells.Adaptive(minSize:)` are different shapes with no 1:1 spelling — codegen approximates one from the other (see LazyGrids); verify the resulting column sizing behaves the same.
- **[Medium]** ForEach item identity — SwiftUI's `id: \.offset` was dropped: `items(...)` is written without a `key`, because Compose throws when two items have the same one. Add `key = { ... }` if the ids are unique and the rows keep state or move.
- **[Medium]** FlowerItemView -> FlowerItemViewScreen call — `FlowerItemView(...)` calls another View in this project that itself got generated as `FlowerItemViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FlowerItemViewScreen`'s own parameters were generated).
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** listStyle modifier — Compose's LazyColumn has no list-style concept to map to — SwiftUI's list style variants (.plain/.grouped/.insetGrouped/etc.) mostly control background/section-spacing visuals that Compose's LazyColumn doesn't replicate automatically; dropped rather than guessed at — port any visual differences manually.
- **[Low]** environment modifier — Not converted: `environment` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** LazyColumn -> items(data) — SwiftUI's List(data, id:) { item in ... } was translated to Compose's real items(data) { item -> ... } LazyListScope function — verify each element's identity/diffing (the id: key path itself wasn't translated into a Compose key = { } argument).
- **[Medium]** FlowerItemView -> FlowerItemViewScreen call — `FlowerItemView(...)` calls another View in this project that itself got generated as `FlowerItemViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FlowerItemViewScreen`'s own parameters were generated).
- **[Low]** listRowBackground modifier — Not converted: `listRowBackground` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** listRowBackground modifier — Not converted: `listRowBackground` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** Parser note — `ForEach(Array(items.enumerated()), ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — `ForEach(Array(items.enumerated()), ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — Conditional view (`if columns > 1`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if horizontal`) was preserved structurally — verify the condition and branches compile as translated.

## OneNativeOpacity  _(from ``)_

Generated: `OneNativeOpacity.kt`

- **[Medium]** Color.opacity — SwiftUI's `opacity(_:)` of a colour multiplies the transparency it has.

