# OneNative Conversion Report

Target platform: **Android**
Screens converted: **10**

## ChoiceView  _(from `ChoiceView.swift`)_

Generated: `ChoiceViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.
- **[Medium]** Parser note — Conditional view (`if hasRows`) was preserved structurally — verify the condition and branches compile as translated.

## HeadView  _(from `HeadView.swift`)_

Generated: `HeadViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** switch -> when dispatch — A @ViewBuilder helper function's `switch phase { case .x: X() ... }` dispatcher was inlined and rewritten to a Kotlin `when (phase) { Phase.x -> { X() } ... }` expression — verify every case is still exhaustively covered.
- **[Medium]** RowsView -> RowsViewScreen call — `RowsView(...)` calls another View in this project that itself got generated as `RowsViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `RowsViewScreen`'s own parameters were generated).
- **[Medium]** FailedView -> FailedViewScreen call — `FailedView(...)` calls another View in this project that itself got generated as `FailedViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FailedViewScreen`'s own parameters were generated).

## HomeView  _(from `HomeView.swift`)_

Generated: `HomeViewScreen.kt`

- **[Medium]** NavigationLink -> NavHost — This screen used lone NavigationLink(destination:) calls with no NavigationStack/.navigationDestination graph of their own, so OneNative synthesized a self-contained NavHost wrapping this screen's content as the start route and each destination as its own route — this gives the screen its own private nav stack instead of participating in the app's real shared navigation graph (if it has one); verify that's acceptable or wire these routes into the real graph manually.
- **[Medium]** navigationTitle (automatic) on the stack root -> LargeTopAppBar — iOS draws the first screen of a NavigationStack with a large title unless told otherwise, so the root got a `LargeTopAppBar` that collapses as the content scrolls (pushed screens keep the plain bar). Set `.navigationBarTitleDisplayMode(.inline)` on the root to keep it compact.
- **[Medium]** navigationBarTitleDisplayMode(.large) -> LargeTopAppBar — A large navigation title became a `LargeTopAppBar` with `TopAppBarDefaults.exitUntilCollapsedScrollBehavior()` wired to the Scaffold through `Modifier.nestedScroll`, so it collapses as the content scrolls like iOS's large title. The collapse only happens when the route's content scrolls (a LazyColumn or verticalScroll).
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.switchView) was translated to navController.navigate("switchView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.switchView2) was translated to navController.navigate("switchView2") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.switchView3) was translated to navController.navigate("switchView3") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.choiceView) was translated to navController.navigate("choiceView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.choiceView2) was translated to navController.navigate("choiceView2") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.plainView) was translated to navController.navigate("plainView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.plainView2) was translated to navController.navigate("plainView2") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.plainView3) was translated to navController.navigate("plainView3") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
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
- **[Medium]** navigate() call — path.append(.searchView2) was translated to navController.navigate("searchView2") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.tintedView) was translated to navController.navigate("tintedView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.tintedView2) was translated to navController.navigate("tintedView2") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.tabsView) was translated to navController.navigate("tabsView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.headView) was translated to navController.navigate("headView") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** navigate() call — path.append(.headView2) was translated to navController.navigate("headView2") — verify any arguments the original call passed round-tripped correctly (OneNative doesn't model route arguments yet).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** fillMaxWidth modifier
- **[Medium]** weight modifier
- **[Medium]** Image(systemName:) styling -> Icon tint / size — The symbol's `.foregroundStyle` became `Icon(tint = …)` and its `.font(textStyle)` an icon size of 1.2 × the text style's point size (SF Symbols scale with the font, Material icons have a fixed box) — compare against the design.
- **[Medium]** SwitchView -> SwitchViewScreen call — `SwitchView(...)` calls another View in this project that itself got generated as `SwitchViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `SwitchViewScreen`'s own parameters were generated).
- **[Low]** SwitchViewScreen argument — `.loading` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** SwitchView -> SwitchViewScreen call — `SwitchView(...)` calls another View in this project that itself got generated as `SwitchViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `SwitchViewScreen`'s own parameters were generated).
- **[Low]** SwitchViewScreen argument — `.rows` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** SwitchView -> SwitchViewScreen call — `SwitchView(...)` calls another View in this project that itself got generated as `SwitchViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `SwitchViewScreen`'s own parameters were generated).
- **[Low]** SwitchViewScreen argument — `.failed` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** ChoiceView -> ChoiceViewScreen call — `ChoiceView(...)` calls another View in this project that itself got generated as `ChoiceViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ChoiceViewScreen`'s own parameters were generated).
- **[Medium]** ChoiceView -> ChoiceViewScreen call — `ChoiceView(...)` calls another View in this project that itself got generated as `ChoiceViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ChoiceViewScreen`'s own parameters were generated).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** PlainView -> PlainViewScreen call — `PlainView(...)` calls another View in this project that itself got generated as `PlainViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PlainViewScreen`'s own parameters were generated).
- **[Low]** PlainViewScreen argument — `.loading` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** PlainView -> PlainViewScreen call — `PlainView(...)` calls another View in this project that itself got generated as `PlainViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PlainViewScreen`'s own parameters were generated).
- **[Low]** PlainViewScreen argument — `.rows` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** PlainView -> PlainViewScreen call — `PlainView(...)` calls another View in this project that itself got generated as `PlainViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PlainViewScreen`'s own parameters were generated).
- **[Low]** PlainViewScreen argument — `.failed` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** SearchView -> SearchViewScreen call — `SearchView(...)` calls another View in this project that itself got generated as `SearchViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `SearchViewScreen`'s own parameters were generated).
- **[Low]** SearchViewScreen argument — `.rows` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** SearchView -> SearchViewScreen call — `SearchView(...)` calls another View in this project that itself got generated as `SearchViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `SearchViewScreen`'s own parameters were generated).
- **[Low]** SearchViewScreen argument — `.failed` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** TintedView -> TintedViewScreen call — `TintedView(...)` calls another View in this project that itself got generated as `TintedViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `TintedViewScreen`'s own parameters were generated).
- **[Low]** TintedViewScreen argument — `.failed` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** TintedView -> TintedViewScreen call — `TintedView(...)` calls another View in this project that itself got generated as `TintedViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `TintedViewScreen`'s own parameters were generated).
- **[Low]** TintedViewScreen argument — `.rows` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** TabsView -> TabsViewScreen call — `TabsView(...)` calls another View in this project that itself got generated as `TabsViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `TabsViewScreen`'s own parameters were generated).
- **[Medium]** HeadView -> HeadViewScreen call — `HeadView(...)` calls another View in this project that itself got generated as `HeadViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HeadViewScreen`'s own parameters were generated).
- **[Low]** HeadViewScreen argument — `.rows` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** HeadView -> HeadViewScreen call — `HeadView(...)` calls another View in this project that itself got generated as `HeadViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HeadViewScreen`'s own parameters were generated).
- **[Low]** HeadViewScreen argument — `.failed` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** Parser note — 15 NavigationLink(destination:) use(s) inside this screen's own NavigationStack was translated structurally: the stack became a NavHost holding each destination as a route, which is the same self-contained stack the SwiftUI source declares.

## FailedView  _(from `Phase.swift`)_

Generated: `FailedViewScreen.kt`

- **[Medium]** Phase: enum → enum class — `Phase` (from FailedView.swift) was declared in Kotlin with its stored properties.
- **[Medium]** font modifier — SwiftUI's .font(.title) was mapped to MaterialTheme.typography.headlineMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.

## RowsView  _(from `Phase.swift`)_

Generated: `RowsViewScreen.kt`

- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.

## PlainView  _(from `PlainView.swift`)_

Generated: `PlainViewScreen.kt`

- **[Medium]** switch -> when dispatch — A @ViewBuilder helper function's `switch phase { case .x: X() ... }` dispatcher was inlined and rewritten to a Kotlin `when (phase) { Phase.x -> { X() } ... }` expression — verify every case is still exhaustively covered.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** List/Form sections -> rounded cards — SwiftUI's default (inset grouped) List draws each Section as a small uppercase header over one rounded card of rows with hairline separators; Compose has no such list, so each Section became an uppercase header Text and a single rounded (18dp) Surface card with a divider between its rows. Card color, divider color and header color come from the theme (surface / outlineVariant / onSurfaceVariant); the corner radius and the soft shadow are the design's, not read from the Swift (SwiftUI's own is ~10pt) — adjust in ComposeCodeGeneratorGroupedList if needed.
- **[Medium]** FailedView -> FailedViewScreen call — `FailedView(...)` calls another View in this project that itself got generated as `FailedViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FailedViewScreen`'s own parameters were generated).

## SearchView  _(from `SearchView.swift`)_

Generated: `SearchViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** searchable -> OutlinedTextField — Compose has no direct equivalent for SwiftUI's nav-bar-integrated search — Material3's real SearchBar composables have changed shape significantly across versions, so a simpler, stable OutlinedTextField search field was used instead, placed above the content; verify placement/styling, and wire up filtering the underlying content by the query manually (this tool doesn't infer which list to filter).
- **[Medium]** switch -> when dispatch — A @ViewBuilder helper function's `switch phase { case .x: X() ... }` dispatcher was inlined and rewritten to a Kotlin `when (phase) { Phase.x -> { X() } ... }` expression — verify every case is still exhaustively covered.
- **[Medium]** RowsView -> RowsViewScreen call — `RowsView(...)` calls another View in this project that itself got generated as `RowsViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `RowsViewScreen`'s own parameters were generated).
- **[Medium]** FailedView -> FailedViewScreen call — `FailedView(...)` calls another View in this project that itself got generated as `FailedViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FailedViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — `content` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.

## SwitchView  _(from `SwitchView.swift`)_

Generated: `SwitchViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** switch -> when dispatch — A @ViewBuilder helper function's `switch phase { case .x: X() ... }` dispatcher was inlined and rewritten to a Kotlin `when (phase) { Phase.x -> { X() } ... }` expression — verify every case is still exhaustively covered.
- **[Medium]** RowsView -> RowsViewScreen call — `RowsView(...)` calls another View in this project that itself got generated as `RowsViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `RowsViewScreen`'s own parameters were generated).
- **[Medium]** FailedView -> FailedViewScreen call — `FailedView(...)` calls another View in this project that itself got generated as `FailedViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FailedViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — `content` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.

## TabsView  _(from `TabsView.swift`)_

Generated: `TabsViewScreen.kt`

- **[Medium]** TabView -> Scaffold(bottomBar = NavigationBar) — Compose has no direct TabView equivalent — SwiftUI's TabView was rewritten to a Scaffold with a bottom NavigationBar and a `when` switch over the selected tab index; a new local `selectedTab` state was synthesized to drive it (TabView had no selection: binding to reuse) — verify tab styling, icon resolution, and that each tab's content renders correctly.
- **[Medium]** PlainView -> PlainViewScreen call — `PlainView(...)` calls another View in this project that itself got generated as `PlainViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PlainViewScreen`'s own parameters were generated).
- **[Low]** PlainViewScreen argument — `.failed` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** PlainView -> PlainViewScreen call — `PlainView(...)` calls another View in this project that itself got generated as `PlainViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PlainViewScreen`'s own parameters were generated).
- **[Low]** PlainViewScreen argument — `.rows` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).

## TintedView  _(from `TintedView.swift`)_

Generated: `TintedViewScreen.kt`

- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** padding modifier — SwiftUI's bare .padding() applies the platform's own standard padding (not zero, which Compose's own all-defaults `Modifier.padding()` would otherwise mean) — mapped to a fixed 16.dp; verify it matches the reference design.
- **[Medium]** switch -> when dispatch — A @ViewBuilder helper function's `switch phase { case .x: X() ... }` dispatcher was inlined and rewritten to a Kotlin `when (phase) { Phase.x -> { X() } ... }` expression — verify every case is still exhaustively covered.
- **[Medium]** Column composable — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** FailedView -> FailedViewScreen call — `FailedView(...)` calls another View in this project that itself got generated as `FailedViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FailedViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — `content` (a computed `some View` property other than `body`) was inlined here — verify its content and placement round-tripped correctly.

