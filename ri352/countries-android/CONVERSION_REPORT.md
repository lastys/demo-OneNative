# OneNative Conversion Report

Target platform: **Android**
Screens converted: **64**

## Source files not converted

**Unit tests.** The app's tests are not written into the Android app. `OneNative logic` translates the ones it can and runs them on both sides (remaining-issues 88); write the others again for the Android app, or run them on the iOS app only:

- `UnitTests/Mocks/Interactors/CountriesInteractorTests.swift:30` (`RefreshCountriesListTests`)
- `UnitTests/Mocks/Interactors/CountriesInteractorTests.swift:82` (`LoadCountryDetailsTests`)
- `UnitTests/Mocks/Interactors/CountriesInteractorTests.swift:252` (`StubCountriesInteractorTests`)
- `UnitTests/Mocks/Interactors/ImagesInteractorTests.swift:14` (`ImagesInteractorTests`)
- `UnitTests/Mocks/Interactors/UserPermissionsInteractorTests.swift:14` (`UserPermissionsInteractorTests`)
- `UnitTests/Repositories/CountriesDBRepositoryTests.swift:14` (`CountriesDBRepositoryTests`)
- `UnitTests/Repositories/CountriesWebRepositoryTests.swift:12` (`CountriesWebRepositoryTests`)
- `UnitTests/Repositories/ImageWebRepositoryTests.swift:13` (`ImageWebRepositoryTests`)
- `UnitTests/Repositories/PushTokenWebRepositoryTests.swift:13` (`PushTokenWebRepositoryTests`)
- `UnitTests/Repositories/WebRepositoryTests.swift:14` (`WebRepositoryTests`)
- `UnitTests/System/DeepLinksHandlerTests.swift:13` (`DeepLinksHandlerTests`)
- `UnitTests/System/PushNotificationsHandlerTests.swift:14` (`PushNotificationsHandlerTests`)
- `UnitTests/UI/CountriesListTests.swift:16` (`CountriesListTests`)
- `UnitTests/UI/CountriesListTests.swift:163` (`LocalizationTests`)
- `UnitTests/UI/DeepLinkUITests.swift:16` (`DeepLinkUITests`)
- `UnitTests/UI/ImageViewTests.swift:15` (`ImageViewTests`)
- `UnitTests/UI/ModalFlagViewTests.swift:15` (`ModalFlagViewTests`)
- `UnitTests/UI/RootViewAppearanceTests.swift:15` (`RootViewAppearanceTests`)
- `UnitTests/Utilities/HelpersTests.swift:13` (`HelpersTests`)
- `UnitTests/Utilities/LoadableTests.swift:16` (`LoadableTests`)

## App lifecycle (AppDelegate/SceneDelegate)

Recognized `AppDelegate`/`SceneDelegate` app-launch and foreground/background events — merged into `Application.kt`/`MainActivity.kt` rather than a per-screen file (see `LOW_CONFIDENCE_CASES.md`, item J1):

- **[Medium]** App lifecycle: SceneDelegate.sceneDidBecomeActive — Translated into Android's single-Activity/single-Application lifecycle (LOW_CONFIDENCE_CASES.md, item J1) — a coarser, app-wide approximation of iOS's own per-delegate callback timing; verify it still matches your app's real needs, especially if this device supports multi-window/process death.
- **[Medium]** App lifecycle: SceneDelegate.sceneWillResignActive — Translated into Android's single-Activity/single-Application lifecycle (LOW_CONFIDENCE_CASES.md, item J1) — a coarser, app-wide approximation of iOS's own per-delegate callback timing; verify it still matches your app's real needs, especially if this device supports multi-window/process death.

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** Notification routing (UNUserNotificationCenterDelegate.didReceive) — The project sets `UNUserNotificationCenter.current().delegate` itself, so the tap handler (`userNotificationCenter(_:didReceive:)`) is translated Kotlin: the generated MainActivity hands it the tapped notification (the intent's extras as `userInfo`, offered flat and under `"aps"`, as APNs nests it) at start and in `onNewIntent`, when the activity is opened with the payload as extras. Until a service of yours starts it so, nothing calls the handler. What stays yours: the Firebase project, the messaging service that shows the notification with a PendingIntent to MainActivity carrying the data payload, and the server payload contract (an FCM data message, not APNs's `aps`).
- **[Medium]** String name collision — Keys that differ only in case or punctuation became one Android resource name, so a numeric suffix was added: `%@` -> `str_2`. Screens refer to each by its own name.

## Deployment target

`minSdk = 34`.

- The source declares iOS 18, which maps to Android API 35 by release year; `minSdk` is held at 34, the project's `compileSdk` and `targetSdk`: it must not be above them, and the generated code does not need API 35.
- Device coverage: `minSdk = 34` follows the release year of iOS 18 (the table pairs each iOS major with the Android API level that shipped the same year, here up to the project's `compileSdk`), so Android devices older than API 34 are not supported. If the app must reach more devices, lower `minSdk` by hand in `app/build.gradle.kts` (the generated code itself runs on 24).

## ErrorView  _(from `CountriesSwiftUI/UI/Common/ErrorView.swift`)_

Generated: `ErrorViewScreen.kt`

- **[Medium]** font modifier — SwiftUI's .font(.title) was mapped to MaterialTheme.typography.headlineMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** font modifier — SwiftUI's .font(.callout) was mapped to MaterialTheme.typography.bodyMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** padding modifier — SwiftUI's bare .padding() applies the platform's own standard padding (not zero, which Compose's own all-defaults `Modifier.padding()` would otherwise mean) — mapped to a fixed 16.dp; verify it matches the reference design.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.

## ImageView  _(from `CountriesSwiftUI/UI/Common/ImageView.swift`)_

Generated: `ImageViewScreen.kt`

- **[Medium]** injected: @Environment(\.injected) bridging — `@Environment(\.injected) var injected` was translated structurally: hoisted as `val injected = LocalInjected.current`, backed by a generated `compositionLocalOf<DIContainer>` declaration above this composable — verify whatever provides this value (a `.environment(...)` modifier this tool also translates, or one it doesn't see at all) actually wraps this composable's own call site with `CompositionLocalProvider(LocalInjected provides ...)`. If this same environment value is used by more than one generated screen, keep only ONE copy of its `compositionLocalOf` declaration and import it from the others.
- **[Medium]** local functions of ImageView: globals → top-level declarations — The top-level declarations of ImageView.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** onReceive -> collect — `.onReceive(inspection.notice)` collects the publisher's flow in a LaunchedEffect keyed by it, while the view is shown, as SwiftUI subscribes while the view is on screen.
- **[Medium]** switch -> when dispatch — A @ViewBuilder helper function's `switch image { case .x: X() ... }` dispatcher was inlined and rewritten to a Kotlin `when (image) { Loadable<UIImage>.x -> { X() } ... }` expression — verify every case is still exhaustively covered.
- **[Medium]** onAppear -> LaunchedEffect — SwiftUI's .onAppear was rewritten to Compose's LaunchedEffect(Unit) { ... } — verify this runs at the intended time (LaunchedEffect fires once per composition entry, not on every recomposition, which usually matches SwiftUI's onAppear semantics, but re-verify for this case).
- **[Medium]** progressViewStyle modifier — Compose's CircularProgressIndicator is the circular style already; `.progressViewStyle(…)` adds nothing to it, so it was dropped rather than emitted as a meaningless Modifier call (a linear style would be a LinearProgressIndicator: change it by hand).
- **[Medium]** font modifier — SwiftUI's .font(.footnote) was mapped to MaterialTheme.typography.bodySmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** padding modifier — SwiftUI's bare .padding() applies the platform's own standard padding (not zero, which Compose's own all-defaults `Modifier.padding()` would otherwise mean) — mapped to a fixed 16.dp; verify it matches the reference design.
- **[Medium]** Parser note — `@Environment(\.injected) var injected` was translated structurally: hoisted as `val injected = LocalInjected.current` — a matching `val LocalInjected = compositionLocalOf<DIContainer> { ... }` declaration was also generated; if this same environment value is used by more than one generated screen, keep only ONE copy of that declaration and import it from the others.
- **[Medium]** Parser note — `defaultView` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — `loadingView` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — `loadedView(image)` (a @ViewBuilder helper function call) was inlined here, substituting `image` for its own `uiImage` parameter throughout its body — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — `failedView(error)` (a @ViewBuilder helper function call) was inlined here, substituting `error` for its own `error` parameter throughout its body — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — `content` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.

## QueryViewContainer  _(from `CountriesSwiftUI/UI/Common/Query+Search.swift`)_

Generated: `QueryViewContainerScreen.kt`

- **[Medium]** QueryView -> QueryViewScreen call — `QueryView(...)` calls another View in this project that itself got generated as `QueryViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `QueryViewScreen`'s own parameters were generated).
- **[Low]** Not in the output: operator `==` of `QueryViewContainer` (CountriesSwiftUI/UI/Common/Query+Search.swift:42) — the `==` of a view says when it is drawn again; no Kotlin function has it, so check that its composable draws again when it should

## QueryView  _(from `CountriesSwiftUI/UI/Common/Query+Search.swift`)_

Generated: `QueryViewScreen.kt`

- **[Medium]** Rectangle -> shape Box — SwiftUI's bare Rectangle() (no .fill/.stroke) uses the current foreground style to fill itself, approximated here with a plain black background — verify the actual intended color.
- **[Medium]** hidden -> alpha(0f) — SwiftUI's `.hidden()` keeps the view's layout without drawing it, which is `Modifier.alpha(0f)`; an invisible Compose node still receives touches it handles, a hidden SwiftUI view does not.
- **[Medium]** onChange -> LaunchedEffect — SwiftUI's `.onChange(of: query, initial: true, results)` calls `results` with the old and new value when `query` changes and when the view appears; it is a `LaunchedEffect(query)` with the previous value remembered (`previousQuery`). Compose runs the effect after the frame that changed the value, SwiftUI before the next update.

## CountriesList  _(from `CountriesSwiftUI/UI/CountriesList/CountriesListView.swift`)_

Generated: `CountriesListScreen.kt`

- **[Medium]** CountriesList: extension → extension members — `CountriesList` (from CountriesList.swift) was declared in Kotlin with its stored properties.
- **[Medium]** Navigation path state dropped — `navigationPath` held SwiftUI's NavigationPath, which has no Kotlin equivalent — the NavController owns the back stack on Android, and this screen's path pushes and pops were rewritten to its calls. Any remaining reference to it needs porting to the NavController.
- **[Medium]** injected: @Environment(\.injected) bridging — `@Environment(\.injected) var injected` was translated structurally: hoisted as `val injected = LocalInjected.current`, backed by a generated `compositionLocalOf<DIContainer>` declaration above this composable — verify whatever provides this value (a `.environment(...)` modifier this tool also translates, or one it doesn't see at all) actually wraps this composable's own call site with `CompositionLocalProvider(LocalInjected provides ...)`. If this same environment value is used by more than one generated screen, keep only ONE copy of its `compositionLocalOf` declaration and import it from the others.
- **[Medium]** countries initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Medium]** local functions of CountriesList: globals → top-level declarations — The top-level declarations of CountriesList.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** onReceive -> collect — `.onReceive(routingUpdate)` collects the publisher's flow in a LaunchedEffect keyed by it, while the view is shown, as SwiftUI subscribes while the view is on screen.
- **[Medium]** onReceive -> collect — `.onReceive(canRequestPushPermissionUpdate)` collects the publisher's flow in a LaunchedEffect keyed by it, while the view is shown, as SwiftUI subscribes while the view is on screen.
- **[Medium]** onReceive -> collect — `.onReceive(inspection.notice)` collects the publisher's flow in a LaunchedEffect keyed by it, while the view is shown, as SwiftUI subscribes while the view is on screen.
- **[Medium]** NavigationStack -> NavHost — SwiftUI's NavigationStack + .navigationDestination(for:) switch was translated into a NavHost with one composable("...") route per switch case — verify the graph shape (start route, nesting) matches; path.append(...)/removeLast() calls are reported separately.
- **[Medium]** NavigationStack root content -> route — The NavigationStack's own body (its content before .navigationDestination(for:)) has no Compose equivalent — a NavHost has no separate "initial content" slot, every screen including the start screen must be a registered route — so it was synthesized as its own composable("root") route and set as the startDestination; verify that route id doesn't collide with a real route your app navigates to elsewhere.
- **[Medium]** navigationDestination(for: DBModel_Country.self) — A destination matched by TYPE (DBModel_Country) could not get a `@Serializable data class DBModel_Country` (`DBModel_Country` isn't declared as a struct in this file), so it was translated to a route `dBModel_Country/{value}` whose argument is the key of the value in `OneNativeRouteValues` (kept in memory for the process): a process death loses the argument of the screen it opens; pass only an id and look the value up at the destination if that matters.
- **[Medium]** flipsForRightToLeftLayoutDirection modifier — Compose mirrors a layout in a right-to-left locale by itself (`LocalLayoutDirection`); `.flipsForRightToLeftLayoutDirection(…)` only marks an image to flip with it, which `Icon`/`Image` of a mirrored vector does when `autoMirror` is set, so it was dropped.
- **[Medium]** navigationTitle (automatic) on the stack root -> LargeTopAppBar — iOS draws the first screen of a NavigationStack with a large title unless told otherwise, so the root got a `LargeTopAppBar` that collapses as the content scrolls (pushed screens keep the plain bar). Set `.navigationBarTitleDisplayMode(.inline)` on the root to keep it compact.
- **[Medium]** navigationBarTitleDisplayMode(.large) -> LargeTopAppBar — A large navigation title became a `LargeTopAppBar` with `TopAppBarDefaults.exitUntilCollapsedScrollBehavior()` wired to the Scaffold through `Modifier.nestedScroll`, so it collapses as the content scrolls like iOS's large title. The collapse only happens when the route's content scrolls (a LazyColumn or verticalScroll).
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** background -> Box — Compose has no direct Modifier equivalent for SwiftUI's view-content .background — rewritten to a Box with the background content in a layer sized to the base view (matchParentSize), aligned via contentAlignment = Alignment.Center — verify sizing/z-order match.
- **[Medium]** QueryViewContainer -> QueryViewContainerScreen call — `QueryViewContainer(...)` calls another View in this project that itself got generated as `QueryViewContainerScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `QueryViewContainerScreen`'s own parameters were generated).
- **[Medium]** equatable modifier — `.equatable()` asks SwiftUI to compare the view with its own `==` before redrawing it; Compose compares a composable's parameters itself, and a view's own `==` is kept by its composable (the values its body computes from function properties are remembered on the compared properties), so nothing is written here.
- **[Medium]** equatable modifier — `.equatable()` asks SwiftUI to compare the view with its own `==` before redrawing it; Compose compares a composable's parameters itself, and a view's own `==` is kept by its composable (the values its body computes from function properties are remembered on the compared properties), so nothing is written here.
- **[Medium]** switch -> when dispatch — A @ViewBuilder helper function's `switch countriesState { case .x: X() ... }` dispatcher was inlined and rewritten to a Kotlin `when (countriesState) { Loadable<Unit>.x -> { X() } ... }` expression — verify every case is still exhaustively covered.
- **[Medium]** onAppear -> LaunchedEffect — SwiftUI's .onAppear was rewritten to Compose's LaunchedEffect(Unit) { ... } — verify this runs at the intended time (LaunchedEffect fires once per composition entry, not on every recomposition, which usually matches SwiftUI's onAppear semantics, but re-verify for this case).
- **[Medium]** progressViewStyle modifier — Compose's CircularProgressIndicator is the circular style already; `.progressViewStyle(…)` adds nothing to it, so it was dropped rather than emitted as a meaningless Modifier call (a linear style would be a LinearProgressIndicator: change it by hand).
- **[Medium]** font modifier — SwiftUI's .font(.footnote) was mapped to MaterialTheme.typography.bodySmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** refreshable -> PullToRefreshBox — SwiftUI's .refreshable was rewritten to Compose's Material3 PullToRefreshBox — verify the refresh body's suspend/coroutine behavior (only `await` was stripped; the call itself wasn't re-verified as a real Kotlin suspend function). PullToRefreshBox is experimental in Material3, so the screen function was annotated @OptIn(ExperimentalMaterial3Api::class).
- **[Medium]** searchable -> OutlinedTextField — Compose has no direct equivalent for SwiftUI's nav-bar-integrated search — Material3's real SearchBar composables have changed shape significantly across versions, so a simpler, stable OutlinedTextField search field was used instead, placed above the content; verify placement/styling, and wire up filtering the underlying content by the query manually (this tool doesn't infer which list to filter).
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** LazyColumn -> items(data) — SwiftUI's List(data, id:) { item in ... } was translated to Compose's real items(data) { item -> ... } LazyListScope function — verify each element's identity/diffing (the id: key path itself wasn't translated into a Compose key = { } argument).
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — Pushing `country` was matched to the .navigationDestination(for: DBModel_Country.self) route by elimination — OneNative can't infer this expression's type, but it's the only type-matched destination on this screen's NavHost (or, with none there, in the project). Translated to navController.navigate("dBModelCountry/${OneNativeRouteValues.put(country)}"); if `country` is actually some other type, this navigates to an unregistered route and throws at runtime — fix the call.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** CountryCell -> CountryCellScreen call — `CountryCell(...)` calls another View in this project that itself got generated as `CountryCellScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `CountryCellScreen`'s own parameters were generated).
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** onChange -> LaunchedEffect — SwiftUI's .onChange(of:) was rewritten to Compose's LaunchedEffect(key) { ... }, re-running whenever the watched value changes; the previous value is remembered, so it does not run when the view appears — verify the effect's timing matches (LaunchedEffect does not necessarily run on the exact same occasions onChange would, depending on the source's own logic).
- **[Medium]** onChange -> LaunchedEffect — SwiftUI's .onChange(of:) was rewritten to Compose's LaunchedEffect(key) { ... }, re-running whenever the watched value changes and when the view appears (`initial: true`) — verify the effect's timing matches (LaunchedEffect does not necessarily run on the exact same occasions onChange would, depending on the source's own logic).
- **[Medium]** ErrorView -> ErrorViewScreen call — `ErrorView(...)` calls another View in this project that itself got generated as `ErrorViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ErrorViewScreen`'s own parameters were generated).
- **[Medium]** CountryDetails -> CountryDetailsScreen call — `CountryDetails(...)` calls another View in this project that itself got generated as `CountryDetailsScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `CountryDetailsScreen`'s own parameters were generated).
- **[Medium]** onAppear -> LaunchedEffect — SwiftUI's .onAppear was rewritten to Compose's LaunchedEffect(Unit) { ... } — verify this runs at the intended time (LaunchedEffect fires once per composition entry, not on every recomposition, which usually matches SwiftUI's onAppear semantics, but re-verify for this case).
- **[Medium]** Parser note — `@Environment(\.injected) var injected` was translated structurally: hoisted as `val injected = LocalInjected.current` — a matching `val LocalInjected = compositionLocalOf<DIContainer> { ... }` declaration was also generated; if this same environment value is used by more than one generated screen, keep only ONE copy of that declaration and import it from the others.
- **[Medium]** Parser note — `defaultView` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — `loadingView` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — Conditional view (`if countries.isEmpty && !searchText.isEmpty`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `loadedView` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — `failedView(error)` (a @ViewBuilder helper function call) was inlined here, substituting `error` for its own `error` parameter throughout its body — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — `content` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.

## CountryCell  _(from `CountriesSwiftUI/UI/CountriesList/CountryCell.swift`)_

Generated: `CountryCellScreen.kt`

- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().heightIn(max = (60).dp).wrapContentHeight(Alignment.CenterVertically, unbounded = true) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** padding modifier — SwiftUI's bare .padding() applies the platform's own standard padding (not zero, which Compose's own all-defaults `Modifier.padding()` would otherwise mean) — mapped to a fixed 16.dp; verify it matches the reference design.
- **[Medium]** font modifier — SwiftUI's .font(.title) was mapped to MaterialTheme.typography.headlineMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** font modifier — SwiftUI's .font(.caption) was mapped to MaterialTheme.typography.labelMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.

## CountryDetails  _(from `CountriesSwiftUI/UI/CountryDetails/CountryDetailsView.swift`)_

Generated: `CountryDetailsScreen.kt`

- **[Medium]** DBModel_Currency: extension → extension members — `DBModel_Currency` (from CountryDetails.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** CountryDetails: extension → extension members — `CountryDetails` (from CountryDetails.swift) was declared in Kotlin with its stored properties.
- **[Medium]** injected: @Environment(\.injected) bridging — `@Environment(\.injected) var injected` was translated structurally: hoisted as `val injected = LocalInjected.current`, backed by a generated `compositionLocalOf<DIContainer>` declaration above this composable — verify whatever provides this value (a `.environment(...)` modifier this tool also translates, or one it doesn't see at all) actually wraps this composable's own call site with `CompositionLocalProvider(LocalInjected provides ...)`. If this same environment value is used by more than one generated screen, keep only ONE copy of its `compositionLocalOf` declaration and import it from the others.
- **[Medium]** local functions of CountryDetails: globals → top-level declarations — The top-level declarations of CountryDetails.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** NavigationLink -> NavHost — This screen used lone NavigationLink(destination:) calls with no NavigationStack/.navigationDestination graph of their own, so OneNative synthesized a self-contained NavHost wrapping this screen's content as the start route and each destination as its own route — this gives the screen its own private nav stack instead of participating in the app's real shared navigation graph (if it has one); verify that's acceptable or wire these routes into the real graph manually.
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** onReceive -> collect — `.onReceive(routingUpdate)` collects the publisher's flow in a LaunchedEffect keyed by it, while the view is shown, as SwiftUI subscribes while the view is on screen.
- **[Medium]** onReceive -> collect — `.onReceive(inspection.notice)` collects the publisher's flow in a LaunchedEffect keyed by it, while the view is shown, as SwiftUI subscribes while the view is on screen.
- **[Medium]** switch -> when dispatch — A @ViewBuilder helper function's `switch details { case .x: X() ... }` dispatcher was inlined and rewritten to a Kotlin `when (details) { Loadable<DBModel_CountryDetails>.x -> { X() } ... }` expression — verify every case is still exhaustively covered.
- **[Medium]** onAppear -> LaunchedEffect — SwiftUI's .onAppear was rewritten to Compose's LaunchedEffect(Unit) { ... } — verify this runs at the intended time (LaunchedEffect fires once per composition entry, not on every recomposition, which usually matches SwiftUI's onAppear semantics, but re-verify for this case).
- **[Medium]** progressViewStyle modifier — Compose's CircularProgressIndicator is the circular style already; `.progressViewStyle(…)` adds nothing to it, so it was dropped rather than emitted as a meaningless Modifier call (a linear style would be a LinearProgressIndicator: change it by hand).
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** listStyle modifier — Compose's LazyColumn has no list-style concept to map to — SwiftUI's list style variants (.plain/.grouped/.insetGrouped/etc.) mostly control background/section-spacing visuals that Compose's LazyColumn doesn't replicate automatically; dropped rather than guessed at — port any visual differences manually.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.
- **[Medium]** Optional binding condition — Swift's `if let url = ...` was translated to a null check plus a force-unwrapped local — safe here since the check right above it already guarantees non-null, but this only handles a single, simple optional binding; verify that's really all the original condition was doing.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** ImageView -> ImageViewScreen call — `ImageView(...)` calls another View in this project that itself got generated as `ImageViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ImageViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (120).dp, height = (80).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** DetailRow -> DetailRowScreen call — `DetailRow(...)` calls another View in this project that itself got generated as `DetailRowScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DetailRowScreen`'s own parameters were generated).
- **[Medium]** DetailRow -> DetailRowScreen call — `DetailRow(...)` calls another View in this project that itself got generated as `DetailRowScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DetailRowScreen`'s own parameters were generated).
- **[Medium]** DetailRow -> DetailRowScreen call — `DetailRow(...)` calls another View in this project that itself got generated as `DetailRowScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DetailRowScreen`'s own parameters were generated).
- **[Medium]** DetailRow -> DetailRowScreen call — `DetailRow(...)` calls another View in this project that itself got generated as `DetailRowScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DetailRowScreen`'s own parameters were generated).
- **[Medium]** Optional binding condition — Swift's `if let neighbors = ...` was translated to a null check plus a force-unwrapped local — safe here since the check right above it already guarantees non-null, but this only handles a single, simple optional binding; verify that's really all the original condition was doing.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.countryDetails) was translated to navController.navigate("countryDetails") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** DetailRow -> DetailRowScreen call — `DetailRow(...)` calls another View in this project that itself got generated as `DetailRowScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DetailRowScreen`'s own parameters were generated).
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** sheet -> ModalBottomSheet — SwiftUI's .sheet(isPresented:) was rewritten to a conditionally-shown Compose ModalBottomSheet — verify the presented content and that dismissal (swipe-down, tap-outside, back button) also resets the binding.
- **[Medium]** environment(\.injected) -> CompositionLocalProvider — SwiftUI's `.environment(\.injected, ...)` was translated to Compose's `CompositionLocalProvider(LocalInjected provides ...) { ... }` wrapping this view's own content — verify every descendant that should see this value actually reads `LocalInjected.current` (or the equivalent `@Environment` property this tool already resolves) rather than being passed it explicitly.
- **[Medium]** ModalFlagView -> ModalFlagViewScreen call — `ModalFlagView(...)` calls another View in this project that itself got generated as `ModalFlagViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ModalFlagViewScreen`'s own parameters were generated).
- **[Medium]** ErrorView -> ErrorViewScreen call — `ErrorView(...)` calls another View in this project that itself got generated as `ErrorViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ErrorViewScreen`'s own parameters were generated).
- **[Medium]** CountryDetails -> CountryDetailsScreen call — `CountryDetails(...)` calls another View in this project that itself got generated as `CountryDetailsScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `CountryDetailsScreen`'s own parameters were generated).
- **[Medium]** Parser note — `@Environment(\.injected) var injected` was translated structurally: hoisted as `val injected = LocalInjected.current` — a matching `val LocalInjected = compositionLocalOf<DIContainer> { ... }` declaration was also generated; if this same environment value is used by more than one generated screen, keep only ONE copy of that declaration and import it from the others.
- **[Medium]** Parser note — `defaultView` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — `loadingView` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — `flagView(url: url)` (a @ViewBuilder helper function call) was inlined here, substituting `url` for its own `url` parameter throughout its body — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — Conditional view (`if let url = country.flag`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `basicInfoSectionView(countryDetails: countryDetails)` (a @ViewBuilder helper function call) was inlined here, substituting `countryDetails` for its own `countryDetails` parameter throughout its body — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — `ForEach(countryDetails.currencies, ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — `currenciesSectionView(currencies: countryDetails.currencies)` (a @ViewBuilder helper function call) was inlined here, substituting `countryDetails.currencies` for its own `currencies` parameter throughout its body — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — Conditional view (`if countryDetails.currencies.count > 0`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `ForEach(neighbors, ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — `neighborsSectionView(neighbors: neighbors)` (a @ViewBuilder helper function call) was inlined here, substituting `neighbors` for its own `neighbors` parameter throughout its body — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — Conditional view (`if neighbors.count  > 0`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if let neighbors = countryDetails.neighbors`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `loadedView(countryDetails)` (a @ViewBuilder helper function call) was inlined here, substituting `countryDetails` for its own `countryDetails` parameter throughout its body — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — `failedView(error)` (a @ViewBuilder helper function call) was inlined here, substituting `error` for its own `error` parameter throughout its body — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — `content` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.
- **[Medium]** Parser note — 1 NavigationLink(destination:) use(s) of this screen, which `CountriesList`'s stack pushes, was translated structurally: the screen got a NavHost of its own for them, nested in the route that shows it, so back pops what it pushed first and then the route, as a link inside a pushed view does on iOS. It is a private stack nested in the route, not the app's shared controller: a link into the screen's pushed destinations from outside it (a deep link to one of them), and a back gesture that should unwind both stacks as one (predictive back), are not modelled.
- **[Low]** Not in the output: `InspectableSheet` (CountriesSwiftUI/UI/CountryDetails/CountryDetailsView.swift:203) — `InspectableSheet` (a `ViewModifier`) has no Kotlin type of its own; check that the screens that use it have what it does

## DetailRow  _(from `CountriesSwiftUI/UI/CountryDetails/DetailRow.swift`)_

Generated: `DetailRowScreen.kt`

- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().heightIn(max = (40).dp).wrapContentHeight(Alignment.CenterVertically, unbounded = true) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** padding modifier — SwiftUI's bare .padding() applies the platform's own standard padding (not zero, which Compose's own all-defaults `Modifier.padding()` would otherwise mean) — mapped to a fixed 16.dp; verify it matches the reference design.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** font modifier — SwiftUI's .font(.headline) was mapped to MaterialTheme.typography.titleMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** font modifier — SwiftUI's .font(.callout) was mapped to MaterialTheme.typography.bodyMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.

## ModalFlagView  _(from `CountriesSwiftUI/UI/CountryDetails/ModalFlagView.swift`)_

Generated: `ModalFlagViewScreen.kt`

- **[Medium]** AttachEnvironmentOverrides modifier -> wrapper — `.modifier(AttachEnvironmentOverrides(...))` applies a ViewModifier of this project; it was generated as the composable `AttachEnvironmentOverrides(...) { content }`, which wraps this view (its state and effects are the composable's). The modifiers written before it apply to the view, the ones after it to the wrapper.
- **[Medium]** onReceive -> collect — `.onReceive(inspection.notice)` collects the publisher's flow in a LaunchedEffect keyed by it, while the view is shown, as SwiftUI subscribes while the view is on screen.
- **[Medium]** navigationTitle (automatic) on the stack root -> LargeTopAppBar — iOS draws the first screen of a NavigationStack with a large title unless told otherwise, so the root got a `LargeTopAppBar` that collapses as the content scrolls (pushed screens keep the plain bar). Set `.navigationBarTitleDisplayMode(.inline)` on the root to keep it compact.
- **[Medium]** navigationBarTitleDisplayMode(.large) -> LargeTopAppBar — A large navigation title became a `LargeTopAppBar` with `TopAppBarDefaults.exitUntilCollapsedScrollBehavior()` wired to the Scaffold through `Modifier.nestedScroll`, so it collapses as the content scrolls like iOS's large title. The collapse only happens when the route's content scrolls (a LazyColumn or verticalScroll).
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** Optional binding condition — Swift's `if let url = ...` was translated to a null check plus a force-unwrapped local — safe here since the check right above it already guarantees non-null, but this only handles a single, simple optional binding; verify that's really all the original condition was doing.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** ImageView -> ImageViewScreen call — `ImageView(...)` calls another View in this project that itself got generated as `ImageViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ImageViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (300).dp, height = (200).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Parser note — Conditional view (`if let url = country.flag`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** @Binding -> state hoisting — `@Binding` `isDisplayed` was state-hoisted, Compose's equivalent of a two-way binding: the screen takes the value plus an `onIsDisplayedChange` callback and calls the callback where the Swift assigned to the binding; every call site in this project passes `{ caller.state = it }` for it (a `$state` argument) — verify any call site outside the converted files does the same.

## RootViewAppearance  _(from `CountriesSwiftUI/UI/RootViewModifier.swift`)_

Generated: `RootViewAppearanceScreen.kt`

- **[Medium]** injected: @Environment(\.injected) bridging — `@Environment(\.injected) var injected` was translated structurally: hoisted as `val injected = LocalInjected.current`, backed by a generated `compositionLocalOf<DIContainer>` declaration above this composable — verify whatever provides this value (a `.environment(...)` modifier this tool also translates, or one it doesn't see at all) actually wraps this composable's own call site with `CompositionLocalProvider(LocalInjected provides ...)`. If this same environment value is used by more than one generated screen, keep only ONE copy of its `compositionLocalOf` declaration and import it from the others.
- **[Medium]** local functions of RootViewAppearance: globals → top-level declarations — The top-level declarations of RootViewAppearance.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** onReceive -> collect — `.onReceive(stateUpdate)` collects the publisher's flow in a LaunchedEffect keyed by it, while the view is shown, as SwiftUI subscribes while the view is on screen.
- **[Medium]** onReceive -> collect — `.onReceive(inspection.notice)` collects the publisher's flow in a LaunchedEffect keyed by it, while the view is shown, as SwiftUI subscribes while the view is on screen.
- **[Medium]** ignoresSafeArea modifier — SwiftUI's `.ignoresSafeArea`: a view that reaches the edge of the safe area goes on behind the system bar; one under a bar of the app stays below it.
- **[Medium]** blur modifier — SwiftUI's `.blur(radius:)` is Compose's `Modifier.blur(radius.dp)`, which Android draws from Android 12 (API 31) only: on older devices the view is not blurred. Kotlin has no ternary operator: the radius's `cond ? a : b` is `if (cond) a else b`.
- **[Medium]** Parser note — `@Environment(\.injected) var injected` was translated structurally: hoisted as `val injected = LocalInjected.current` — a matching `val LocalInjected = compositionLocalOf<DIContainer> { ... }` declaration was also generated; if this same environment value is used by more than one generated screen, keep only ONE copy of that declaration and import it from the others.

## AppEnvironmentRootView  _(from `CountriesSwiftUI/Core/App.swift`)_

Generated: `AppEnvironmentRootViewScreen.kt`

- **[Medium]** environment(\.injected) -> CompositionLocalProvider — SwiftUI's `.environment(\.injected, ...)` was translated to Compose's `CompositionLocalProvider(LocalInjected provides ...) { ... }` wrapping this view's own content — verify every descendant that should see this value actually reads `LocalInjected.current` (or the equivalent `@Environment` property this tool already resolves) rather than being passed it explicitly.
- **[Medium]** AttachEnvironmentOverrides modifier -> wrapper — `.modifier(AttachEnvironmentOverrides(...))` applies a ViewModifier of this project; it was generated as the composable `AttachEnvironmentOverrides(...) { content }`, which wraps this view (its state and effects are the composable's). The modifiers written before it apply to the view, the ones after it to the wrapper.
- **[Medium]** RootViewAppearance modifier -> wrapper — `.modifier(RootViewAppearance(...))` applies a ViewModifier of this project; it was generated as the composable `RootViewAppearance(...) { content }`, which wraps this view (its state and effects are the composable's). The modifiers written before it apply to the view, the ones after it to the wrapper.
- **[Medium]** modelContainer modifier — SwiftData's `.modelContainer(...)` gives the views below it the container their `@Query` and `@Environment(\.modelContext)` read; on Android the Room database (`AppDatabase`) is app-wide and those views read it directly, so nothing is provided here. A container built separately (in memory, for previews or tests) is not the one they read.
- **[Medium]** CountriesList -> CountriesListScreen call — `CountriesList(...)` calls another View in this project that itself got generated as `CountriesListScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `CountriesListScreen`'s own parameters were generated).
- **[Medium]** font modifier — SwiftUI's .font(.caption2) was mapped to MaterialTheme.typography.labelSmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Parser note — Conditional view (`if modelContainer.isStub`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if isRunningTests`) was preserved structurally — verify the condition and branches compile as translated.

## AppDelegateRootView  _(from `CountriesSwiftUI/Core/AppDelegate.swift`)_

Generated: `AppDelegateRootViewScreen.kt`

No review items — every construct used was a direct, unambiguous mapping.

## App  _(from `CountriesSwiftUI/Core/App.swift`)_

Generated: `App.kt`

- **[Medium]** AppEnvironment: extension → extension members — `AppEnvironment` (from CountriesSwiftUI/Core/App.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## AppState  _(from `CountriesSwiftUI/Core/AppState.swift`)_

Generated: `AppState.kt`

- **[Medium]** AppState: struct → data class — `AppState` (from CountriesSwiftUI/Core/AppState.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** AppState: extension → extension members — `AppState` (from CountriesSwiftUI/Core/AppState.swift) was declared in Kotlin with its stored properties.
- **[Medium]** AppState: extension → extension members — `AppState` (from CountriesSwiftUI/Core/AppState.swift) was declared in Kotlin with its stored properties.
- **[Medium]** AppState: extension → extension members — `AppState` (from CountriesSwiftUI/Core/AppState.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## DeepLinksHandler  _(from `CountriesSwiftUI/Core/DeepLinksHandler.swift`)_

Generated: `DeepLinksHandler.kt`

- **[Medium]** DeepLink: enum → sealed class — `DeepLink` (from CountriesSwiftUI/Core/DeepLinksHandler.swift) was declared in Kotlin with its stored properties.
- **[Medium]** DeepLinksHandler: protocol → interface — `DeepLinksHandler` (from CountriesSwiftUI/Core/DeepLinksHandler.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** RealDeepLinksHandler: struct → data class — `RealDeepLinksHandler` (from CountriesSwiftUI/Core/DeepLinksHandler.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## PushNotificationsHandler  _(from `CountriesSwiftUI/Core/PushNotificationsHandler.swift`)_

Generated: `PushNotificationsHandler.kt`

- **[Medium]** PushNotificationsHandler: protocol → interface — `PushNotificationsHandler` (from CountriesSwiftUI/Core/PushNotificationsHandler.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** RealPushNotificationsHandler: class → class — `RealPushNotificationsHandler` (from CountriesSwiftUI/Core/PushNotificationsHandler.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** RealPushNotificationsHandler: extension → extension members — `RealPushNotificationsHandler` (from CountriesSwiftUI/Core/PushNotificationsHandler.swift) was declared in Kotlin with its stored properties.

## SystemEventsHandler  _(from `CountriesSwiftUI/Core/SystemEventsHandler.swift`)_

Generated: `SystemEventsHandler.kt`

- **[Medium]** SystemEventsHandler: protocol → interface — `SystemEventsHandler` (from CountriesSwiftUI/Core/SystemEventsHandler.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** RealSystemEventsHandler: struct → data class — `RealSystemEventsHandler` (from CountriesSwiftUI/Core/SystemEventsHandler.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** NotificationCenter: extension → extension members — `NotificationCenter` (from CountriesSwiftUI/Core/SystemEventsHandler.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Notification: extension → extension members — `Notification` (from CountriesSwiftUI/Core/SystemEventsHandler.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## AppEnvironment  _(from `CountriesSwiftUI/DependencyInjection/AppEnvironment.swift`)_

Generated: `AppEnvironment.kt`

- **[Medium]** AppEnvironment: struct → data class — `AppEnvironment` (from CountriesSwiftUI/DependencyInjection/AppEnvironment.swift) was declared in Kotlin with its stored properties.
- **[Medium]** AppEnvironment: extension → extension members — `AppEnvironment` (from CountriesSwiftUI/DependencyInjection/AppEnvironment.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## DIContainer  _(from `CountriesSwiftUI/DependencyInjection/DIContainer.swift`)_

Generated: `DIContainer.kt`

- **[Medium]** DIContainer: struct → data class — `DIContainer` (from CountriesSwiftUI/DependencyInjection/DIContainer.swift) was declared in Kotlin with its stored properties.
- **[Medium]** DIContainer: extension → extension members — `DIContainer` (from CountriesSwiftUI/DependencyInjection/DIContainer.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## CountriesInteractor  _(from `CountriesSwiftUI/Interactors/CountriesInteractor.swift`)_

Generated: `CountriesInteractor.kt`

- **[Medium]** CountriesInteractor: protocol → interface — `CountriesInteractor` (from CountriesSwiftUI/Interactors/CountriesInteractor.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** RealCountriesInteractor: struct → data class — `RealCountriesInteractor` (from CountriesSwiftUI/Interactors/CountriesInteractor.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** StubCountriesInteractor: struct → data class — `StubCountriesInteractor` (from CountriesSwiftUI/Interactors/CountriesInteractor.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## ImagesInteractor  _(from `CountriesSwiftUI/Interactors/ImagesInteractor.swift`)_

Generated: `ImagesInteractor.kt`

- **[Medium]** ImagesInteractor: protocol → interface — `ImagesInteractor` (from CountriesSwiftUI/Interactors/ImagesInteractor.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** RealImagesInteractor: struct → data class — `RealImagesInteractor` (from CountriesSwiftUI/Interactors/ImagesInteractor.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** StubImagesInteractor: struct → data class — `StubImagesInteractor` (from CountriesSwiftUI/Interactors/ImagesInteractor.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## UserPermissionsInteractor  _(from `CountriesSwiftUI/Interactors/UserPermissionsInteractor.swift`)_

Generated: `UserPermissionsInteractor.kt`

- **[Medium]** Permission: enum → enum class — `Permission` (from CountriesSwiftUI/Interactors/UserPermissionsInteractor.swift) was declared in Kotlin with its stored properties.
- **[Medium]** Permission: extension → extension members — `Permission` (from CountriesSwiftUI/Interactors/UserPermissionsInteractor.swift) was declared in Kotlin with its stored properties.
- **[Medium]** UserPermissionsInteractor: protocol → interface — `UserPermissionsInteractor` (from CountriesSwiftUI/Interactors/UserPermissionsInteractor.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** SystemNotificationsSettings: protocol → interface — `SystemNotificationsSettings` (from CountriesSwiftUI/Interactors/UserPermissionsInteractor.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** SystemNotificationsCenter: protocol → interface — `SystemNotificationsCenter` (from CountriesSwiftUI/Interactors/UserPermissionsInteractor.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** RealUserPermissionsInteractor: class → class — `RealUserPermissionsInteractor` (from CountriesSwiftUI/Interactors/UserPermissionsInteractor.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** UNAuthorizationStatus: extension → extension members — `UNAuthorizationStatus` (from CountriesSwiftUI/Interactors/UserPermissionsInteractor.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** RealUserPermissionsInteractor: extension → extension members — `RealUserPermissionsInteractor` (from CountriesSwiftUI/Interactors/UserPermissionsInteractor.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** StubUserPermissionsInteractor: class → class — `StubUserPermissionsInteractor` (from CountriesSwiftUI/Interactors/UserPermissionsInteractor.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## CountriesDBRepository  _(from `CountriesSwiftUI/Repositories/Database/CountriesDBRepository.swift`)_

Generated: `CountriesDBRepository.kt`

- **[Medium]** CountriesDBRepository: protocol → interface — `CountriesDBRepository` (from CountriesSwiftUI/Repositories/Database/CountriesDBRepository.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** MainDBRepository: class → class — `MainDBRepository` (from CountriesSwiftUI/Repositories/Database/CountriesDBRepository.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** MainDBRepository: extension → extension members — `MainDBRepository` (from CountriesSwiftUI/Repositories/Database/CountriesDBRepository.swift) was declared in Kotlin with its stored properties.
- **[Medium]** ApiModel_Country: extension → extension members — `ApiModel_Country` (from CountriesSwiftUI/Repositories/Database/CountriesDBRepository.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** ApiModel_Currency: extension → extension members — `ApiModel_Currency` (from CountriesSwiftUI/Repositories/Database/CountriesDBRepository.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** SwiftData -> Room — the screen's composable was not found, so the SwiftData queries were not wired

## ModelContainer  _(from `CountriesSwiftUI/Repositories/Database/ModelContainer.swift`)_

Generated: `ModelContainer.kt`

- **[Medium]** ModelContainer: extension → extension members — `ModelContainer` (from CountriesSwiftUI/Repositories/Database/ModelContainer.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## AppSchema  _(from `CountriesSwiftUI/Repositories/Models/AppSchema.swift`)_

Generated: `AppSchema.kt`

- **[Medium]** DBModel: enum → enum class — `DBModel` (from CountriesSwiftUI/Repositories/Models/AppSchema.swift) was declared in Kotlin with its stored properties.
- **[Medium]** Schema: extension → extension members — `Schema` (from CountriesSwiftUI/Repositories/Models/AppSchema.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Country  _(from `CountriesSwiftUI/Repositories/Models/Country.swift`)_

Generated: `Country.kt`

- **[Medium]** DBModel: extension → extension members — `DBModel` (from CountriesSwiftUI/Repositories/Models/Country.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** ApiModel: extension → extension members — `ApiModel` (from CountriesSwiftUI/Repositories/Models/Country.swift) was declared in Kotlin with its stored properties. Also: its conformance(s) to CodingKey weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).

## CountryCurrency  _(from `CountriesSwiftUI/Repositories/Models/CountryCurrency.swift`)_

Generated: `CountryCurrency.kt`

- **[Medium]** ApiModel: extension → extension members — `ApiModel` (from CountriesSwiftUI/Repositories/Models/CountryCurrency.swift) was declared in Kotlin with its stored properties.

## CountryDetails  _(from `CountriesSwiftUI/Repositories/Models/CountryDetails.swift`)_

Generated: `CountryDetails.kt`

- **[Medium]** ApiModel: extension → extension members — `ApiModel` (from CountriesSwiftUI/Repositories/Models/CountryDetails.swift) was declared in Kotlin with its stored properties.

## MockedData  _(from `CountriesSwiftUI/Repositories/Models/MockedData.swift`)_

Generated: `MockedData.kt`

- **[Medium]** ApiModel_Country: extension → extension members — `ApiModel_Country` (from CountriesSwiftUI/Repositories/Models/MockedData.swift) was declared in Kotlin with its stored properties.
- **[Medium]** ApiModel_CountryDetails: extension → extension members — `ApiModel_CountryDetails` (from CountriesSwiftUI/Repositories/Models/MockedData.swift) was declared in Kotlin with its stored properties.
- **[Medium]** ApiModel_Currency: extension → extension members — `ApiModel_Currency` (from CountriesSwiftUI/Repositories/Models/MockedData.swift) was declared in Kotlin with its stored properties.

## CountriesWebRepository  _(from `CountriesSwiftUI/Repositories/WebAPI/CountriesWebRepository.swift`)_

Generated: `CountriesWebRepository.kt`

- **[Medium]** CountriesWebRepository: protocol → interface — `CountriesWebRepository` (from CountriesSwiftUI/Repositories/WebAPI/CountriesWebRepository.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** RealCountriesWebRepository: struct → data class — `RealCountriesWebRepository` (from CountriesSwiftUI/Repositories/WebAPI/CountriesWebRepository.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** RealCountriesWebRepository: extension → extension members — `RealCountriesWebRepository` (from CountriesSwiftUI/Repositories/WebAPI/CountriesWebRepository.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** RealCountriesWebRepository_API: extension → extension members — `RealCountriesWebRepository_API` (from CountriesSwiftUI/Repositories/WebAPI/CountriesWebRepository.swift) was declared in Kotlin with its stored properties.

## ImagesWebRepository  _(from `CountriesSwiftUI/Repositories/WebAPI/ImagesWebRepository.swift`)_

Generated: `ImagesWebRepository.kt`

- **[Medium]** ImagesWebRepository: protocol → interface — `ImagesWebRepository` (from CountriesSwiftUI/Repositories/WebAPI/ImagesWebRepository.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** RealImagesWebRepository: struct → data class — `RealImagesWebRepository` (from CountriesSwiftUI/Repositories/WebAPI/ImagesWebRepository.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## PushTokenWebRepository  _(from `CountriesSwiftUI/Repositories/WebAPI/PushTokenWebRepository.swift`)_

Generated: `PushTokenWebRepository.kt`

- **[Medium]** PushTokenWebRepository: protocol → interface — `PushTokenWebRepository` (from CountriesSwiftUI/Repositories/WebAPI/PushTokenWebRepository.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** RealPushTokenWebRepository: struct → data class — `RealPushTokenWebRepository` (from CountriesSwiftUI/Repositories/WebAPI/PushTokenWebRepository.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## WebRepository  _(from `CountriesSwiftUI/Repositories/WebAPI/WebRepository.swift`)_

Generated: `WebRepository.kt`

- **[Medium]** ApiModel: enum → enum class — `ApiModel` (from CountriesSwiftUI/Repositories/WebAPI/WebRepository.swift) was declared in Kotlin with its stored properties.
- **[Medium]** WebRepository: protocol → interface — `WebRepository` (from CountriesSwiftUI/Repositories/WebAPI/WebRepository.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** WebRepository: extension → extension members — `WebRepository` (from CountriesSwiftUI/Repositories/WebAPI/WebRepository.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `call`: its `decoder` parameter (a `TopLevelDecoder`) was left out: JSON (kotlinx.serialization) is the one decoder translated.
- **[Medium]** APICall: protocol → interface — `APICall` (from CountriesSwiftUI/Repositories/WebAPI/WebRepository.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** APIError: enum → sealed class — `APIError` (from CountriesSwiftUI/Repositories/WebAPI/WebRepository.swift) was declared in Kotlin with its stored properties.
- **[Medium]** APIError: extension → extension members — `APIError` (from CountriesSwiftUI/Repositories/WebAPI/WebRepository.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: the conformance(s) it adds (LocalizedError) weren't carried over.
- **[Medium]** APICall: extension → extension members — `APICall` (from CountriesSwiftUI/Repositories/WebAPI/WebRepository.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** HTTPCodes: extension → extension members — `HTTPCodes` (from CountriesSwiftUI/Repositories/WebAPI/WebRepository.swift) was declared in Kotlin with its stored properties.
- **[Medium]** top-level declarations in CountriesSwiftUI/Repositories/WebAPI/WebRepository.swift: globals → top-level declarations — The top-level declarations of CountriesSwiftUI/Repositories/WebAPI/WebRepository.swift were declared in Kotlin with its stored properties.

## LocaleReader  _(from `CountriesSwiftUI/UI/CountriesList/LocaleReader.swift`)_

Generated: `LocaleReader.kt`

- **[Medium]** CountriesList: extension → extension members — `CountriesList` (from CountriesSwiftUI/UI/CountriesList/LocaleReader.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to EnvironmentalModifier weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface); its conformance(s) to ViewModifier weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).

## CancelBag  _(from `CountriesSwiftUI/Utilities/CancelBag.swift`)_

Generated: `CancelBag.kt`

- **[Medium]** CancelBag: class → class — `CancelBag` (from CountriesSwiftUI/Utilities/CancelBag.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Cancellable: extension → extension members — `Cancellable` (from CountriesSwiftUI/Utilities/CancelBag.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Task: extension → extension members — `Task` (from CountriesSwiftUI/Utilities/CancelBag.swift) was declared in Kotlin with its stored properties. Also: the conformance(s) it adds (@retroactive Cancellable) weren't carried over.

## Helpers  _(from `CountriesSwiftUI/Utilities/Helpers.swift`)_

Generated: `Helpers.kt`

- **[Medium]** ProcessInfo: extension → extension members — `ProcessInfo` (from CountriesSwiftUI/Utilities/Helpers.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** String: extension → extension members — `String` (from CountriesSwiftUI/Utilities/Helpers.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Locale: extension → extension members — `Locale` (from CountriesSwiftUI/Utilities/Helpers.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Result: extension → extension members — `Result` (from CountriesSwiftUI/Utilities/Helpers.swift) was declared in Kotlin with its stored properties.
- **[Medium]** Inspection: class → class — `Inspection` (from CountriesSwiftUI/Utilities/Helpers.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** top-level declarations in CountriesSwiftUI/Utilities/Helpers.swift: globals → top-level declarations — The top-level declarations of CountriesSwiftUI/Utilities/Helpers.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Not in the output: `isSuccess` of `extension Result` (CountriesSwiftUI/Utilities/Helpers.swift:41) — no Kotlin function or property has this name; check that what the app does with it is in the output, or write it by hand

## Loadable  _(from `CountriesSwiftUI/Utilities/Loadable.swift`)_

Generated: `Loadable.kt`

- **[Medium]** Loadable: enum → sealed class — `Loadable` (from CountriesSwiftUI/Utilities/Loadable.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Loadable: extension → extension members — `Loadable` (from CountriesSwiftUI/Utilities/Loadable.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** SomeOptional: protocol → interface — `SomeOptional` (from CountriesSwiftUI/Utilities/Loadable.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`. Also: a `associatedtype` member wasn't carried over.
- **[Medium]** ValueIsMissingError: struct → data class — `ValueIsMissingError` (from CountriesSwiftUI/Utilities/Loadable.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Optional: extension → extension members — `Optional` (from CountriesSwiftUI/Utilities/Loadable.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: the conformance(s) it adds (SomeOptional) weren't carried over.
- **[Medium]** Loadable: extension → extension members — `Loadable` (from CountriesSwiftUI/Utilities/Loadable.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Loadable: extension → extension members — `Loadable` (from CountriesSwiftUI/Utilities/Loadable.swift) was declared in Kotlin with its stored properties. Also: the conformance(s) it adds (Equatable) weren't carried over.
- **[Medium]** LoadableSubject: extension → extension members — `LoadableSubject` (from CountriesSwiftUI/Utilities/Loadable.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** top-level declarations in CountriesSwiftUI/Utilities/Loadable.swift: globals → top-level declarations — The top-level declarations of CountriesSwiftUI/Utilities/Loadable.swift were declared in Kotlin with its stored properties.
- **[Low]** Not in the output: operator `==` of `Loadable` (CountriesSwiftUI/Utilities/Loadable.swift:102) — `==` isn't translated: a Kotlin data class compares all its properties, any other class only whether both are the same object. Write an `equals` by hand when the Swift compares something else

## Store  _(from `CountriesSwiftUI/Utilities/Store.swift`)_

Generated: `Store.kt`

- **[Medium]** Store: extension → extension members — `Store` (from CountriesSwiftUI/Utilities/Store.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Binding: extension → extension members — `Binding` (from CountriesSwiftUI/Utilities/Store.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Binding: extension → extension members — `Binding` (from CountriesSwiftUI/Utilities/Store.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: a `typealias` member wasn't carried over.
- **[Medium]** top-level declarations in CountriesSwiftUI/Utilities/Store.swift: globals → top-level declarations — The top-level declarations of CountriesSwiftUI/Utilities/Store.swift were declared in Kotlin with its stored properties.

## AppDelegate  _(from `CountriesSwiftUI/Core/AppDelegate.swift`)_

Generated: `AppDelegate.kt`

- **[Medium]** AppDelegate: class → class — `AppDelegate` (from CountriesSwiftUI/Core/AppDelegate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: AppDelegate's app-delegate callbacks (`application`) are not part of the class: the launch and foreground/background ones are in Application / MainActivity (App lifecycle), any other is not translated.

## OneNativeLocalized  _(from ``)_

Generated: `OneNativeLocalized.kt`

- **[Medium]** Localized text — A key known only when the app runs (`NSLocalizedString(self, comment:)`) is looked up with `localizedText`, which gives the key itself when the string table does not have it. A plural needs its count, so its key is not in there.

## EnvironmentEntries  _(from ``)_

Generated: `EnvironmentEntries.kt`

- **[Medium]** @Entry environment values -> CompositionLocal — Each `@Entry var` of `extension EnvironmentValues` the screens read (`injected`) is one `compositionLocalOf` here, read with `.current` where Swift had `@Environment(\.name)`.

## OneNativeLayout  _(from ``)_

Generated: `OneNativeLayout.kt`

- **[Medium]** SwiftUI layout modifiers -> OneNativeLayout — `fixedSize`, `ignoresSafeArea`, `containerRelativeFrame` and `allowsHitTesting` are Compose layout and input modifiers of the same names.

## OneNativeComputed  _(from ``)_

Generated: `OneNativeComputed.kt`

- **[Medium]** Computed properties of a view -> OneNativeComputed — A read-only computed property of a SwiftUI view is a local of its composable delegated to its getter (`val x: T by OneNativeComputed(::xGetter)`), read again on each use as Swift's getter is.

## OneNativeCardRows  _(from ``)_

Generated: `OneNativeCardRows.kt`

- **[Medium]** List(data) -> oneNativeCardRows — SwiftUI's `List(data) { row }` is one card of rows; each row is written as a slice of it, so the list stays lazy.

## OneNativeNavigationPath  _(from ``)_

Generated: `OneNativeNavigationPath.kt`

- **[Medium]** NavigationPath read in an effect -> OneNativeNavigationPath — A screen's NavigationPath that an effect still reads or pushes to is a local over its NavController's back stack (`isEmpty()`, `count`, `append`, `removeLast()`); verify the push targets a destination the NavHost declares.

## OneNativeRouteValues  _(from ``)_

Generated: `OneNativeRouteValues.kt`

- **[Medium]** A route by a type Navigation Compose cannot serialize -> OneNativeRouteValues — The value of a link by a type with no `@Serializable` form (a Room entity, a struct declared elsewhere) is kept in memory under a key the route carries; it lives for the process, and a process death loses the screen's argument.

## OneNativeSystemEvents  _(from ``)_

Generated: `OneNativeSystemEvents.kt`

- **[Medium]** Apple system types -> OneNativeSystemEvents — The Apple enums the lifecycle and notification code names are declared in OneNativeSystemEvents.kt, with their cases.

## OneNativeBinding  _(from ``)_

Generated: `OneNativeBinding.kt`

- **[Medium]** Binding -> OneNativeBinding — SwiftUI's `Binding` used as a value is a Kotlin `Binding` of a getter and a setter (`OneNativeBinding.kt`); a view's `$state` passed as one reads and writes the composable's state.

## OneNativeKeyPath  _(from ``)_

Generated: `OneNativeKeyPath.kt`

- **[Medium]** WritableKeyPath -> OneNativeKeyPath — A Swift `WritableKeyPath` is a Kotlin `WritableKeyPath` that reads like a function of its root and writes into a copy of the root (`root.copy(a = root.a.copy(b = value))`), as Swift writes into a struct; a key path through a class's property needs writing in place instead.

## OneNativeCoding  _(from ``)_

Generated: `OneNativeCoding.kt`

- **[Medium]** init(from:) / encode(to:) → KSerializer — A type that codes itself is read and written through Swift's containers over kotlinx.serialization's JSON (`OneNativeCoding.kt`). A `Date` is the seconds since 2001-01-01 unless the decoder has a strategy.

## OneNativeSerializers  _(from ``)_

Generated: `OneNativeSerializers.kt`

- **[Medium]** Codable URL -> UriSerializer — A `URL` property of a `Codable` model is read and written as its text (`android.net.Uri.parse`); Swift's `URL` decoding rejects text that is no URL, `Uri.parse` does not.
- **[Medium]** Codable UUID -> UuidSerializer — A `UUID` property of a `Codable` model is read and written as its text.
- **[Medium]** Codable Date -> DateSerializer — A `Date` property of a `Codable` model is the seconds since 2001-01-01, Swift's default; ISO 8601 text is read too. A coder's `dateDecodingStrategy` / `dateEncodingStrategy` changes the form; `.custom` is not translated.
- **[Medium]** Codable Decimal -> DecimalSerializer — A `Decimal` property of a `Codable` model is a JSON number, read with all its digits.

## OneNativeUrl  _(from ``)_

Generated: `OneNativeUrl.kt`

- **[Medium]** URL(string:) -> swiftUrl — Swift's `URL(string:)` is `swiftUrl(text)`: null where `java.net.URI` rejects the text, as Swift's is nil; the two parsers' rules are close, not identical.

## OneNativeFoundation  _(from ``)_

Generated: `OneNativeFoundation.kt`

- **[Medium]** localizedStandardContains, localizedDescription -> OneNativeFoundation — `localizedStandardContains` ignores case and diacritics (not the user's locale rules); `localizedDescription` is the throwable's message.

## OneNativeGrouped  _(from ``)_

Generated: `OneNativeGrouped.kt`

- **[Medium]** A whole number in a Text -> OneNativeGrouped — SwiftUI writes a whole number in a `Text` with the digit groups of the device's language (43,851,043), a year too (2,027), and so does the converted screen. `Text(verbatim:)`, `String(n)` and `String(format:)` are not grouped.

## OneNativeJson  _(from ``)_

Generated: `OneNativeJson.kt`

- **[Medium]** JSONDecoder -> kotlinx.serialization — `JSONDecoder().decode(T.self, from: data)` is `swiftDecode<T>(data)`: kotlinx.serialization over the `@Serializable` model, ignoring unknown keys, with Swift's rule for numbers (`"5"` is no `Int`, `5.0` is one). A `JSONDecoder` given a strategy applies `.useDefaultKeys`, `.convertFromSnakeCase` (`.convertToSnakeCase` of an encoder), `.deferredToDate`, `.iso8601`, `.secondsSince1970`, `.millisecondsSince1970` and `.formatted` of a formatter with a fixed `dateFormat`; one of another kind (`.custom`, or a formatter that is not made in the same body) leaves its method a stub.

## OneNativeTextCharacters  _(from ``)_

Generated: `OneNativeTextCharacters.kt`

- **[Medium]** String.count -> OneNativeTextCharacters.kt — Swift counts the characters a reader sees (an emoji with a skin tone is one), and `count()`, `take` and `drop` of a text do so here. What is one character follows the Unicode version of the device: before Android 8 such an emoji is two.

## OneNativeAppContext  _(from ``)_

Generated: `OneNativeAppContext.kt`

- **[Medium]** Application context — Code that reaches an app-wide service without a context in Swift (a SwiftData container) reads the application's context from `OneNativeAppContext`, set first by the generated Application class.

## HttpSupport  _(from ``)_

Generated: `HttpSupport.kt`

- **[Medium]** URLSession -> OkHttp — Swift's `URLSession` / `URLRequest` / `HTTPURLResponse` are HttpSupport.kt's, over OkHttp on the IO dispatcher; a request's `Data` body and a response's `Data` are bytes. The session's caching and background sessions are not translated. A session's delegate (`URLSession(configuration:delegate:delegateQueue:)`) is told an upload task's progress and end, and a web socket's opening and closing, on the session's delegate queue (remaining-issues 326); its other methods are not called.

## OneNativeImage  _(from ``)_

Generated: `OneNativeImage.kt`

- **[Medium]** UIImage -> Bitmap — A `UIImage` is an Android `Bitmap` (`OneNativeImage.kt`); `UIImage(data:)` decodes with BitmapFactory. Scale, orientation and SF Symbols are not carried.

## OneNativeUIApplication  _(from ``)_

Generated: `OneNativeUIApplication.kt`

- **[Medium]** UIApplication.shared.open -> Intent — `UIApplication.shared.open(url)` starts an activity from the application context: the settings URL opens the app's page in the system settings, any other URL a view intent.

## OneNativeProcessInfo  _(from ``)_

Generated: `OneNativeProcessInfo.kt`

- **[Medium]** ProcessInfo -> the process environment — `ProcessInfo.processInfo.environment` is the Android process's environment (`System.getenv()`): an Xcode test run's variables are not set there.

## ScalarTypes  _(from ``)_

Generated: `ScalarTypes.kt`

- **[Medium]** Swift scalar type names — Swift's fixed-width integers and `Never` have no Kotlin declaration, so ScalarTypes.kt aliases the ones the generated code still uses: `Int32` is `Int`, `Int64` is `Long`, `Int16` is `Short`, `Int8` is `Byte`, `Never` is `Nothing`, and the unsigned integers are the signed type that holds their range (`UInt8`, `UInt16` are `Int`; `UInt32` is `Long`; `UInt64` and `UInt` are `Long`, so a value above `Long.MAX_VALUE` wraps). Numeric initialisers (`Int32(x)`, `Double(x)`) became conversions (`x.toInt()`, `x.toDouble()`): a failable `Int("12")` of a String is `toInt()`, which throws on bad input instead of giving nil. Not compiled.

## AppDatabase  _(from ``)_

Generated: `AppDatabase.kt`

- **[Medium]** SwiftData -> Room — 3 `@Model` class(es) became Room entities (`AppDatabase.kt`: entity, DAO and database, with a generated `Long` key; a `Date` is epoch milliseconds, and a `Codable` enum the name of its case), each `@Query` a DAO method collected with `collectAsState`, and `modelContext.insert` / `delete` calls in a coroutine scope. A relationship is a table of pairs, read one level deep with each row, and a delete follows its `deleteRule`. When an update changes a model, the installed database is brought to it with its rows (`StoreMigration.kt`), as SwiftData's own lightweight migration does; an attribute that became unique keeps one row for each value, and the rows of a model that is gone stay in the file. An object of a model that the app changes in place is one live object for its row: a view that reads it is drawn again, and the change is saved by itself. The custom stages of a `SchemaMigrationPlan`, `@Attribute` options other than `.unique` and `originalName:`, and CloudKit are not translated. Room needs the KSP plugin and its dependencies, which the generated build files add.

## StoreMigration  _(from ``)_

Generated: `StoreMigration.kt`

No review items — every construct used was a direct, unambiguous mapping.

