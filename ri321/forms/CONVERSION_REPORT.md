# OneNative Conversion Report

Target platform: **Android**
Screens converted: **87**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** Declined: Swift Charts — 1 use(s) of Swift Charts, a non-goal (docs/known-non-goals.md), were NOT translated: `Forms/Views/SalesChartView.swift:1`.
- **[Low]** Declined: drag and drop — 2 use(s) of drag and drop, a non-goal (docs/known-non-goals.md), were NOT translated: `Forms/Views/DragDropView.swift:11`, `Forms/Views/DragDropView.swift:19`.

## RootView  _(from `Forms/RootView.swift`)_

Generated: `RootViewScreen.kt`

- **[Medium]** NavigationLink -> NavHost — This screen used lone NavigationLink(destination:) calls with no NavigationStack/.navigationDestination graph of their own, so OneNative synthesized a self-contained NavHost wrapping this screen's content as the start route and each destination as its own route — this gives the screen its own private nav stack instead of participating in the app's real shared navigation graph (if it has one); verify that's acceptable or wire these routes into the real graph manually.
- **[Medium]** navigationTitle (automatic) on the stack root -> LargeTopAppBar — iOS draws the first screen of a NavigationStack with a large title unless told otherwise, so the root got a `LargeTopAppBar` that collapses as the content scrolls (pushed screens keep the plain bar). Set `.navigationBarTitleDisplayMode(.inline)` on the root to keep it compact.
- **[Medium]** navigationBarTitleDisplayMode(.large) -> LargeTopAppBar — A large navigation title became a `LargeTopAppBar` with `TopAppBarDefaults.exitUntilCollapsedScrollBehavior()` wired to the Scaffold through `Modifier.nestedScroll`, so it collapses as the content scrolls like iOS's large title. The collapse only happens when the route's content scrolls (a LazyColumn or verticalScroll).
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.rowsView) was translated to navController.navigate("rowsView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.dragDropView) was translated to navController.navigate("dragDropView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.outlineView) was translated to navController.navigate("outlineView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.peopleTableView) was translated to navController.navigate("peopleTableView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.splitView) was translated to navController.navigate("splitView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.feedView) was translated to navController.navigate("feedView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.alertView) was translated to navController.navigate("alertView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.searchView) was translated to navController.navigate("searchView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.tripsView) was translated to navController.navigate("tripsView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.openTripsView) was translated to navController.navigate("openTripsView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.savedItemsView) was translated to navController.navigate("savedItemsView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.focusFormView) was translated to navController.navigate("focusFormView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.datesView) was translated to navController.navigate("datesView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.amountView) was translated to navController.navigate("amountView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.filesView) was translated to navController.navigate("filesView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.gridView) was translated to navController.navigate("gridView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.tagsView) was translated to navController.navigate("tagsView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.measuredView) was translated to navController.navigate("measuredView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.inspectorView) was translated to navController.navigate("inspectorView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.salesChartView) was translated to navController.navigate("salesChartView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.waveView) was translated to navController.navigate("waveView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.ringView) was translated to navController.navigate("ringView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.cardView) was translated to navController.navigate("cardView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.zoomView) was translated to navController.navigate("zoomView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.bellView) was translated to navController.navigate("bellView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.effectsView) was translated to navController.navigate("effectsView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.scrollPositionView) was translated to navController.navigate("scrollPositionView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.pinchView) was translated to navController.navigate("pinchView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.pictureView) was translated to navController.navigate("pictureView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.webPageView) was translated to navController.navigate("webPageView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.browserView) was translated to navController.navigate("browserView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.redView) was translated to navController.navigate("redView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** RowsView -> RowsViewScreen call — `RowsView(...)` calls another View in this project that itself got generated as `RowsViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `RowsViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** DragDropView -> DragDropViewScreen call — `DragDropView(...)` calls another View in this project that itself got generated as `DragDropViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DragDropViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** OutlineView -> OutlineViewScreen call — `OutlineView(...)` calls another View in this project that itself got generated as `OutlineViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `OutlineViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** PeopleTableView -> PeopleTableViewScreen call — `PeopleTableView(...)` calls another View in this project that itself got generated as `PeopleTableViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PeopleTableViewScreen`'s own parameters were generated).
- **[Medium]** SplitView -> SplitViewScreen call — `SplitView(...)` calls another View in this project that itself got generated as `SplitViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `SplitViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** FeedView -> FeedViewScreen call — `FeedView(...)` calls another View in this project that itself got generated as `FeedViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FeedViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** AlertView -> AlertViewScreen call — `AlertView(...)` calls another View in this project that itself got generated as `AlertViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `AlertViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** SearchView -> SearchViewScreen call — `SearchView(...)` calls another View in this project that itself got generated as `SearchViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `SearchViewScreen`'s own parameters were generated).
- **[Medium]** TripsView -> TripsViewScreen call — `TripsView(...)` calls another View in this project that itself got generated as `TripsViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `TripsViewScreen`'s own parameters were generated).
- **[Medium]** OpenTripsView -> OpenTripsViewScreen call — `OpenTripsView(...)` calls another View in this project that itself got generated as `OpenTripsViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `OpenTripsViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** SavedItemsView -> SavedItemsViewScreen call — `SavedItemsView(...)` calls another View in this project that itself got generated as `SavedItemsViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `SavedItemsViewScreen`'s own parameters were generated).
- **[Medium]** FocusFormView -> FocusFormViewScreen call — `FocusFormView(...)` calls another View in this project that itself got generated as `FocusFormViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FocusFormViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** DatesView -> DatesViewScreen call — `DatesView(...)` calls another View in this project that itself got generated as `DatesViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DatesViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** AmountView -> AmountViewScreen call — `AmountView(...)` calls another View in this project that itself got generated as `AmountViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `AmountViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** FilesView -> FilesViewScreen call — `FilesView(...)` calls another View in this project that itself got generated as `FilesViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FilesViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** GridView -> GridViewScreen call — `GridView(...)` calls another View in this project that itself got generated as `GridViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `GridViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** TagsView -> TagsViewScreen call — `TagsView(...)` calls another View in this project that itself got generated as `TagsViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `TagsViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** MeasuredView -> MeasuredViewScreen call — `MeasuredView(...)` calls another View in this project that itself got generated as `MeasuredViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `MeasuredViewScreen`'s own parameters were generated).
- **[Medium]** InspectorView -> InspectorViewScreen call — `InspectorView(...)` calls another View in this project that itself got generated as `InspectorViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `InspectorViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** SalesChartView -> SalesChartViewScreen call — `SalesChartView(...)` calls another View in this project that itself got generated as `SalesChartViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `SalesChartViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** WaveView -> WaveViewScreen call — `WaveView(...)` calls another View in this project that itself got generated as `WaveViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `WaveViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** RingView -> RingViewScreen call — `RingView(...)` calls another View in this project that itself got generated as `RingViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `RingViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** CardView -> CardViewScreen call — `CardView(...)` calls another View in this project that itself got generated as `CardViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `CardViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** ZoomView -> ZoomViewScreen call — `ZoomView(...)` calls another View in this project that itself got generated as `ZoomViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ZoomViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** BellView -> BellViewScreen call — `BellView(...)` calls another View in this project that itself got generated as `BellViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `BellViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** EffectsView -> EffectsViewScreen call — `EffectsView(...)` calls another View in this project that itself got generated as `EffectsViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `EffectsViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** ScrollPositionView -> ScrollPositionViewScreen call — `ScrollPositionView(...)` calls another View in this project that itself got generated as `ScrollPositionViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ScrollPositionViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** PinchView -> PinchViewScreen call — `PinchView(...)` calls another View in this project that itself got generated as `PinchViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PinchViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** PictureView -> PictureViewScreen call — `PictureView(...)` calls another View in this project that itself got generated as `PictureViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PictureViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** WebPageView -> WebPageViewScreen call — `WebPageView(...)` calls another View in this project that itself got generated as `WebPageViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `WebPageViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** BrowserView -> BrowserViewScreen call — `BrowserView(...)` calls another View in this project that itself got generated as `BrowserViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `BrowserViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** RedView -> RedViewScreen call — `RedView(...)` calls another View in this project that itself got generated as `RedViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `RedViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — 32 NavigationLink(destination:) use(s) inside this screen's own NavigationStack was translated structurally: the stack became a NavHost holding each destination as a route, which is the same self-contained stack the SwiftUI source declares.

## AlertView  _(from `Forms/Views/AlertView.swift`)_

Generated: `AlertViewScreen.kt`

- **[Medium]** vm: AlertModel ViewModel bridging — `@StateObject var vm` was translated structurally: `AlertModel`'s `@Published` properties became a generated ViewModel class exposing StateFlow, hoisted here via collectAsState(). Its methods, computed properties and other stored properties were translated into the ViewModel (published state read and written through the StateFlow); any that couldn't be are TODO(...) bodies, listed in their own note. Code outside the class that assigns a published property goes through its generated setter (`vm.tab = x` → `vm.setTab(x)`); in-place mutation from outside (`vm.items.append(x)`) isn't rewritten.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** alert -> AlertDialog — SwiftUI's .alert(_:isPresented:) was rewritten to a conditionally-shown Compose AlertDialog — verify each button's action/label and that the dismiss button (if two buttons were present) is the one actually intended as the cancel action (OneNative assumes source order: first = dismiss, last = confirm).
- **[Medium]** Parser note — `@StateObject private var vm = AlertModel()` was translated structurally: `AlertModel` became a generated ViewModel — its `@Published` properties exposed as StateFlow (hoisted here via collectAsState()), its methods and other members translated into the class, with any that couldn't be translated left as TODO(...) bodies.

## AmountView  _(from `Forms/Views/AmountView.swift`)_

Generated: `AmountViewScreen.kt`

- **[Medium]** TextField -> OutlinedTextField — SwiftUI's TextField(_:text:) binds via $var; translated to OutlinedTextField's value/onValueChange pair plus a label composable — verify the binding writes back correctly and the label placement matches.
- **[Low]** Text(date, style:) — `Text(date, style: .relative)` is a live-updating label in SwiftUI; it was formatted once with DateUtils.getRelativeTimeSpanString and does not tick.

## BellView  _(from `Forms/Views/BellView.swift`)_

Generated: `BellViewScreen.kt`

- **[Medium]** phaseAnimator modifier — SwiftUI's `.phaseAnimator`: the view goes through the phases, and each of its values is animated to that of the phase.
- **[Medium]** scaleEffect + animation -> animateFloatAsState — SwiftUI animates `.scaleEffect` with the view's `.animation(…)`; the Compose value is an `animateFloatAsState` with the same curve or spring, which runs on every change of the value (a `value:` argument is not read).
- **[Medium]** symbolEffect modifier — Compose has no built-in SF-Symbol-style animation modifier at all, and each SwiftUI symbol effect (.bounce/.pulse/.wiggle/.rotate/.scale/.appear/.disappear/.replace/...) needs a DIFFERENT real Compose animation shape (animateFloatAsState + graphicsLayer/scale/rotation, wired up differently per effect) — dropped rather than guessed at for any one effect kind; wire the specific animation up manually.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.

## BrowserView  _(from `Forms/Views/BrowserView.swift`)_

Generated: `BrowserViewScreen.kt`

- **[Medium]** Text argument — Kotlin has no ternary operator — rewrote Swift's `cond ? a : b` to `if (cond) a else b`; verify both branches still read correctly.
- **[Medium]** weight modifier
- **[Medium]** Browser -> BrowserScreen call — `Browser(...)` calls another View in this project that itself got generated as `BrowserScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `BrowserScreen`'s own parameters were generated).
- **[Medium]** weight modifier
- **[Medium]** Page -> PageScreen call — `Page(...)` calls another View in this project that itself got generated as `PageScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PageScreen`'s own parameters were generated).
- **[Low]** print composable — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.

## CardView  _(from `Forms/Views/CardView.swift`)_

Generated: `CardViewScreen.kt`

- **[Medium]** Card modifier -> wrapper — `.modifier(Card(...))` applies a ViewModifier of this project; it was generated as the composable `Card(...) { content }`, which wraps this view (its state and effects are the composable's). The modifiers written before it apply to the view, the ones after it to the wrapper.
- **[Medium]** custom ButtonStyle — A project `ButtonStyle` struct was applied by wrapping the button's label in its `makeBody` modifier chain (`configuration.isPressed` is whether the Compose button is pressed); verify the pressed look.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** padding modifier — SwiftUI's bare .padding() applies the platform's own standard padding (not zero, which Compose's own all-defaults `Modifier.padding()` would otherwise mean) — mapped to a fixed 16.dp; verify it matches the reference design.
- **[Low]** Not in the output: `PillStyle` (Forms/Views/CardView.swift:14) — `PillStyle` (a `ButtonStyle`) has no Kotlin type of its own; check that the screens that use it have what it does

## DatesView  _(from `Forms/Views/DatesView.swift`)_

Generated: `DatesViewScreen.kt`

- **[Medium]** dates initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Medium]** MultiDatePicker -> OneNativeMultiDatePicker — Material 3's date pickers choose one day or a range; the generated `OneNativeMultiDatePicker.kt` is a month in which each day is chosen by itself.

## DragDropView  _(from `Forms/Views/DragDropView.swift`)_

Generated: `DragDropViewScreen.kt`

- **[Medium]** items initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Medium]** dropped initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Medium]** draggable modifier — Compose's drag-and-drop mechanism (Modifier.dragAndDropSource/dragAndDropTarget, exchanging a DragAndDropTransferData) is a structurally different, more verbose API from SwiftUI's NSItemProvider-based (.onDrag/.onDrop) or Transferable-based (.draggable/.dropDestination) mechanisms — neither the data-transfer model nor the callback shape carries over directly, and the closure body itself typically references an iOS-only type (NSItemProvider) with no Android equivalent to translate to — dropped rather than guessed at; wire the drag-and-drop callback up manually.
- **[Medium]** dropDestination modifier — Compose's drag-and-drop mechanism (Modifier.dragAndDropSource/dragAndDropTarget, exchanging a DragAndDropTransferData) is a structurally different, more verbose API from SwiftUI's NSItemProvider-based (.onDrag/.onDrop) or Transferable-based (.draggable/.dropDestination) mechanisms — neither the data-transfer model nor the callback shape carries over directly, and the closure body itself typically references an iOS-only type (NSItemProvider) with no Android equivalent to translate to — dropped rather than guessed at; wire the drag-and-drop callback up manually.
- **[Medium]** Parser note — `ForEach(items, ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — `ForEach(dropped, ...)` was preserved structurally — verify Compose iteration semantics.

## EffectsView  _(from `Forms/Views/EffectsView.swift`)_

Generated: `EffectsViewScreen.kt`

- **[Medium]** Column composable — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** scrollTransition modifier — SwiftUI's `.scrollTransition`: the view is out of its place while less than half of it is seen in the scroll view, and comes in with an animation (SwiftUI also follows the finger).
- **[Medium]** visualEffect modifier — SwiftUI's `.visualEffect`: the view reads its own size and place, which are measured when it is placed.
- **[Medium]** sensoryFeedback modifier — SwiftUI's `.sensoryFeedback`: the phone gives the feedback each time the trigger changes.
- **[Medium]** contentTransition modifier — SwiftUI's `.contentTransition`: the new text comes in as the old one goes out, at each change (SwiftUI does so for a change in `withAnimation`).
- **[Medium]** opacity + animation -> animateFloatAsState — SwiftUI animates `.opacity` with the view's `.animation(…)`; the Compose value is an `animateFloatAsState` with the same curve or spring, which runs on every change of the value (a `value:` argument is not read).
- **[Medium]** offset -> Modifier.offset — SwiftUI's .offset(x:y:) was translated to Modifier.offset(x = ....dp, y = ....dp) with dp units appended automatically — verify the resulting position matches.
- **[Medium]** containerRelativeFrame modifier — SwiftUI's `.containerRelativeFrame`: the container is taken to be the window: a scroll view on a phone is as wide. In a narrower one, set the width by hand.
- **[Low]** animation of .offset — SwiftUI's `.animation(…)` also animates .offset on this view when the value changes; here the change is immediate.
- **[Medium]** privacySensitive modifier — Compose has no per-view privacy-obscuring modifier — the closest Android analog (WindowManager.LayoutParams.FLAG_SECURE, blocking screenshots/screen-recording for the ENTIRE window) is a window-level flag, not a per-view modifier, and isn't set the same way — dropped rather than guessed at; set FLAG_SECURE on the Activity's window manually if you need this.
- **[Medium]** hoverEffect modifier — SwiftUI's `.hoverEffect`: it is for a keyboard or a pointer and means nothing on a phone, so it was left off.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** TextButton action — SwiftUI's `.toggle()` has no Kotlin equivalent — rewrote it to `= !x`; verify the surrounding logic still reads correctly.
- **[Medium]** keyboardShortcut modifier — SwiftUI's `.keyboardShortcut`: it is for a keyboard or a pointer and means nothing on a phone, so it was left off.

## FeedView  _(from `Forms/Views/FeedView.swift`)_

Generated: `FeedViewScreen.kt`

- **[Medium]** FeedViewToken: struct → data class — `FeedViewToken` (from FeedView.swift) was declared in Kotlin with its stored properties.
- **[Medium]** viewModel: FeedModel ViewModel bridging — `@StateObject var viewModel` was translated structurally: `FeedModel`'s `@Published` properties became a generated ViewModel class exposing StateFlow, hoisted here via collectAsState(). Its methods, computed properties and other stored properties were translated into the ViewModel (published state read and written through the StateFlow); any that couldn't be are TODO(...) bodies, listed in their own note. Code outside the class that assigns a published property goes through its generated setter (`vm.tab = x` → `vm.setTab(x)`); in-place mutation from outside (`vm.items.append(x)`) isn't rewritten.
- **[Medium]** refreshable -> PullToRefreshBox — SwiftUI's .refreshable was rewritten to Compose's Material3 PullToRefreshBox — verify the refresh body's suspend/coroutine behavior (only `await` was stripped; the call itself wasn't re-verified as a real Kotlin suspend function). PullToRefreshBox is experimental in Material3, so the screen function was annotated @OptIn(ExperimentalMaterial3Api::class).
- **[Medium]** searchable -> OutlinedTextField — Compose has no direct equivalent for SwiftUI's nav-bar-integrated search — Material3's real SearchBar composables have changed shape significantly across versions, so a simpler, stable OutlinedTextField search field was used instead, placed above the content; verify placement/styling, and wire up filtering the underlying content by the query manually (this tool doesn't infer which list to filter).
- **[Low]** searchable tokens not translated — SwiftUI draws the `tokens:` of `.searchable` inside the search field and takes one away with the backspace key. The Compose field has the text alone: the tokens stay in their state and are not shown.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** LazyColumn -> items(data) — SwiftUI's List(data, id:) { item in ... } was translated to Compose's real items(data) { item -> ... } LazyListScope function — verify each element's identity/diffing (the id: key path itself wasn't translated into a Compose key = { } argument).
- **[Medium]** task -> LaunchedEffect — SwiftUI's .task was rewritten to Compose's LaunchedEffect(query) { ... } — verify this runs/restarts at the intended time (LaunchedEffect restarts whenever its key changes, matching .task(id:)'s restart-on-id-change semantics; a plain .task with no id runs once per composition entry like .onAppear, and is auto-cancelled the same way SwiftUI cancels the underlying Task on disappearance).
- **[Medium]** alert -> AlertDialog — SwiftUI's .alert(_:isPresented:) was rewritten to a conditionally-shown Compose AlertDialog — verify each button's action/label and that the dismiss button (if two buttons were present) is the one actually intended as the cancel action (OneNative assumes source order: first = dismiss, last = confirm).
- **[Medium]** Parser note — `@StateObject private var viewModel = FeedModel()` was translated structurally: `FeedModel` became a generated ViewModel — its `@Published` properties exposed as StateFlow (hoisted here via collectAsState()), its methods and other members translated into the class, with any that couldn't be translated left as TODO(...) bodies.

## FilesView  _(from `Forms/Views/FilesView.swift`)_

Generated: `FilesViewScreen.kt`

- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** fileExporter -> exportDocument — When the bound flag turns true, `exportDocument` (OneNativeFileDocument.kt) opens the system's save-as picker (`ACTION_CREATE_DOCUMENT`) and writes the document to the place the user picks; then the flag is reset. A cancelled picker only resets the flag, as on iOS. Android adds the extension of the file type to a name that has none.
- **[Medium]** fileImporter -> DocumentPicker.open — SwiftUI's `.fileImporter` was rewritten to a `LaunchedEffect` that calls `DocumentPicker.open(mimeTypes)` (the Storage Access Framework, DocumentPicker.kt) when the bound flag turns true, sets the variable to the chosen file's name and then resets the flag; a cancelled picker only resets the flag. Multiple selection and other uses of the picked URL are not translated.

## FocusFormView  _(from `Forms/Views/FocusFormView.swift`)_

Generated: `FocusFormViewScreen.kt`

- **[Medium]** FocusFormViewField: enum → enum class — `FocusFormViewField` (from FocusFormView.swift) was declared in Kotlin with its stored properties.
- **[Medium]** ToolbarItemGroup(placement: .keyboard) -> row above the IME — `.keyboard` items became a row at the bottom of the screen, shown while the software keyboard is visible (`WindowInsets.ime`) and lifted above it with `Modifier.imePadding()`. It shows for any focused field, as on iOS; a hardware keyboard shows no accessory bar on either platform. Make sure the activity uses `android:windowSoftInputMode="adjustResize"` with edge-to-edge insets.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.
- **[Medium]** TextField -> OutlinedTextField — SwiftUI's TextField(_:text:) binds via $var; translated to OutlinedTextField's value/onValueChange pair plus a label composable — verify the binding writes back correctly and the label placement matches.
- **[Medium]** submitLabel modifier — SwiftUI's .submitLabel(.next) was translated to KeyboardOptions(imeAction = ImeAction.Next) — verify the mapped ime action matches.
- **[Medium]** onSubmit -> KeyboardActions — SwiftUI's .onSubmit was translated to KeyboardActions(onNext = { ... }) — the slot matching whichever ImeAction .submitLabel resolved (Done when no .submitLabel was present) — verify this fires at the intended time.
- **[Low]** focused modifier — SwiftUI's .focused($field, equals: .someCase) (an enum-cased @FocusState, comparing against one named case) has no Compose equivalent — Compose's focus system has no single value representing "which of several fields is focused"; only the plain single-Boolean .focused($isFocused) form is translated. Wire this field's focus manually with its own FocusRequester.
- **[Medium]** SecureField -> OutlinedTextField — SwiftUI's SecureField(_:text:) binds via $var; translated to OutlinedTextField's value/onValueChange pair plus visualTransformation = PasswordVisualTransformation() plus a label composable — verify the binding writes back correctly and the label placement matches.
- **[Low]** focused modifier — SwiftUI's .focused($field, equals: .someCase) (an enum-cased @FocusState, comparing against one named case) has no Compose equivalent — Compose's focus system has no single value representing "which of several fields is focused"; only the plain single-Boolean .focused($isFocused) form is translated. Wire this field's focus manually with its own FocusRequester.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Low]** Parser note — `@FocusState private var focus: FocusFormViewField?` was not translated — @FocusState has no direct Compose equivalent: Compose's focus system (FocusRequester / Modifier.focusRequester / onFocusChanged) is a structurally different mechanism — wire focus manually.

## GridView  _(from `Forms/Views/GridView.swift`)_

Generated: `GridViewScreen.kt`

- **[Medium]** Grid with gridCellColumns -> OneNativeGrid — Compose has no grid whose columns are as wide as their widest cell; the generated `OneNativeGrid.kt` lays the cells out so, and a cell may take several columns.

## InspectorView  _(from `Forms/Views/InspectorView.swift`)_

Generated: `InspectorViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** TextButton action — SwiftUI's `.toggle()` has no Kotlin equivalent — rewrote it to `= !x`; verify the surrounding logic still reads correctly.
- **[Medium]** inspector modifier — SwiftUI's `.inspector`: swiftUI shows an inspector as a sheet on an iPhone, which is what it became.
- **[Medium]** sheet -> ModalBottomSheet — SwiftUI's .sheet(isPresented:) was rewritten to a conditionally-shown Compose ModalBottomSheet — verify the presented content and that dismissal (swipe-down, tap-outside, back button) also resets the binding.

## MeasuredView  _(from `Forms/Views/MeasuredView.swift`)_

Generated: `MeasuredViewScreen.kt`

- **[Medium]** onPreferenceChange -> Modifier.onPreferenceChange — What the views inside hand up under `HeightKey`, joined by its `reduce`; the closure runs after the layout that changed it.
- **[Medium]** GeometryReader -> BoxWithConstraints — SwiftUI's GeometryReader was rewritten to Compose's BoxWithConstraints — its proxy's geo.size.width/geo.size.height were rewritten to BoxWithConstraints' own maxWidth/maxHeight scope properties (the only proxy members this closure referenced); verify the layout-pass cost is acceptable on a hot path.
- **[Medium]** Color -> filled Box — SwiftUI's Color conforms to View directly (used as one, it fills all available space) — rewritten to a Box filling max size with that color as its background; verify sizing matches — a Color used inside an already-constrained parent (e.g. as an .overlay/.background's content) may not need the fillMaxSize() this adds by default.
- **[Medium]** preference -> Modifier.preference — The value is handed up under `HeightKey`.

## OpenTripsView  _(from `Forms/Views/OpenTripsView.swift`)_

Generated: `OpenTripsViewScreen.kt`

- **[Medium]** local functions of OpenTripsView: globals → top-level declarations — The top-level declarations of OpenTripsView.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.
- **[Medium]** swipeActions -> OneNativeSwipeRow — SwiftUI's swipe actions became an `OneNativeSwipeRow` around the row: a swipe shows every action as a button, a long swipe runs the first one, and a screen reader lists them as actions of the row — verify the colours.
- **[Medium]** Parser note — `ForEach(trips, ...)` was preserved structurally — verify Compose iteration semantics.

## OutlineView  _(from `Forms/Views/OutlineView.swift`)_

Generated: `OutlineViewScreen.kt`

- **[Medium]** OutlineViewNode: struct → data class — `OutlineViewNode` (from OutlineView.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** nodes initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.
- **[Medium]** OutlineGroup -> recursive helper composable — Compose has no built-in recursive disclosure-list composable — SwiftUI's OutlineGroup was rewritten to a loop calling a shared generic `OneNativeOutlineNode` helper (added once per file) that recurses over the `children:` key path, showing an expand/collapse chevron only on a node that actually has children; verify the row's indentation/styling matches what you want.

## PeopleTableView  _(from `Forms/Views/PeopleTableView.swift`)_

Generated: `PeopleTableViewScreen.kt`

- **[Medium]** PeopleTableViewPerson: struct → data class — `PeopleTableViewPerson` (from PeopleTableView.swift) was declared in Kotlin with its stored properties.
- **[Medium]** people initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Medium]** order initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Medium]** Table -> LazyColumn of Rows — Compose has no built-in multi-column Table composable — SwiftUI's Table was rewritten to a LazyColumn with a header Row (each TableColumn's title, bold) plus one Row per data item (each column's cell content, evenly weighted) — verify column sizing/alignment; this loses Table's real sortable-header/selection behavior entirely.

## PictureView  _(from `Forms/Views/PictureView.swift`)_

Generated: `PictureViewScreen.kt`

- **[Medium]** ShareLink -> Intent.ACTION_SEND — Compose has no built-in share composable — SwiftUI's ShareLink was rewritten to a Button firing an Android share Intent (ACTION_SEND) via the current Context; verify the shared item's text representation (toString() was assumed) and that a custom label (if the source used one) isn't lost.

## PinchView  _(from `Forms/Views/PinchView.swift`)_

Generated: `PinchViewScreen.kt`

- **[Medium]** gesture -> Modifier.gesture — SwiftUI's gesture is recognised by the generated OneNativeGestures.kt with SwiftUI's distances and durations; try it next to a scrolling list, where Android decides which of the two takes a drag.
- **[Medium]** gesture -> Modifier.gesture — SwiftUI's gesture is recognised by the generated OneNativeGestures.kt with SwiftUI's distances and durations; try it next to a scrolling list, where Android decides which of the two takes a drag.
- **[Medium]** Parser note — `photo` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.

## RedView  _(from `Forms/Views/RedView.swift`)_

Generated: `RedViewScreen.kt`

- **[Medium]** RedController -> RedControllerScreen call — `RedController(...)` calls another View in this project that itself got generated as `RedControllerScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `RedControllerScreen`'s own parameters were generated).

## RingView  _(from `Forms/Views/RingView.swift`)_

Generated: `RingViewScreen.kt`

- **[Medium]** layoutValue -> Modifier.layoutValue — The layout around the view reads the value by `Weight`.
- **[Medium]** custom ButtonStyle — A project `ButtonStyle` struct was applied by wrapping the button's label in its `makeBody` modifier chain (`configuration.isPressed` is whether the Compose button is pressed); verify the pressed look.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** brightness -> Modifier.brightness — `Modifier.brightness` (OneNativeBrightness.kt) adds the amount to the red, green and blue of what the view draws, as SwiftUI does.
- **[Medium]** font modifier — SwiftUI's .font(.system(size: 20, weight: .bold)) became a literal TextStyle (androidx.compose.ui.text.TextStyle(fontSize = 20.sp, fontWeight = FontWeight.Bold)) — size in sp (points and sp are not identical), `.rounded` has no Compose family and uses the default sans-serif; verify the look.
- **[Medium]** font modifier — SwiftUI's .font(.system(size: 16, weight: .regular)) became a literal TextStyle (androidx.compose.ui.text.TextStyle(fontSize = 16.sp, fontWeight = FontWeight.Normal)) — size in sp (points and sp are not identical), `.rounded` has no Compose family and uses the default sans-serif; verify the look.
- **[Medium]** clipShape(own shape) -> clip — `TopCorners(radius: 12)` is a shape of the app, which clips the view as it does on iOS.
- **[Medium]** padding modifier — SwiftUI's bare .padding() applies the platform's own standard padding (not zero, which Compose's own all-defaults `Modifier.padding()` would otherwise mean) — mapped to a fixed 16.dp; verify it matches the reference design.
- **[Medium]** Parser note — `ForEach(0..<6, ...)` was preserved structurally — verify Compose iteration semantics.
- **[Low]** Not in the output: `GlowStyle` (Forms/Views/RingView.swift:60) — `GlowStyle` (a `ButtonStyle`) has no Kotlin type of its own; check that the screens that use it have what it does

## RowsView  _(from `Forms/Views/RowsView.swift`)_

Generated: `RowsViewScreen.kt`

- **[Medium]** items initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Medium]** VStack spacing — This `VStack` has no `spacing:`, and SwiftUI puts a different space between some of its views, which also change (`if`, `ForEach`). A Compose arrangement has one space for all: it became 8.dp, right for most of them; verify the look.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** weight modifier
- **[Medium]** LazyColumn -> items(data) — SwiftUI's List(data, id:) { item in ... } was translated to Compose's real items(data) { item -> ... } LazyListScope function — verify each element's identity/diffing (the id: key path itself wasn't translated into a Compose key = { } argument).
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** weight modifier
- **[Medium]** LazyColumn -> items(data) — SwiftUI's List(data, id:) { item in ... } was translated to Compose's real items(data) { item -> ... } LazyListScope function — verify each element's identity/diffing (the id: key path itself wasn't translated into a Compose key = { } argument).
- **[Medium]** Parser note — `ForEach(items, ...)` was preserved structurally — verify Compose iteration semantics.

## SalesChartView  _(from `Forms/Views/SalesChartView.swift`)_

Generated: `SalesChartViewScreen.kt`

- **[Medium]** sales initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Medium]** Chart view — Not converted: `Chart` has no entry in OneNative's component catalog, so it was replaced by `Box { }` (its arguments and content are not carried over) instead of being written in the source spelling, which does not compile. Rebuild this part by hand.
- **[Medium]** Parser note — `ForEach(sales.indices, ...)` was preserved structurally — verify Compose iteration semantics.

## SavedItemsView  _(from `Forms/Views/SavedItemsView.swift`)_

Generated: `SavedItemsViewScreen.kt`

- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** LazyColumn -> items(data) — SwiftUI's List(data, id:) { item in ... } was translated to Compose's real items(data) { item -> ... } LazyListScope function — verify each element's identity/diffing (the id: key path itself wasn't translated into a Compose key = { } argument).

## ScrollPositionView  _(from `Forms/Views/ScrollPositionView.swift`)_

Generated: `ScrollPositionViewScreen.kt`

- **[Medium]** scrollPosition modifier — SwiftUI's `.scrollPosition`: a new value scrolls to the row with that id, and a scroll by hand sets it to the first row that is seen. The stack became the scrolling list itself.
- **[Medium]** overlay -> Box — Compose has no direct Modifier equivalent for SwiftUI's view-content .overlay — rewritten to a Box with the overlay content in a layer sized to the base view (matchParentSize), aligned via contentAlignment = Alignment.BottomCenter — verify sizing/z-order match.
- **[Medium]** LazyColumn composable — SwiftUI's LazyVStack scrolls only inside a ScrollView; Compose's LazyColumn scrolls by itself, so the two are written as one LazyColumn and must not be put inside another scroll of the same direction (Compose throws when it is shown). Verify the scroll position and the padding.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** Parser note — `ForEach(0..<50, ...)` was preserved structurally — verify Compose iteration semantics.

## SearchView  _(from `Forms/Views/SearchView.swift`)_

Generated: `SearchViewScreen.kt`

- **[Medium]** vm: SearchModel ViewModel bridging — `@StateObject var vm` was translated structurally: `SearchModel`'s `@Published` properties became a generated ViewModel class exposing StateFlow, hoisted here via collectAsState(). Its methods, computed properties and other stored properties were translated into the ViewModel (published state read and written through the StateFlow); any that couldn't be are TODO(...) bodies, listed in their own note. Code outside the class that assigns a published property goes through its generated setter (`vm.tab = x` → `vm.setTab(x)`); in-place mutation from outside (`vm.items.append(x)`) isn't rewritten.
- **[Medium]** searchable -> OutlinedTextField — Compose has no direct equivalent for SwiftUI's nav-bar-integrated search — Material3's real SearchBar composables have changed shape significantly across versions, so a simpler, stable OutlinedTextField search field was used instead, placed above the content; verify placement/styling, and wire up filtering the underlying content by the query manually (this tool doesn't infer which list to filter).
- **[Medium]** searchable suggestions -> Column — The suggestions of the search field are listed under it while it has the focus; a tap on one with `.searchCompletion` puts its text in the field and takes the focus away — verify a long list, which does not scroll by itself.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** padding modifier — SwiftUI's bare .padding() applies the platform's own standard padding (not zero, which Compose's own all-defaults `Modifier.padding()` would otherwise mean) — mapped to a fixed 16.dp; verify it matches the reference design.
- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** Parser note — `@StateObject private var vm = SearchModel()` was translated structurally: `SearchModel` became a generated ViewModel — its `@Published` properties exposed as StateFlow (hoisted here via collectAsState()), its methods and other members translated into the class, with any that couldn't be translated left as TODO(...) bodies.

## SplitView  _(from `Forms/Views/SplitView.swift`)_

Generated: `SplitViewScreen.kt`

- **[Low]** NavigationSplitView kept as a fixed Row — Not translated to the adaptive ListDetailPaneScaffold: can't tell what a row tap selects (`selection: String?` isn't the rows' id type and rows have no `.tag`). Without that, a phone-width layout can't open the detail, so the fixed Row was kept — and the Row doesn't wire row taps to the selection either, so selecting in the sidebar won't update the detail. Wire the tap manually, or give the sidebar a List(selection:) whose rows are identifiable (a .tag, a NavigationLink(value:), or Identifiable rows with an Element.ID selection) and re-convert.
- **[Medium]** NavigationSplitView -> Row of panes — Compose has no built-in multi-pane split-view composable — SwiftUI's NavigationSplitView was rewritten to a plain Row of evenly-weighted panes (sidebar, optional content, detail) — this is a FIXED side-by-side layout, not SwiftUI's real adaptive behavior (collapsing to a single pane with push-navigation on a narrow/phone-width screen, the actual common case on Android); verify pane sizing and consider a real adaptive layout for phone-width screens.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** LazyColumn -> items(data) — SwiftUI's List(data, id:) { item in ... } was translated to Compose's real items(data) { item -> ... } LazyListScope function — verify each element's identity/diffing (the id: key path itself wasn't translated into a Compose key = { } argument).

## TagsView  _(from `Forms/Views/TagsView.swift`)_

Generated: `TagsViewScreen.kt`

- **[Medium]** Parser note — `ForEach(0..<9, ...)` was preserved structurally — verify Compose iteration semantics.

## TripsView  _(from `Forms/Views/TripsView.swift`)_

Generated: `TripsViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.
- **[Medium]** swipeActions -> OneNativeSwipeRow — SwiftUI's swipe actions became an `OneNativeSwipeRow` around the row: a swipe shows every action as a button, a long swipe runs the first one, and a screen reader lists them as actions of the row — verify the colours.
- **[Medium]** Parser note — `ForEach(trips, ...)` was preserved structurally — verify Compose iteration semantics.

## WaveView  _(from `Forms/Views/WaveView.swift`)_

Generated: `WaveViewScreen.kt`

- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((40).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((20).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.

## WebPageView  _(from `Forms/Views/WebPageView.swift`)_

Generated: `WebPageViewScreen.kt`

- **[Medium]** WebPage -> WebPageScreen call — `WebPage(...)` calls another View in this project that itself got generated as `WebPageScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `WebPageScreen`'s own parameters were generated).

## ZoomView  _(from `Forms/Views/ZoomView.swift`)_

Generated: `ZoomViewScreen.kt`

- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** if/else + matchedGeometryEffect -> SharedTransitionLayout + AnimatedContent — SwiftUI's if/else pair, each branch tagged with the same .matchedGeometryEffect(id:, in:), was translated to Compose's real local shared-element idiom: SharedTransitionLayout wrapping an AnimatedContent(targetState:), with each branch's tagged view carrying Modifier.sharedElement(rememberSharedContentState(key:), animatedVisibilityScope = this@AnimatedContent) — verify the resulting bounds-morph animation looks right (Compose's default boundsTransform wasn't customized to match anything SwiftUI-specific, since matchedGeometryEffect carries no equivalent timing-curve argument to translate FROM). Note this screen's `@Namespace` property declaration itself is still reported separately as "not translated" below (it needs no Kotlin equivalent at all here — Compose's shared-element scope is implicit, not a named value — that separate note is safe to ignore for this specific pair).
- **[Medium]** RoundedRectangle -> shape Box — SwiftUI's bare RoundedRectangle() (no .fill/.stroke) uses the current foreground style to fill itself, approximated here with a plain black background — verify the actual intended color.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (200).dp, height = (200).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** RoundedRectangle -> shape Box — SwiftUI's bare RoundedRectangle() (no .fill/.stroke) uses the current foreground style to fill itself, approximated here with a plain black background — verify the actual intended color.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (50).dp, height = (50).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Low]** Parser note — `@Namespace private var namespace` was not translated — @Namespace has no direct Compose equivalent: Compose's shared-element-transition APIs (SharedTransitionLayout) are a structurally different mechanism — rewire the transition manually.
- **[Medium]** Parser note — Conditional view (`if big`) was preserved structurally — verify the condition and branches compile as translated.

## Weight  _(from `Forms/Views/RingView.swift`)_

Generated: `Weight.kt`

- **[Medium]** Weight -> an object with its default — A view's `layoutValue(key: Weight.self, value:)` is what a layout of the app reads by `Weight`.

## FlowLayout  _(from `Forms/Views/FlowLayout.swift`)_

Generated: `FlowLayout.kt`

- **[Medium]** FlowLayout -> a Compose Layout — `FlowLayout`'s `sizeThatFits` and `placeSubviews` are the same arithmetic in dp. Compose measures a view once: a layout that measures one view for several limited sizes gets the size of its content for the later ones.

## HeightKey  _(from `Forms/Views/MeasuredView.swift`)_

Generated: `HeightKey.kt`

- **[Medium]** HeightKey -> an object with its reduce — `HeightKey`'s value goes from `Modifier.preference` to every `Modifier.onPreferenceChange` around it, after the layout that changed it (OneNativePreferences.kt).

## Ring  _(from `Forms/Views/RingView.swift`)_

Generated: `Ring.kt`

- **[Medium]** Ring -> a Compose Layout — `Ring`'s `sizeThatFits` and `placeSubviews` are the same arithmetic in dp. Compose measures a view once: a layout that measures one view for several limited sizes gets the size of its content for the later ones.

## TopCorners  _(from `Forms/Views/RingView.swift`)_

Generated: `TopCorners.kt`

- **[Medium]** TopCorners -> a Compose Shape — `TopCorners`'s `path(in:)` is the same path in dp (OneNativeShapePath.kt); `fill`, `stroke`, `trim`, `clipShape` and `background(_:in:)` draw it.

## WeightedRow  _(from `Forms/Views/RingView.swift`)_

Generated: `WeightedRow.kt`

- **[Medium]** WeightedRow -> a Compose Layout — `WeightedRow`'s `sizeThatFits` and `placeSubviews` are the same arithmetic in dp. Compose measures a view once: a layout that measures one view for several limited sizes gets the size of its content for the later ones. The `spacing` of a view is 8 dp to every other: SwiftUI's differs with the views and is not published. Its cache is made anew by `makeCache` for each layout, so `updateCache` is not needed.

## Wave  _(from `Forms/Views/WaveView.swift`)_

Generated: `Wave.kt`

- **[Medium]** Wave -> a Compose Shape — `Wave`'s `path(in:)` is the same path in dp (OneNativeShapePath.kt); `fill`, `stroke`, `trim`, `clipShape` and `background(_:in:)` draw it.

## Progress  _(from `Forms/Views/WaveView.swift`)_

Generated: `Progress.kt`

- **[Medium]** Progress -> a Compose Shape — `Progress`'s `path(in:)` is the same path in dp (OneNativeShapePath.kt); `fill`, `stroke`, `trim`, `clipShape` and `background(_:in:)` draw it. What its `animatableData` names moves with the view's `.animation(…)`, or with the `withAnimation` that made the change (OneNativeAnimatedShapes.kt).

## Card  _(from `Forms/Views/CardView.swift`)_

Generated: `CardScreen.kt`

- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(RoundedRectangle(cornerRadius: radius))` became `clip(RoundedCornerShape((radius).dp))`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** padding modifier — SwiftUI's bare .padding() applies the platform's own standard padding (not zero, which Compose's own all-defaults `Modifier.padding()` would otherwise mean) — mapped to a fixed 16.dp; verify it matches the reference design.

## NoteDocument  _(from `Forms/Models/NoteDocument.swift`)_

Generated: `NoteDocument.kt`

- **[Medium]** NoteDocument: struct → data class — `NoteDocument` (from Forms/Models/NoteDocument.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).

## Persistence  _(from `Forms/Models/Persistence.swift`)_

Generated: `Persistence.kt`

- **[Medium]** Persistence: struct → data class — `Persistence` (from Forms/Models/Persistence.swift) was declared in Kotlin with its stored properties.

## CoreData  _(from ``)_

Generated: `CoreData.kt`

No review items — every construct used was a direct, unambiguous mapping.

## CoreDataModels  _(from ``)_

Generated: `CoreDataModels.kt`

- **[Medium]** Core Data -> Room — 1 Core Data entities became Room tables (`CoreDataModels.kt`), behind Core Data's own API over them (`CoreData.kt`: the container, the context, fetch requests, predicates and sort descriptors). A fetch reads the entity's rows and filters them in memory. When an update changes the data model, the installed database is brought to it with its rows (`StoreMigration.kt`), as a lightweight migration does; the rows of an entity that is gone stay in the file, and a mapping model is not translated. There is one context, the view context; background contexts, `NSFetchedResultsController`, iCloud sync, `rollback`, `reset`, merge policies and a custom `==` on an entity are not translated. Room needs the KSP plugin and its dependencies, which the generated build files add.

## StoreMigration  _(from ``)_

Generated: `StoreMigration.kt`

No review items — every construct used was a direct, unambiguous mapping.

## AlertModel  _(from `Forms/Models/AlertModel.swift`)_

Generated: `AlertModel.kt`

No review items — every construct used was a direct, unambiguous mapping.

## FeedModel  _(from `Forms/Models/FeedModel.swift`)_

Generated: `FeedModel.kt`

No review items — every construct used was a direct, unambiguous mapping.

## SearchModel  _(from `Forms/Models/SearchModel.swift`)_

Generated: `SearchModel.kt`

No review items — every construct used was a direct, unambiguous mapping.

## BrowserScreen  _(from `Forms/Views/BrowserView.swift`)_

Generated: `BrowserScreen.kt`

- **[Medium]** BrowserScreen: UIViewRepresentable of a WKWebView — `Browser` (a `UIViewRepresentable` over a `WKWebView` built in code) is `BrowserScreen`: the platform WebView in an AndroidView, JavaScript and web storage on as in WKWebView, the coordinator's `decidePolicyFor` as `shouldOverrideUrlLoading` (for links and redirects) and before each page the app loads itself, as iOS asks it, the navigation delegate's methods as those of the `WebViewClient` (a page that failed is not reported as finished, as on iOS). Compare the page's behaviour with iOS: cookies, pop-ups and file uploads are WebView's defaults, not WKWebView's.

## PageScreen  _(from `Forms/Views/BrowserView.swift`)_

Generated: `PageScreen.kt`

- **[Medium]** PageScreen: UIViewRepresentable of a WKWebView — `Page` (a `UIViewRepresentable` over a `WKWebView` built in code) is `PageScreen`: the platform WebView in an AndroidView, JavaScript and web storage on as in WKWebView, the navigation delegate's methods as those of the `WebViewClient` (a page that failed is not reported as finished, as on iOS), the answer to a page that asks for a user and password (`onReceivedHttpAuthRequest`); iOS also asks about each server's certificate, which Android checks itself, the coordinator's `runJavaScriptAlertPanelWithMessage` as `onJsAlert`. Compare the page's behaviour with iOS: cookies, pop-ups and file uploads are WebView's defaults, not WKWebView's.

## RedControllerScreen  _(from `Forms/Views/RedView.swift`)_

Generated: `RedControllerScreen.kt`

- **[Medium]** RedControllerScreen: UIViewControllerRepresentable — `RedController` wraps a plain `UIViewController` with a background colour; `RedControllerScreen` is a box that fills the space it is given.

## WebPageScreen  _(from `Forms/Views/WebPageView.swift`)_

Generated: `WebPageScreen.kt`

- **[Medium]** WebPageScreen: UIViewRepresentable of a WKWebView — `WebPage` (a `UIViewRepresentable` over a `WKWebView` built in code) is `WebPageScreen`: the platform WebView in an AndroidView, JavaScript and web storage on as in WKWebView, the navigation delegate's methods as those of the `WebViewClient` (a page that failed is not reported as finished, as on iOS). Compare the page's behaviour with iOS: cookies, pop-ups and file uploads are WebView's defaults, not WKWebView's.

## OneNativeLatestBinding  _(from ``)_

Generated: `OneNativeLatestBinding.kt`

- **[Medium]** @Binding -> rememberLatestBinding — A `@Binding` that one action writes and reads again is held by `rememberLatestBinding`, whose value is what was written last.

## OneNativeKeyPathComparator  _(from ``)_

Generated: `OneNativeKeyPathComparator.kt`

- **[Medium]** KeyPathComparator -> OneNativeKeyPathComparator — Foundation's `KeyPathComparator` compares by a property (`OneNativeKeyPathComparator.kt`), and `sorted(using:)` sorts by one or by a list of them. Text is compared by its characters, not by the rules of the user's language. The headers of a `Table` do not change its `sortOrder:` on a tap.

## OneNativeFileDocument  _(from ``)_

Generated: `OneNativeFileDocument.kt`

- **[Medium]** SwiftUI FileDocument -> OneNativeFileDocument — A `FileDocument` is a class whose `fileWrapper(configuration)` gives the bytes of its file (`OneNativeFileDocument.kt`). `.fileExporter` calls `exportDocument`, which opens the system's save-as picker and writes them to the place the user picks. Its `readableContentTypes` and `writableContentTypes` are left out. A `FileWrapper` of a folder is not translated.

## DocumentPicker  _(from ``)_

Generated: `DocumentPicker.kt`

- **[Medium]** UIDocumentPickerViewController -> OpenDocument — `DocumentPicker.open(mimeTypes)` is the system document picker on Android (DocumentPicker.kt: `ActivityResultContracts.OpenDocument`, the Storage Access Framework, so no storage permission is needed) and returns a `PickedDocument` (`uri`, `name`, `mimeType`) or null when the user cancels; `DocumentPicker.share(items)` is the `ACTION_SEND` chooser. `MainActivity.onCreate` calls `DocumentPicker.attach(this)`. The file type filter is the MIME types the UTTypes (or `public.*` identifiers) were mapped to. `DocumentPicker.create(name, mimeType, text)` is the system save-as picker (an `ACTION_CREATE_DOCUMENT` intent) writing the text of an exported file. Not translated, reported where they occur: an export other than a text file written to the temporary directory, multiple selection, `directoryURL`, `UIDocumentInteractionController`, and a delegate that does more than show the name of the chosen file.

## OneNativeLayout  _(from ``)_

Generated: `OneNativeLayout.kt`

- **[Medium]** SwiftUI layout modifiers -> OneNativeLayout — `fixedSize`, `ignoresSafeArea`, `containerRelativeFrame` and `allowsHitTesting` are Compose layout and input modifiers of the same names.

## OneNativeViewEffects  _(from ``)_

Generated: `OneNativeViewEffects.kt`

- **[Medium]** SwiftUI view effects -> OneNativeViewEffects — The phase, the place in the scroll view, the changed text and the bound scroll position are kept by composables with Compose's own animation and list state.

## OneNativeBrightness  _(from ``)_

Generated: `OneNativeBrightness.kt`

- **[Medium]** brightness -> Modifier.brightness — A layer whose colours are lighter or darker by an amount.

## OneNativeVisualEffect  _(from ``)_

Generated: `OneNativeVisualEffect.kt`

- **[Medium]** visualEffect -> OneNativeVisualEffect — The view is given its own `GeometryProxy`, measured when it is placed; its first frame has a size of zero.

## OneNativeGrid  _(from ``)_

Generated: `OneNativeGrid.kt`

- **[Medium]** Grid -> OneNativeGrid — A `Grid` with a cell over several columns is a layout that gives every column the width of its widest cell.

## OneNativeMultiDatePicker  _(from ``)_

Generated: `OneNativeMultiDatePicker.kt`

- **[Medium]** MultiDatePicker -> OneNativeMultiDatePicker — Material 3 picks one day or a range; this is a calendar of a month in which each day is chosen by itself.

## OneNativeAnimatedShapes  _(from ``)_

Generated: `OneNativeAnimatedShapes.kt`

- **[Medium]** animatableData -> animatedShape — The app's own shapes whose `animatableData` an animation moves from frame to frame.

## OneNativeAnimation  _(from ``)_

Generated: `OneNativeAnimation.kt`

- **[Medium]** SwiftUI animation values -> OneNativeAnimation — `Animation`, `AnyTransition` and `withAnimation` are Kotlin declarations of the same names that hold the Compose spec each stands for. `withAnimation` only runs its body: Compose animates where a state is read, so a change with no animated reader is immediate.

## OneNativeOwnShapes  _(from ``)_

Generated: `OneNativeOwnShapes.kt`

- **[Medium]** Shape -> OwnShape — The app's own shapes drawn on Compose: filled, stroked, trimmed, or as a Compose `Shape` that clips.

## OneNativeOwnLayouts  _(from ``)_

Generated: `OneNativeOwnLayouts.kt`

- **[Medium]** Layout -> OwnLayout — Compose's `Layout` over the app's own rules.

## OneNativeLayoutValues  _(from ``)_

Generated: `OneNativeLayoutValues.kt`

- **[Medium]** Layout -> LayoutRules — What a SwiftUI `Layout` is given: the proposed size and its subviews.

## OneNativePreferences  _(from ``)_

Generated: `OneNativePreferences.kt`

- **[Medium]** PreferenceKey -> Modifier.preference — Values that views hand up to the views around them.

## OneNativeShapePath  _(from ``)_

Generated: `OneNativeShapePath.kt`

- **[Medium]** Path -> ShapePath — SwiftUI's `Path`, with arcs that go the way SwiftUI's do.

## OneNativeTransform  _(from ``)_

Generated: `OneNativeTransform.kt`

- **[Medium]** CGAffineTransform -> OneNativeTransform — CoreGraphics' transform of points and paths.

## OneNativeUnitPoint  _(from ``)_

Generated: `OneNativeUnitPoint.kt`

- **[Medium]** UnitPoint -> OneNativeUnitPoint — A point of a view as a part of its width and height.

## OneNativeRect  _(from ``)_

Generated: `OneNativeRect.kt`

- **[Medium]** CGRect -> OneNativeRect — CoreGraphics' rectangle, in dp.

## OneNativeGeometryReader  _(from ``)_

Generated: `OneNativeGeometryReader.kt`

- **[Medium]** GeometryReader -> OneNativeGeometryReader — A `GeometryReader` whose proxy is handed on, or read by its frame or safe area, gives its content a `GeometryProxy` of the same members, in dp.

## OneNativeGestures  _(from ``)_

Generated: `OneNativeGestures.kt`

- **[Medium]** SwiftUI gestures -> OneNativeGestures — `DragGesture`, `LongPressGesture`, `TapGesture`, `MagnificationGesture`, `RotationGesture`, `.sequenced(before:)`, `.simultaneously(with:)` and `@GestureState` keep their SwiftUI names and rules in OneNativeGestures.kt, over Compose's pointer events; distances are in dp, as SwiftUI's are in points.

## OneNativeGeometry  _(from ``)_

Generated: `OneNativeGeometry.kt`

- **[Medium]** CGSize, CGPoint -> OneNativeGeometry — The CoreGraphics values a view computes with, in dp.

## OneNativeAngle  _(from ``)_

Generated: `OneNativeAngle.kt`

- **[Medium]** Angle -> OneNativeAngle — SwiftUI's `Angle`, with its degrees and radians.

## OneNativeSwipeRow  _(from ``)_

Generated: `OneNativeSwipeRow.kt`

- **[Medium]** swipe actions -> OneNativeSwipeRow — A row whose swipe shows its actions as buttons, as a SwiftUI list's does: Compose has only `SwipeToDismissBox`, with one action for each direction.

## OneNativeCardRows  _(from ``)_

Generated: `OneNativeCardRows.kt`

- **[Medium]** List(data) -> oneNativeCardRows — SwiftUI's `List(data) { row }` is one card of rows; each row is written as a slice of it, so the list stays lazy.

## OneNativeConcurrency  _(from ``)_

Generated: `OneNativeConcurrency.kt`

- **[Medium]** TaskGroup, AsyncStream -> coroutines — A task group is a `coroutineScope` whose children's results arrive as they finish; an `AsyncStream { continuation in }` is a `Flow` over a channel, read once, whose closure runs at once.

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

## AppDatabase  _(from ``)_

Generated: `AppDatabase.kt`

- **[Medium]** SwiftData -> Room — 2 `@Model` class(es) became Room entities (`AppDatabase.kt`: entity, DAO and database, with a generated `Long` key; a `Date` is epoch milliseconds), each `@Query` a DAO method collected with `collectAsState`, and `modelContext.insert` / `delete` calls in a coroutine scope. A relationship is a table of pairs, read one level deep with each row, and a delete follows its `deleteRule`. When an update changes a model, the installed database is brought to it with its rows (`StoreMigration.kt`), as SwiftData's own lightweight migration does; an attribute that became unique keeps one row for each value, and the rows of a model that is gone stay in the file. An object of a model that the app changes in place is one live object for its row: a view that reads it is drawn again, and the change is saved by itself. The custom stages of a `SchemaMigrationPlan`, `@Attribute` options other than `.unique` and `originalName:`, and CloudKit are not translated. Room needs the KSP plugin and its dependencies, which the generated build files add.

