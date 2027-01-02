# OneNative Conversion Report

Target platform: **Android**
Screens converted: **48**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** Asset images — 7 vector (SVG or PDF) image set(s) became vector drawables in res/drawable: ic_bedtime, ic_home, ic_leaderboard, ic_menu, ic_settings, ic_single_bed, ic_watch.
- **[Medium]** App icon — AppIcon.appiconset (1024x1024) was copied as-is to res/mipmap-xxxhdpi/ic_launcher.png and named by `android:icon`; Android expects 192x192 there and OneNative cannot resize it, so the launcher scales it. No adaptive (foreground/background) icon is generated.
- **[Medium]** Unmapped assets — Not converted: AccentColor.colorset: no readable sRGB color; AppIcon.appiconset: appiconset assets are not converted.

## Deployment target

`minSdk = 33`.

- The source declares iOS 16, which maps to Android API 33 by release year.
- Device coverage: `minSdk = 33` follows the release year of iOS 16 (the table pairs each iOS major with the Android API level that shipped the same year), so Android devices older than that release are not supported. If the app must reach more devices, lower `minSdk` by hand in `app/build.gradle.kts` (the generated code itself runs on 24).

## JetLaggedAppRootView  _(from `Sources/JetLagged/JetLaggedApp.swift`)_

Generated: `JetLaggedAppRootViewScreen.kt`

- **[Low]** EmptyView composable — Not in OneNative's component catalog — copied through as-is.

## BasicInformationalCardView  _(from `Sources/JetLagged/Screens/BasicInformationalCardView.swift`)_

Generated: `BasicInformationalCardViewScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.

## BubbleBackgroundView  _(from `Sources/JetLagged/Screens/BubbleBackgroundView.swift`)_

Generated: `BubbleBackgroundViewScreen.kt`

- **[Low]** Local value of a view — Local declaration `let bubbles: [BackgroundBubbleData] = bubblesKept.value([numberBubbles]) { let m…` was not translated; what reads it needs it declared by hand.
- **[Low]** Parser note — `@StateObject private var bubblesKept = Remembered<[BackgroundBubbleData]>()` was not translated — @StateObject has no direct Compose equivalent: it owns a reference-type ObservableObject, not a plain value — hoist a ViewModel and observe its state manually.
- **[Medium]** Parser note — `ForEach(bubbles, ...)` was preserved structurally — verify Compose iteration semantics.
- **[Low]** Parser note — `TimelineView(.animation) { timeline in
                    let elapsed = timelin…` was not translated — TimelineView's context.date (a Foundation Date) has no Kotlin type bridge anywhere in this tool (the same gap DatePicker's own binding already discloses); wire up a periodic re-render (e.g. a LaunchedEffect ticking loop) manually.

## FadingCircleBackgroundView  _(from `Sources/JetLagged/Screens/FadingCircleBackgroundView.swift`)_

Generated: `FadingCircleBackgroundViewScreen.kt`

- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .topLeading` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Low]** drawWithCache modifier — Not converted: `drawWithCache` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** task -> LaunchedEffect — SwiftUI's .task was rewritten to Compose's LaunchedEffect(Unit) { ... } — verify this runs/restarts at the intended time (LaunchedEffect restarts whenever its key changes, matching .task(id:)'s restart-on-id-change semantics; a plain .task with no id runs once per composition entry like .onAppear, and is auto-cancelled the same way SwiftUI cancels the underlying Task on disappearance).
- **[Low]** Parser note — `@StateObject private var alphaAnimation = Animatable(0.5)` was not translated — @StateObject has no direct Compose equivalent: it owns a reference-type ObservableObject, not a plain value — hoist a ViewModel and observe its state manually.

## HeartRateCardView  _(from `Sources/JetLagged/Screens/HeartRateCardView.swift`)_

Generated: `HeartRateCardViewScreen.kt`

- **[Medium]** BasicInformationalCardView -> BasicInformationalCardViewScreen call — `BasicInformationalCardView(...)` calls another View in this project that itself got generated as `BasicInformationalCardViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `BasicInformationalCardViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((260).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** HomeScreenCardHeading -> HomeScreenCardHeadingScreen call — `HomeScreenCardHeading(...)` calls another View in this project that itself got generated as `HomeScreenCardHeadingScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HomeScreenCardHeadingScreen`'s own parameters were generated).
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Low]** Row alignment — `HStack` alignment value ".firstTextBaseline" isn't one of the basic leading/center/trailing (or top/center/bottom) guides OneNative maps — dropped; set `verticalAlignment` manually.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Low]** font modifier — `TitleStyle` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Low]** font modifier — `SmallHeadingStyle` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Medium]** HeartRateGraphView -> HeartRateGraphViewScreen call — `HeartRateGraphView(...)` calls another View in this project that itself got generated as `HeartRateGraphViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HeartRateGraphViewScreen`'s own parameters were generated).

## Graph  _(from `Sources/JetLagged/Screens/HeartRateGraphClasses.swift`)_

Generated: `GraphScreen.kt`

- **[Medium]** DataPoint: enum → sealed class — `DataPoint` (from Graph.swift) was declared in Kotlin with its stored properties.
- **[Low]** top-level declarations in Graph.swift: globals → top-level declarations — The top-level declarations of Graph.swift were declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func generateSmoothPath (the body uses `if let`/`while let` optional binding).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .topLeading` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Low]** drawWithCache modifier — Not converted: `drawWithCache` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.

## HeartRateGraphView  _(from `Sources/JetLagged/Screens/HeartRateGraphView.swift`)_

Generated: `HeartRateGraphViewScreen.kt`

- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (400).dp, height = (100).dp) with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .topLeading` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`.
- **[Medium]** Graph -> GraphScreen call — `Graph(...)` calls another View in this project that itself got generated as `GraphScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `GraphScreen`'s own parameters were generated).
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.

## AverageTimeAsleepCard  _(from `Sources/JetLagged/Screens/HomeScreenCardsClasses.swift`)_

Generated: `AverageTimeAsleepCardScreen.kt`

- **[Medium]** TwoLineInfoCard -> TwoLineInfoCardScreen call — `TwoLineInfoCard(...)` calls another View in this project that itself got generated as `TwoLineInfoCardScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `TwoLineInfoCardScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (156).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .center` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## AverageTimeInBedCard  _(from `Sources/JetLagged/Screens/HomeScreenCardsClasses.swift`)_

Generated: `AverageTimeInBedCardScreen.kt`

- **[Medium]** TwoLineInfoCard -> TwoLineInfoCardScreen call — `TwoLineInfoCard(...)` calls another View in this project that itself got generated as `TwoLineInfoCardScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `TwoLineInfoCardScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (156).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .center` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## HomeScreenCardHeading  _(from `Sources/JetLagged/Screens/HomeScreenCardsClasses.swift`)_

Generated: `HomeScreenCardHeadingScreen.kt`

- **[Low]** font modifier — `HeadingStyle` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## WellnessCard  _(from `Sources/JetLagged/Screens/HomeScreenCardsClasses.swift`)_

Generated: `WellnessCardScreen.kt`

- **[Medium]** BasicInformationalCardView -> BasicInformationalCardViewScreen call — `BasicInformationalCardView(...)` calls another View in this project that itself got generated as `BasicInformationalCardViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `BasicInformationalCardViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.widthIn(max = (400).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (200).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** FadingCircleBackgroundView -> FadingCircleBackgroundViewScreen call — `FadingCircleBackgroundView(...)` calls another View in this project that itself got generated as `FadingCircleBackgroundViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FadingCircleBackgroundViewScreen`'s own parameters were generated).
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .center)` was mapped to Compose's `horizontalAlignment = Alignment.CenterHorizontally`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** HomeScreenCardHeading -> HomeScreenCardHeadingScreen call — `HomeScreenCardHeading(...)` calls another View in this project that itself got generated as `HomeScreenCardHeadingScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HomeScreenCardHeadingScreen`'s own parameters were generated).
- **[Low]** FlowStack composable — Not in OneNative's component catalog — copied through as-is.
- **[Low]** FlowStack argument — `.row` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Low]** FlowStack argument — `.center` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Low]** FlowStack argument — `.center` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxHeight() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** WellnessBubble -> WellnessBubbleScreen call — `WellnessBubble(...)` calls another View in this project that itself got generated as `WellnessBubbleScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `WellnessBubbleScreen`'s own parameters were generated).
- **[Medium]** WellnessBubble -> WellnessBubbleScreen call — `WellnessBubble(...)` calls another View in this project that itself got generated as `WellnessBubbleScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `WellnessBubbleScreen`'s own parameters were generated).
- **[Medium]** WellnessBubble -> WellnessBubbleScreen call — `WellnessBubble(...)` calls another View in this project that itself got generated as `WellnessBubbleScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `WellnessBubbleScreen`'s own parameters were generated).
- **[Low]** `.row` not translated — `.row`: the project's Swift does not state its type here.
- **[Low]** `.center` not translated — `.center`: the project's Swift does not state its type here.

## TwoLineInfoCard  _(from `Sources/JetLagged/Screens/HomeScreenCardsClasses.swift`)_

Generated: `TwoLineInfoCardScreen.kt`

- **[Medium]** BasicInformationalCardView -> BasicInformationalCardViewScreen call — `BasicInformationalCardView(...)` calls another View in this project that itself got generated as `BasicInformationalCardViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `BasicInformationalCardViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (200).dp, height = (200).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** BubbleBackgroundView -> BubbleBackgroundViewScreen call — `BubbleBackgroundView(...)` calls another View in this project that itself got generated as `BubbleBackgroundViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `BubbleBackgroundViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .topLeading` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** Image composable — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (50).dp, height = (50).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.width((16).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize().wrapContentSize(Alignment.Center) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Low]** font modifier — `SmallHeadingStyle` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Low]** font modifier — `HeadingStyle` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .center)` was mapped to Compose's `horizontalAlignment = Alignment.CenterHorizontally`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize().wrapContentHeight(Alignment.CenterVertically) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize().wrapContentHeight(Alignment.CenterVertically) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Image composable — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (50).dp, height = (50).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((16).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .center)` was mapped to Compose's `horizontalAlignment = Alignment.CenterHorizontally`.
- **[Low]** font modifier — `SmallHeadingStyle` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Low]** font modifier — `HeadingStyle` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Medium]** Parser note — Conditional view (`if maxWidth > 400`) was preserved structurally — verify the condition and branches compile as translated.

## WellnessBubble  _(from `Sources/JetLagged/Screens/HomeScreenCardsClasses.swift`)_

Generated: `WellnessBubbleScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .center)` was mapped to Compose's `horizontalAlignment = Alignment.CenterHorizontally`.
- **[Medium]** aspectRatio modifier — SwiftUI's `.aspectRatio`: the view keeps the ratio of its width to its height in the room it has.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(max = (100).dp).wrapContentHeight(Alignment.CenterVertically, unbounded = true) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Low]** drawBehind modifier — Not converted: `drawBehind` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** font modifier — SwiftUI's .font(.system(size: 12)) became a literal TextStyle (androidx.compose.ui.text.TextStyle(fontSize = 12.sp)) — size in sp (points and sp are not identical), `.rounded` has no Compose family and uses the default sans-serif; verify the look.
- **[Medium]** font modifier — SwiftUI's .font(.system(size: 36)) became a literal TextStyle (androidx.compose.ui.text.TextStyle(fontSize = 36.sp)) — size in sp (points and sp are not identical), `.rounded` has no Compose family and uses the default sans-serif; verify the look.
- **[Medium]** font modifier — SwiftUI's .font(.system(size: 12)) became a literal TextStyle (androidx.compose.ui.text.TextStyle(fontSize = 12.sp)) — size in sp (points and sp are not identical), `.rounded` has no Compose family and uses the default sans-serif; verify the look.

## HomeScreenDrawerView  _(from `Sources/JetLagged/Screens/HomeScreenDrawerView.swift`)_

Generated: `HomeScreenDrawerViewScreen.kt`

- **[Low]** EmptyView composable — Not in OneNative's component catalog — copied through as-is.
- **[Low]** Parser note — `@StateObject private var translationX = Animatable(0)` was not translated — @StateObject has no direct Compose equivalent: it owns a reference-type ObservableObject, not a plain value — hoist a ViewModel and observe its state manually.

## SleepTabText  _(from `Sources/JetLagged/Screens/JetLaggedHeaderTabsClasses.swift`)_

Generated: `SleepTabTextScreen.kt`

- **[Medium]** overlay -> Box — Compose has no direct Modifier equivalent for SwiftUI's view-content .overlay — rewritten to a Box with the overlay content in a layer sized to the base view (matchParentSize), aligned via contentAlignment = Alignment.BottomCenter — verify sizing/z-order match.
- **[Medium]** buttonStyle -> composable choice — SwiftUI's .buttonStyle(.plain) was translated to a choice of Compose composable (TextButton) rather than a modifier — Compose has no Modifier.buttonStyle extension at all; verify the chosen composable's default appearance matches what you want (Button is filled/prominent, FilledTonalButton bordered, TextButton plain/text-only).
- **[Medium]** fillMaxWidth modifier
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth().wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** cornerRadius modifier — SwiftUI's .cornerRadius(16) was translated to clip(RoundedCornerShape(16.dp)) — verify the radius unit and that a plain rounded-rect clip is what was intended.
- **[Low]** font modifier — `SmallHeadingStyle` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Medium]** Rectangle -> shape Box — SwiftUI's Rectangle().fill(...) was rewritten to a Box filling all available space, clipped to RectangleShape and given that color as its background — verify sizing (typically constrained by a chained .frame(width:height:), which still applies correctly on top).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((2).dp) with dp units appended automatically — verify the resulting layout matches.

## JetLaggedHeaderTabsView  _(from `Sources/JetLagged/Screens/JetLaggedHeaderTabsView.swift`)_

Generated: `JetLaggedHeaderTabsViewScreen.kt`

- **[Medium]** Column composable — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** ForEach item identity — SwiftUI's `id: \.offset` was dropped — this renders as a plain Kotlin for-loop, which has no per-item identity/diffing concept; wire up `items(..., key = { ... })` manually inside a LazyColumn/LazyRow if you need it.
- **[Medium]** SleepTabText -> SleepTabTextScreen call — `SleepTabText(...)` calls another View in this project that itself got generated as `SleepTabTextScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `SleepTabTextScreen`'s own parameters were generated).
- **[Medium]** Parser note — `ForEach(Array(SleepTab.allCases.enumerated()), ...)` was preserved structurally — verify Compose iteration semantics.

## JetLaggedHeaderView  _(from `Sources/JetLagged/Screens/JetLaggedHeaderView.swift`)_

Generated: `JetLaggedHeaderViewScreen.kt`

- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((150).dp) with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .top` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (48).dp, height = (48).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).
- **[Low]** font modifier — `TitleBarStyle` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## JetLaggedScreenView  _(from `Sources/JetLagged/Screens/JetLaggedScreenView.swift`)_

Generated: `JetLaggedScreenViewScreen.kt`

- **[Medium]** local functions of JetLaggedScreenView: globals → top-level declarations — The top-level declarations of JetLaggedScreenView.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Column composable — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Low]** drawWithCache modifier — Not converted: `drawWithCache` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** JetLaggedHeaderView -> JetLaggedHeaderViewScreen call — `JetLaggedHeaderView(...)` calls another View in this project that itself got generated as `JetLaggedHeaderViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JetLaggedHeaderViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Low]** FlowStack composable — Not in OneNative's component catalog — copied through as-is.
- **[Low]** FlowStack argument — `.row` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Low]** FlowStack argument — `.center` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Low]** FlowStack argument — `.center` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** JetLaggedSleepGraphCard -> JetLaggedSleepGraphCardScreen call — `JetLaggedSleepGraphCard(...)` calls another View in this project that itself got generated as `JetLaggedSleepGraphCardScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JetLaggedSleepGraphCardScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.widthIn(max = (600).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** AverageTimeInBedCard -> AverageTimeInBedCardScreen call — `AverageTimeInBedCard(...)` calls another View in this project that itself got generated as `AverageTimeInBedCardScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `AverageTimeInBedCardScreen`'s own parameters were generated).
- **[Medium]** AverageTimeAsleepCard -> AverageTimeAsleepCardScreen call — `AverageTimeAsleepCard(...)` calls another View in this project that itself got generated as `AverageTimeAsleepCardScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `AverageTimeAsleepCardScreen`'s own parameters were generated).
- **[Low]** FlowStack composable — Not in OneNative's component catalog — copied through as-is.
- **[Low]** FlowStack argument — `.column` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** AverageTimeInBedCard -> AverageTimeInBedCardScreen call — `AverageTimeInBedCard(...)` calls another View in this project that itself got generated as `AverageTimeInBedCardScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `AverageTimeInBedCardScreen`'s own parameters were generated).
- **[Medium]** AverageTimeAsleepCard -> AverageTimeAsleepCardScreen call — `AverageTimeAsleepCard(...)` calls another View in this project that itself got generated as `AverageTimeAsleepCardScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `AverageTimeAsleepCardScreen`'s own parameters were generated).
- **[Medium]** WellnessCard -> WellnessCardScreen call — `WellnessCard(...)` calls another View in this project that itself got generated as `WellnessCardScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `WellnessCardScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.widthIn(max = (400).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (200).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** HeartRateCardView -> HeartRateCardViewScreen call — `HeartRateCardView(...)` calls another View in this project that itself got generated as `HeartRateCardViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HeartRateCardViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.widthIn(min = (200).dp, max = (400).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Low]** FlowStack composable — Not in OneNative's component catalog — copied through as-is.
- **[Low]** FlowStack argument — `.column` is Swift's implicit-member shorthand — its receiver type is inferred from context, which isn't available here. Kotlin has no equivalent bare-leading-dot syntax, so this was copied through unresolved; replace it manually with the fully-qualified Kotlin value (e.g. the matching enum case or a Color/constant reference).
- **[Medium]** WellnessCard -> WellnessCardScreen call — `WellnessCard(...)` calls another View in this project that itself got generated as `WellnessCardScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `WellnessCardScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.widthIn(max = (400).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (200).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** HeartRateCardView -> HeartRateCardViewScreen call — `HeartRateCardView(...)` calls another View in this project that itself got generated as `HeartRateCardViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HeartRateCardViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.widthIn(min = (200).dp, max = (400).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Low]** Parser note — `@StateObject private var viewModel = JetLaggedHomeScreenViewModel.make()` was not translated — @StateObject has no direct Compose equivalent: it owns a reference-type ObservableObject, not a plain value — hoist a ViewModel and observe its state manually.
- **[Medium]** Parser note — Conditional view (`if windowSizeClass == WindowWidthSizeClass.Compact`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if windowSizeClass == WindowWidthSizeClass.Compact`) was preserved structurally — verify the condition and branches compile as translated.
- **[Low]** `.row` not translated — `.row`: the project's Swift does not state its type here.
- **[Low]** `.center` not translated — `.center`: the project's Swift does not state its type here.
- **[Low]** `.column` not translated — `.column`: the project's Swift does not state its type here.

## JetLaggedThemeView  _(from `Sources/JetLagged/Screens/JetLaggedThemeView.swift`)_

Generated: `JetLaggedThemeViewScreen.kt`

No review items — every construct used was a direct, unambiguous mapping.

## DayLabel  _(from `Sources/JetLagged/Screens/JetLaggedTimeGraphClasses.swift`)_

Generated: `DayLabelScreen.kt`

- **[Low]** font modifier — `SmallHeadingStyle` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((24).dp) with dp units appended automatically — verify the resulting layout matches.

## HoursHeader  _(from `Sources/JetLagged/Screens/JetLaggedTimeGraphClasses.swift`)_

Generated: `HoursHeaderScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Low]** drawBehind modifier — Not converted: `drawBehind` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** font modifier — `SmallHeadingStyle` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.width((50).dp).wrapContentWidth(Alignment.CenterHorizontally) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Parser note — `ForEach(hours, ...)` was preserved structurally — verify Compose iteration semantics.

## JetLaggedSleepGraphCard  _(from `Sources/JetLagged/Screens/JetLaggedTimeGraphClasses.swift`)_

Generated: `JetLaggedSleepGraphCardScreen.kt`

- **[Medium]** BasicInformationalCardView -> BasicInformationalCardViewScreen call — `BasicInformationalCardView(...)` calls another View in this project that itself got generated as `BasicInformationalCardViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `BasicInformationalCardViewScreen`'s own parameters were generated).
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** fillMaxHeight modifier
- **[Medium]** HomeScreenCardHeading -> HomeScreenCardHeadingScreen call — `HomeScreenCardHeading(...)` calls another View in this project that itself got generated as `HomeScreenCardHeadingScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HomeScreenCardHeadingScreen`'s own parameters were generated).
- **[Medium]** JetLaggedHeaderTabsView -> JetLaggedHeaderTabsViewScreen call — `JetLaggedHeaderTabsView(...)` calls another View in this project that itself got generated as `JetLaggedHeaderTabsViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JetLaggedHeaderTabsViewScreen`'s own parameters were generated).
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((16).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** JetLaggedTimeGraphView -> JetLaggedTimeGraphViewScreen call — `JetLaggedTimeGraphView(...)` calls another View in this project that itself got generated as `JetLaggedTimeGraphViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JetLaggedTimeGraphViewScreen`'s own parameters were generated).

## JetLaggedTimeGraphView  _(from `Sources/JetLagged/Screens/JetLaggedTimeGraphView.swift`)_

Generated: `JetLaggedTimeGraphViewScreen.kt`

- **[Medium]** Column composable — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** TimeGraphView -> TimeGraphViewScreen call — `TimeGraphView(...)` calls another View in this project that itself got generated as `TimeGraphViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `TimeGraphViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .center` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** HoursHeader -> HoursHeaderScreen call — `HoursHeader(...)` calls another View in this project that itself got generated as `HoursHeaderScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `HoursHeaderScreen`'s own parameters were generated).
- **[Medium]** AnyView wrapper — SwiftUI's AnyView has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (AnyView only erases its content's static type at compile time; nothing about what actually renders changes).
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** DayLabel -> DayLabelScreen call — `DayLabel(...)` calls another View in this project that itself got generated as `DayLabelScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DayLabelScreen`'s own parameters were generated).
- **[Medium]** AnyView wrapper — SwiftUI's AnyView has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (AnyView only erases its content's static type at compile time; nothing about what actually renders changes).
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** SleepBarView -> SleepBarViewScreen call — `SleepBarView(...)` calls another View in this project that itself got generated as `SleepBarViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `SleepBarViewScreen`'s own parameters were generated).

## DetailLegend  _(from `Sources/JetLagged/Screens/SleepBarClasses.swift`)_

Generated: `DetailLegendScreen.kt`

- **[Low]** SleepRoundedBarOneNativeMotion: struct → data class — `SleepRoundedBarOneNativeMotion` (from DetailLegend.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: a property whose type can't be inferred from `Date.distantPast`; a property whose type can't be inferred from `Date.distantPast`; func ease (the body uses a nested function declaration). Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Low]** top-level declarations in DetailLegend.swift: globals → top-level declarations — The top-level declarations of DetailLegend.swift were declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func sleepGradientBarColorStops (the body uses a `switch` that isn't the whole body).
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** LegendItem -> LegendItemScreen call — `LegendItem(...)` calls another View in this project that itself got generated as `LegendItemScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `LegendItemScreen`'s own parameters were generated).
- **[Medium]** Parser note — `ForEach(SleepType.allCases, ...)` was preserved structurally — verify Compose iteration semantics.

## SleepRoundedBar  _(from `Sources/JetLagged/Screens/SleepBarClasses.swift`)_

Generated: `SleepRoundedBarScreen.kt`

- **[Medium]** local functions of SleepRoundedBar: globals → top-level declarations — The top-level declarations of SleepRoundedBar.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Parser note — `TimelineView(.animation(minimumInterval: nil, paused: Date() >= motionsEnd)) { t…` was not translated — TimelineView's context.date (a Foundation Date) has no Kotlin type bridge anywhere in this tool (the same gap DatePicker's own binding already discloses); wire up a periodic re-render (e.g. a LaunchedEffect ticking loop) manually.
- **[Low]** Parser note — Parsing stopped partway through a view body — the remainder was copied verbatim for manual review.
- **[Low]** `.spring(stiffness = 200, damping = 21.213)` not translated — `.spring(stiffness = 200, damping = 21.213)`: the project's Swift does not state its type here.

## LegendItem  _(from `Sources/JetLagged/Screens/SleepBarClasses.swift`)_

Generated: `LegendItemScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(Circle())` became `clip(CircleShape)`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (10).dp, height = (10).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Low]** font modifier — `LegendHeadingStyle` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.

## SleepBarView  _(from `Sources/JetLagged/Screens/SleepBarView.swift`)_

Generated: `SleepBarViewScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** SleepRoundedBar -> SleepRoundedBarScreen call — `SleepRoundedBar(...)` calls another View in this project that itself got generated as `SleepRoundedBarScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `SleepRoundedBarScreen`'s own parameters were generated).
- **[Medium]** if + .transition -> AnimatedVisibility — SwiftUI's if/.transition(.opacity) pair was translated to Compose's AnimatedVisibility(visible = ..., enter = fadeIn(), exit = fadeOut()) — an exact match. Note Compose's AnimatedVisibility animates automatically whenever `visible` changes, with no equivalent requirement to SwiftUI's own withAnimation { } wrapper at the call site that toggles the condition — nothing further is needed here.
- **[Medium]** DetailLegend -> DetailLegendScreen call — `DetailLegend(...)` calls another View in this project that itself got generated as `DetailLegendScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DetailLegendScreen`'s own parameters were generated).
- **[Medium]** Parser note — Conditional view (`if transition.targetState`) was preserved structurally — verify the condition and branches compile as translated.

## TimeGraphView  _(from `Sources/JetLagged/Screens/TimeGraphView.swift`)_

Generated: `TimeGraphViewScreen.kt`

- **[Low]** EmptyView composable — Not in OneNative's component catalog — copied through as-is.

## BubbleBackground  _(from `Sources/JetLagged/Screens/BubbleBackground.swift`)_

Generated: `BubbleBackground.kt`

- **[Medium]** BackgroundBubbleData: struct → data class — `BackgroundBubbleData` (from Sources/JetLagged/Screens/BubbleBackground.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).

## ColorClasses  _(from `Sources/JetLagged/Screens/ColorClasses.swift`)_

Generated: `ColorClasses.kt`

- **[Low]** top-level declarations in Sources/JetLagged/Screens/ColorClasses.swift: globals → top-level declarations — The top-level declarations of Sources/JetLagged/Screens/ColorClasses.swift were declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: Black (`Color` isn't declared in the project (an Apple or SDK type)); Coral (`Color` isn't declared in the project (an Apple or SDK type)); DarkBlue (`Color` isn't declared in the project (an Apple or SDK type)); DarkCoral (`Color` isn't declared in the project (an Apple or SDK type)); DarkGreen (`Color` isn't declared in the project (an Apple or SDK type)); DarkLilac (`Color` isn't declared in the project (an Apple or SDK type)); DarkMintGreen (`Color` isn't declared in the project (an Apple or SDK type)); DarkPink (`Color` isn't declared in the project (an Apple or SDK type)); DarkPurple (`Color` isn't declared in the project (an Apple or SDK type)); Green (`Color` isn't declared in the project (an Apple or SDK type)); LightBlue (`Color` isn't declared in the project (an Apple or SDK type)); Lilac (`Color` isn't declared in the project (an Apple or SDK type)); MintGreen (`Color` isn't declared in the project (an Apple or SDK type)); Pink (`Color` isn't declared in the project (an Apple or SDK type)); Purple (`Color` isn't declared in the project (an Apple or SDK type)); Red (`Color` isn't declared in the project (an Apple or SDK type)); RedVariant (`Color` isn't declared in the project (an Apple or SDK type)); SleepAwake (`Color` isn't declared in the project (an Apple or SDK type)); SleepAwakeDark (`Color` isn't declared in the project (an Apple or SDK type)); SleepDeep (`Color` isn't declared in the project (an Apple or SDK type)); SleepDeepDark (`Color` isn't declared in the project (an Apple or SDK type)); SleepLight (`Color` isn't declared in the project (an Apple or SDK type)); SleepLightDark (`Color` isn't declared in the project (an Apple or SDK type)); SleepRem (`Color` isn't declared in the project (an Apple or SDK type)); SleepRemDark (`Color` isn't declared in the project (an Apple or SDK type)); White (`Color` isn't declared in the project (an Apple or SDK type)); Yellow (`Color` isn't declared in the project (an Apple or SDK type)); YellowVariant (`Color` isn't declared in the project (an Apple or SDK type)).

## FakeHeartRateDataClasses  _(from `Sources/JetLagged/Screens/FakeHeartRateDataClasses.swift`)_

Generated: `FakeHeartRateDataClasses.kt`

- **[Low]** top-level declarations in Sources/JetLagged/Screens/FakeHeartRateDataClasses.swift: globals → top-level declarations — The top-level declarations of Sources/JetLagged/Screens/FakeHeartRateDataClasses.swift were declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: a default value needing Swift type context (`[`).

## FakeSleepDataClasses  _(from `Sources/JetLagged/Screens/FakeSleepDataClasses.swift`)_

Generated: `FakeSleepDataClasses.kt`

- **[Medium]** top-level declarations in Sources/JetLagged/Screens/FakeSleepDataClasses.swift: globals → top-level declarations — The top-level declarations of Sources/JetLagged/Screens/FakeSleepDataClasses.swift were declared in Kotlin with its stored properties.

## HomeScreenDrawer  _(from `Sources/JetLagged/Screens/HomeScreenDrawer.swift`)_

Generated: `HomeScreenDrawer.kt`

- **[Medium]** DrawerState: enum → enum class — `DrawerState` (from Sources/JetLagged/Screens/HomeScreenDrawer.swift) was declared in Kotlin with its stored properties.
- **[Medium]** Screen: enum → enum class — `Screen` (from Sources/JetLagged/Screens/HomeScreenDrawer.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## JetLaggedHeaderTabs  _(from `Sources/JetLagged/Screens/JetLaggedHeaderTabs.swift`)_

Generated: `JetLaggedHeaderTabs.kt`

- **[Medium]** SleepTab: enum → enum class — `SleepTab` (from Sources/JetLagged/Screens/JetLaggedHeaderTabs.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## JetLaggedHomeScreenViewModel  _(from `Sources/JetLagged/Screens/JetLaggedHomeScreenViewModel.swift`)_

Generated: `JetLaggedHomeScreenViewModel.kt`

- **[Low]** Type not translated (Sources/JetLagged/Screens/JetLaggedHomeScreenViewModel.swift:5) — `JetLaggedHomeScreenViewModel` (an `ObservableObject`) isn't translated — no converted SwiftUI screen holds it as a ViewModel OneNative can write; declare its Kotlin class by hand

## JetLaggedTheme  _(from `Sources/JetLagged/Screens/JetLaggedTheme.swift`)_

Generated: `JetLaggedTheme.kt`

- **[Medium]** JetLaggedExtraColors: struct → data class — `JetLaggedExtraColors` (from Sources/JetLagged/Screens/JetLaggedTheme.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).

## SleepData  _(from `Sources/JetLagged/Screens/SleepData.swift`)_

Generated: `SleepData.kt`

- **[Medium]** SleepType: enum → enum class — `SleepType` (from Sources/JetLagged/Screens/SleepData.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## ThemeClasses  _(from `Sources/JetLagged/Screens/ThemeClasses.swift`)_

Generated: `ThemeClasses.kt`

- **[Medium]** JetLaggedTheme: enum → enum class — `JetLaggedTheme` (from Sources/JetLagged/Screens/ThemeClasses.swift) was declared in Kotlin with its stored properties.

## TypeClasses  _(from `Sources/JetLagged/Screens/TypeClasses.swift`)_

Generated: `TypeClasses.kt`

- **[Low]** top-level declarations in Sources/JetLagged/Screens/TypeClasses.swift: globals → top-level declarations — The top-level declarations of Sources/JetLagged/Screens/TypeClasses.swift were declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: SmallHeadingStyle (`MaterialTextStyle` isn't declared in the project (an Apple or SDK type)); TitleBarStyle (`MaterialTextStyle` isn't declared in the project (an Apple or SDK type)); TitleStyle (`MaterialTextStyle` isn't declared in the project (an Apple or SDK type)); HeadingStyle (`MaterialTextStyle` isn't declared in the project (an Apple or SDK type)); fontFamily (`FontFamily` isn't declared in the project (an Apple or SDK type)); LegendHeadingStyle (`MaterialTextStyle` isn't declared in the project (an Apple or SDK type)).

## TypedExtensions  _(from `Sources/JetLagged/Screens/TypedExtensions.swift`)_

Generated: `TypedExtensions.kt`

- **[Medium]** DrawScope: extension → extension members — `DrawScope` (from Sources/JetLagged/Screens/TypedExtensions.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** SleepType: extension → extension members — `SleepType` (from Sources/JetLagged/Screens/TypedExtensions.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** top-level declarations in Sources/JetLagged/Screens/TypedExtensions.swift: globals → top-level declarations — The top-level declarations of Sources/JetLagged/Screens/TypedExtensions.swift were declared in Kotlin with its stored properties.

## ViewModelTypes  _(from `Sources/JetLagged/Screens/ViewModelTypes.swift`)_

Generated: `ViewModelTypes.kt`

- **[Medium]** HeartRateData: struct → data class — `HeartRateData` (from Sources/JetLagged/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** HeartRateOverallData: struct → data class — `HeartRateOverallData` (from Sources/JetLagged/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** JetLaggedHomeScreenState: struct → data class — `JetLaggedHomeScreenState` (from Sources/JetLagged/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Low]** SleepDayData: struct → data class — `SleepDayData` (from Sources/JetLagged/Screens/ViewModelTypes.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: var sleepScoreEmoji (part of the body has no direct Kotlin spelling). Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Low]** SleepGraphData: struct → data class — `SleepGraphData` (from Sources/JetLagged/Screens/ViewModelTypes.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: var earliestStartHour (part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding)); var latestEndHour (part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding)). Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** SleepPeriod: struct → data class — `SleepPeriod` (from Sources/JetLagged/Screens/ViewModelTypes.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** WellnessData: struct → data class — `WellnessData` (from Sources/JetLagged/Screens/ViewModelTypes.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).

## OneNativeComputed  _(from ``)_

Generated: `OneNativeComputed.kt`

- **[Medium]** Computed properties of a view -> OneNativeComputed — A read-only computed property of a SwiftUI view is a local of its composable delegated to its getter (`val x: T by OneNativeComputed(::xGetter)`), read again on each use as Swift's getter is.

## OneNativeGeometryReader  _(from ``)_

Generated: `OneNativeGeometryReader.kt`

- **[Medium]** GeometryReader -> OneNativeGeometryReader — A `GeometryReader` whose proxy is handed on, or read by its frame or safe area, gives its content a `GeometryProxy` of the same members, in dp.

## OneNativeGeometry  _(from ``)_

Generated: `OneNativeGeometry.kt`

- **[Medium]** CGSize, CGPoint -> OneNativeGeometry — The CoreGraphics values a view computes with, in dp.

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

