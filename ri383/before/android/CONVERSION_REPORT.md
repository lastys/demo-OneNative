# OneNative Conversion Report

Target platform: **Android**
Screens converted: **17**

## HomeView  _(from `HomeView.swift`)_

Generated: `HomeViewScreen.kt`

- **[Medium]** NavigationLink -> NavHost — This screen used lone NavigationLink(destination:) calls with no NavigationStack/.navigationDestination graph of their own, so OneNative synthesized a self-contained NavHost wrapping this screen's content as the start route and each destination as its own route — this gives the screen its own private nav stack instead of participating in the app's real shared navigation graph (if it has one); verify that's acceptable or wire these routes into the real graph manually.
- **[Medium]** navigationTitle (automatic) on the stack root -> LargeTopAppBar — iOS draws the first screen of a NavigationStack with a large title unless told otherwise, so the root got a `LargeTopAppBar` that collapses as the content scrolls (pushed screens keep the plain bar). Set `.navigationBarTitleDisplayMode(.inline)` on the root to keep it compact.
- **[Medium]** navigationBarTitleDisplayMode(.large) -> LargeTopAppBar — A large navigation title became a `LargeTopAppBar` with `TopAppBarDefaults.exitUntilCollapsedScrollBehavior()` wired to the Scaffold through `Modifier.nestedScroll`, so it collapses as the content scrolls like iOS's large title. The collapse only happens when the route's content scrolls (a LazyColumn or verticalScroll).
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenAView) was translated to navController.navigate("screenAView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenBView) was translated to navController.navigate("screenBView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenCView) was translated to navController.navigate("screenCView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenDView) was translated to navController.navigate("screenDView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenEView) was translated to navController.navigate("screenEView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenFView) was translated to navController.navigate("screenFView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenGView) was translated to navController.navigate("screenGView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenHView) was translated to navController.navigate("screenHView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenIView) was translated to navController.navigate("screenIView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenJView) was translated to navController.navigate("screenJView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenKView) was translated to navController.navigate("screenKView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenLView) was translated to navController.navigate("screenLView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenMView) was translated to navController.navigate("screenMView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenNView) was translated to navController.navigate("screenNView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.screenOView) was translated to navController.navigate("screenOView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** ScreenAView -> ScreenAViewScreen call — `ScreenAView(...)` calls another View in this project that itself got generated as `ScreenAViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenAViewScreen`'s own parameters were generated).
- **[Medium]** ScreenBView -> ScreenBViewScreen call — `ScreenBView(...)` calls another View in this project that itself got generated as `ScreenBViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenBViewScreen`'s own parameters were generated).
- **[Medium]** ScreenCView -> ScreenCViewScreen call — `ScreenCView(...)` calls another View in this project that itself got generated as `ScreenCViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenCViewScreen`'s own parameters were generated).
- **[Medium]** ScreenDView -> ScreenDViewScreen call — `ScreenDView(...)` calls another View in this project that itself got generated as `ScreenDViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenDViewScreen`'s own parameters were generated).
- **[Medium]** ScreenEView -> ScreenEViewScreen call — `ScreenEView(...)` calls another View in this project that itself got generated as `ScreenEViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenEViewScreen`'s own parameters were generated).
- **[Medium]** ScreenFView -> ScreenFViewScreen call — `ScreenFView(...)` calls another View in this project that itself got generated as `ScreenFViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenFViewScreen`'s own parameters were generated).
- **[Medium]** ScreenGView -> ScreenGViewScreen call — `ScreenGView(...)` calls another View in this project that itself got generated as `ScreenGViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenGViewScreen`'s own parameters were generated).
- **[Medium]** ScreenHView -> ScreenHViewScreen call — `ScreenHView(...)` calls another View in this project that itself got generated as `ScreenHViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenHViewScreen`'s own parameters were generated).
- **[Medium]** ScreenIView -> ScreenIViewScreen call — `ScreenIView(...)` calls another View in this project that itself got generated as `ScreenIViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenIViewScreen`'s own parameters were generated).
- **[Medium]** ScreenJView -> ScreenJViewScreen call — `ScreenJView(...)` calls another View in this project that itself got generated as `ScreenJViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenJViewScreen`'s own parameters were generated).
- **[Medium]** ScreenKView -> ScreenKViewScreen call — `ScreenKView(...)` calls another View in this project that itself got generated as `ScreenKViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenKViewScreen`'s own parameters were generated).
- **[Medium]** ScreenLView -> ScreenLViewScreen call — `ScreenLView(...)` calls another View in this project that itself got generated as `ScreenLViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenLViewScreen`'s own parameters were generated).
- **[Medium]** ScreenMView -> ScreenMViewScreen call — `ScreenMView(...)` calls another View in this project that itself got generated as `ScreenMViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenMViewScreen`'s own parameters were generated).
- **[Medium]** ScreenNView -> ScreenNViewScreen call — `ScreenNView(...)` calls another View in this project that itself got generated as `ScreenNViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenNViewScreen`'s own parameters were generated).
- **[Medium]** ScreenOView -> ScreenOViewScreen call — `ScreenOView(...)` calls another View in this project that itself got generated as `ScreenOViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScreenOViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — 15 NavigationLink(destination:) use(s) inside this screen's own NavigationStack was translated structurally: the stack became a NavHost holding each destination as a route, which is the same self-contained stack the SwiftUI source declares.

## PhaseView  _(from `PhaseView.swift`)_

Generated: `PhaseViewScreen.kt`

- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.
- **[Medium]** Parser note — Conditional view (`if hasRows`) was preserved structurally — verify the condition and branches compile as translated.

## ScreenAView  _(from `ScreenAView.swift`)_

Generated: `ScreenAViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** searchable -> OutlinedTextField — Compose has no direct equivalent for SwiftUI's nav-bar-integrated search — Material3's real SearchBar composables have changed shape significantly across versions, so a simpler, stable OutlinedTextField search field was used instead, placed above the content; verify placement/styling, and wire up filtering the underlying content by the query manually (this tool doesn't infer which list to filter).

## ScreenBView  _(from `ScreenBView.swift`)_

Generated: `ScreenBViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** searchable -> OutlinedTextField — Compose has no direct equivalent for SwiftUI's nav-bar-integrated search — Material3's real SearchBar composables have changed shape significantly across versions, so a simpler, stable OutlinedTextField search field was used instead, placed above the content; verify placement/styling, and wire up filtering the underlying content by the query manually (this tool doesn't infer which list to filter).
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.

## ScreenCView  _(from `ScreenCView.swift`)_

Generated: `ScreenCViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** searchable -> OutlinedTextField — Compose has no direct equivalent for SwiftUI's nav-bar-integrated search — Material3's real SearchBar composables have changed shape significantly across versions, so a simpler, stable OutlinedTextField search field was used instead, placed above the content; verify placement/styling, and wire up filtering the underlying content by the query manually (this tool doesn't infer which list to filter).
- **[Medium]** PhaseView -> PhaseViewScreen call — `PhaseView(...)` calls another View in this project that itself got generated as `PhaseViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PhaseViewScreen`'s own parameters were generated).

## ScreenDView  _(from `ScreenDView.swift`)_

Generated: `ScreenDViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** searchable -> OutlinedTextField — Compose has no direct equivalent for SwiftUI's nav-bar-integrated search — Material3's real SearchBar composables have changed shape significantly across versions, so a simpler, stable OutlinedTextField search field was used instead, placed above the content; verify placement/styling, and wire up filtering the underlying content by the query manually (this tool doesn't infer which list to filter).
- **[Medium]** PhaseView -> PhaseViewScreen call — `PhaseView(...)` calls another View in this project that itself got generated as `PhaseViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PhaseViewScreen`'s own parameters were generated).

## ScreenEView  _(from `ScreenEView.swift`)_

Generated: `ScreenEViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** searchable -> OutlinedTextField — Compose has no direct equivalent for SwiftUI's nav-bar-integrated search — Material3's real SearchBar composables have changed shape significantly across versions, so a simpler, stable OutlinedTextField search field was used instead, placed above the content; verify placement/styling, and wire up filtering the underlying content by the query manually (this tool doesn't infer which list to filter).
- **[Medium]** padding modifier — SwiftUI's bare .padding() applies the platform's own standard padding (not zero, which Compose's own all-defaults `Modifier.padding()` would otherwise mean) — mapped to a fixed 16.dp; verify it matches the reference design.

## ScreenFView  _(from `ScreenFView.swift`)_

Generated: `ScreenFViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling below the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.

## ScreenGView  _(from `ScreenGView.swift`)_

Generated: `ScreenGViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling above the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.

## ScreenHView  _(from `ScreenHView.swift`)_

Generated: `ScreenHViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling below the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## ScreenIView  _(from `ScreenIView.swift`)_

Generated: `ScreenIViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling below the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize().wrapContentSize(Alignment.Center) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## ScreenJView  _(from `ScreenJView.swift`)_

Generated: `ScreenJViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling below the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.

## ScreenKView  _(from `ScreenKView.swift`)_

Generated: `ScreenKViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling below the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** Column composable — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.

## ScreenLView  _(from `ScreenLView.swift`)_

Generated: `ScreenLViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling below the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.

## ScreenMView  _(from `ScreenMView.swift`)_

Generated: `ScreenMViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling below the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** searchable -> OutlinedTextField — Compose has no direct equivalent for SwiftUI's nav-bar-integrated search — Material3's real SearchBar composables have changed shape significantly across versions, so a simpler, stable OutlinedTextField search field was used instead, placed above the content; verify placement/styling, and wire up filtering the underlying content by the query manually (this tool doesn't infer which list to filter).

## ScreenNView  _(from `ScreenNView.swift`)_

Generated: `ScreenNViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling below the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** PhaseView -> PhaseViewScreen call — `PhaseView(...)` calls another View in this project that itself got generated as `PhaseViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PhaseViewScreen`'s own parameters were generated).

## ScreenOView  _(from `ScreenOView.swift`)_

Generated: `ScreenOViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling below the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** PhaseView -> PhaseViewScreen call — `PhaseView(...)` calls another View in this project that itself got generated as `PhaseViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PhaseViewScreen`'s own parameters were generated).

