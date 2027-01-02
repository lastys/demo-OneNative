# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **61**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** App icon -> AppIcon — The launcher icon @mipmap/ic_launcher was copied as AppIcon.appiconset/AppIcon.png. @mipmap/ic_launcher is an adaptive icon (background and foreground layers), which cannot be composited into the single PNG iOS wants; the legacy PNG is used instead; the largest @mipmap/ic_launcher PNG is 192x192; it was scaled to the 1024x1024 iOS needs, so replace AppIcon.appiconset/AppIcon.png with a sharp one before shipping; the @mipmap/ic_launcher PNG has transparency (an alpha channel); an iOS app icon must be opaque, so it was laid on white.
- **[Medium]** Resource folders not converted — These Android resource folders are of a kind no converter reads (`drawable`, `font`, `layout`, `mipmap`, `navigation`, `values` are), so nothing was generated from them: res/xml: jetnews_glance_appwidget_info.xml; res/xml-v31: jetnews_glance_appwidget_info.xml.
- **[Low]** Declined: app widget — 55 use(s) of app widget, a non-goal (docs/known-non-goals.md), were NOT translated: `app/src/main/java/com/example/jetnews/glance/JetnewsGlanceAppWidgetReceiver.kt:19`, `app/src/main/java/com/example/jetnews/glance/JetnewsGlanceAppWidgetReceiver.kt:20`, `app/src/main/java/com/example/jetnews/glance/ui/Divider.kt:22`, `app/src/main/java/com/example/jetnews/glance/ui/Divider.kt:23`, `app/src/main/java/com/example/jetnews/glance/ui/Divider.kt:24`, `app/src/main/java/com/example/jetnews/glance/ui/Divider.kt:25`, `app/src/main/java/com/example/jetnews/glance/ui/Divider.kt:26`, `app/src/main/java/com/example/jetnews/glance/ui/Divider.kt:27`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:27`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:28`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:29`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:30`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:31`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:32`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:33`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:34`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:35`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:36`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:37`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:38`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:39`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:40`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:41`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:42`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:43`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:44`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:45`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:46`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:47`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:48`, `app/src/main/java/com/example/jetnews/glance/ui/JetnewsGlanceAppWidget.kt:49`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:25`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:26`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:27`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:28`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:29`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:30`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:31`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:32`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:33`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:34`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:35`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:36`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:37`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:38`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:39`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:40`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:41`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:42`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:43`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:44`, `app/src/main/java/com/example/jetnews/glance/ui/Post.kt:45`, `app/src/main/java/com/example/jetnews/glance/ui/theme/Theme.kt:19`, `app/src/main/java/com/example/jetnews/glance/ui/theme/Theme.kt:20`, `app/src/main/java/com/example/jetnews/glance/ui/theme/Type.kt:20`.

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## AppDrawer  _(from `app/src/main/java/com/example/jetnews/ui/AppDrawer.kt`)_

Generated: `AppDrawerView.swift`

- **[Low]** JetNewsLogo view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Icon -> Image — `Icon(painterResource(navigationItem.iconResourceId))` is `Image(navigationItem.iconResourceId)`, the image set the id names, drawn as a template in the icon's colour.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .buttonStyle modifier — Compose's Button has no implicit "plain inside a List row" default the way SwiftUI's List does — an ordinary, unstyled Kotlin Button used as a list row is genuinely filled/prominent, so an explicit .buttonStyle(.borderedProminent) was added here to preserve that appearance (SwiftUI would otherwise render an unstyled Button inside a List plainly by default, losing it) — remove or change this modifier if the row was actually meant to look plain.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — `navigationItems.forEach { ... }` was written as a ForEach — verify the iteration.
- **[Low]** Parser note — `NavigationDrawerItem` was written as a plain-styled Button of its icon and label, on an accent-coloured capsule while selected.
- **[Low]** Parser note — `ModalDrawerSheet` was written as a column of its content; the drawer's width and background are the runtime ModalNavigationDrawer's.
- **[Low]** PreviewAppDrawer: composable not written — The composable `PreviewAppDrawer` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `PreviewAppDrawer`. Write it by hand if the app should show it.

## JetnewsApp  _(from `app/src/main/java/com/example/jetnews/ui/JetnewsApp.kt`)_

Generated: `JetnewsAppView.swift`

- **[Low]** coroutineScope property — Local value `val coroutineScope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `coroutineScope` are at least declared; replace its type and add the real logic manually.
- **[Medium]** JetnewsTheme -> JetnewsThemeView call — `JetnewsTheme(...)` calls another composable in this project that itself got generated as `JetnewsThemeView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `JetnewsThemeView`'s own parameters were generated).
- **[Low]** ModalNavigationDrawer view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** AppDrawer -> AppDrawerView call — `AppDrawer(...)` calls another composable in this project that itself got generated as `AppDrawerView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `AppDrawerView`'s own parameters were generated).
- **[Medium]** AppNavRail -> AppNavRailView call — `AppNavRail(...)` calls another composable in this project that itself got generated as `AppNavRailView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `AppNavRailView`'s own parameters were generated).
- **[Medium]** JetnewsNavDisplay -> JetnewsNavDisplayView call — `JetnewsNavDisplay(...)` calls another composable in this project that itself got generated as `JetnewsNavDisplayView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `JetnewsNavDisplayView`'s own parameters were generated).
- **[Medium]** Parser note — Conditional composable (`if (isExpandedScreen)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** App root -> launched() — The app starts on `JetnewsApp` with what its Activity hands it on a normal launch (opened from its icon: no deep link in the launch intent, the Activity the task's root). A deep link that opens the app on a screen arrives through `.onOpenURL` (`deepLinked(_:)`, when the app declares DeepLinkPattern rows).

## JetnewsNavDisplay  _(from `app/src/main/java/com/example/jetnews/ui/JetnewsNavDisplay.kt`)_

Generated: `JetnewsNavDisplayView.swift`

- **[Medium]** Surface wrapper — Compose's Surface has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color/elevation/shape with environment modifiers (.background(), .shadow(), .clipShape()) manually.
- **[Low]** NavDisplay view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** Parser note — `val currentIsExpandedScreen by rememberUpdatedState(isExpandedScreen)` reads `isExpandedScreen` where `currentIsExpandedScreen` was read (SwiftUI builds its closures again on each redraw).
- **[Low]** Parser note — Navigation 3's scene state (`rememberSceneState`, its scene strategies such as a list-detail layout, `SharedTransitionLayout`, `NavigationBackHandler` and the predictive-back transition of `NavDisplay`) was read as `NavDisplay(entries = navEntries, onBack = onBack)`: SwiftUI's NavigationStack shows one entry at a time and handles back itself; a two-pane list-detail scene on a wide screen is not kept.

## AppNavRail  _(from `app/src/main/java/com/example/jetnews/ui/components/AppNavRail.kt`)_

Generated: `AppNavRailView.swift`

- **[Medium]** NavigationRail composable — Not converted: `NavigationRail` has no entry in OneNative's component catalog, so it was replaced by `EmptyView()` (its arguments and content are not carried over) instead of being written in the source spelling, which does not compile. Rebuild this part by hand.
- **[Low]** Parser note — `navigationItems.forEach { ... }` was written as a ForEach — verify the iteration.
- **[Low]** PreviewAppNavRail: composable not written — The composable `PreviewAppNavRail` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `PreviewAppNavRail`. Write it by hand if the app should show it.

## JetnewsSnackbarHost  _(from `app/src/main/java/com/example/jetnews/ui/components/JetnewsSnackbarHost.kt`)_

Generated: `JetnewsSnackbarHostView.swift`

- **[Low]** Parser note — `snackbar` (a view slot with a default) is left out: the view uses what the default draws.
- **[Low]** Parser note — `systemBarsPadding(...)` was left out: SwiftUI keeps a view inside the safe area by itself.

## HomeScreen  _(from `app/src/main/java/com/example/jetnews/ui/home/HomeScreens.kt`)_

Generated: `HomeScreenView.swift`

- **[Low]** HomeFeedScreen view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** Parser note — `val onErrorDismissState by rememberUpdatedState(onErrorDismiss)` reads `onErrorDismiss` where `onErrorDismissState` was read (SwiftUI builds its closures again on each redraw).
- **[Low]** Parser note — `val onRefreshPostsState by rememberUpdatedState(onRefreshPosts)` reads `onRefreshPosts` where `onRefreshPostsState` was read (SwiftUI builds its closures again on each redraw).
- **[Low]** PreviewHomeListDrawerScreen: composable not written — The composable `PreviewHomeListDrawerScreen` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `PreviewHomeListDrawerScreen`. Write it by hand if the app should show it.
- **[Low]** PreviewHomeListNavRailScreen: composable not written — The composable `PreviewHomeListNavRailScreen` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `PreviewHomeListNavRailScreen`. Write it by hand if the app should show it.

## AuthorAndReadTime  _(from `app/src/main/java/com/example/jetnews/ui/home/PostCards.kt`)_

Generated: `AuthorAndReadTimeView.swift`

- **[Medium]** HStack argument _0 — Not converted: the Compose argument `_0` of `HStack` has no SwiftUI spelling (SwiftUI's stacks take only an alignment and a spacing), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyMedium was mapped to .font(.callout) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Low]** SimplePostPreview: composable not written — The composable `SimplePostPreview` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `SimplePostPreview`. Write it by hand if the app should show it.

## PostCardTop  _(from `app/src/main/java/com/example/jetnews/ui/home/PostCardTop.kt`)_

Generated: `PostCardTopView.swift`

- **[Low]** typography property — Local value `val typography = MaterialTheme.typography` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `typography` are at least declared; replace its type and add the real logic manually.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height(16.dp) was translated to SwiftUI's .frame(height: 16) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.titleLarge was mapped to .font(.title3) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.labelLarge was mapped to .font(.subheadline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodySmall was mapped to .font(.footnote) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Low]** PostCardTopPreviews: composable not written — The composable `PostCardTopPreviews` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `PostCardTopPreviews`. Write it by hand if the app should show it.

## PostCardPopular  _(from `app/src/main/java/com/example/jetnews/ui/home/PostCardYourNetwork.kt`)_

Generated: `PostCardPopularView.swift`

- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .height modifier — Compose's Modifier.height(100.dp) was translated to SwiftUI's .frame(height: 100) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** Text argument overflow — Not converted: the Compose argument `overflow` of `Text` has no SwiftUI spelling (SwiftUI's Text takes only its content as an argument; styling is a modifier), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.headlineSmall was mapped to .font(.title2) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Text argument overflow — Not converted: the Compose argument `overflow` of `Text` has no SwiftUI spelling (SwiftUI's Text takes only its content as an argument; styling is a modifier), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyMedium was mapped to .font(.callout) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodySmall was mapped to .font(.footnote) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .width modifier — Compose's Modifier.width(280.dp) was translated to SwiftUI's .frame(width: 280) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .buttonStyle modifier — Compose's Button has no implicit "plain inside a List row" default the way SwiftUI's List does — an ordinary, unstyled Kotlin Button used as a list row is genuinely filled/prominent, so an explicit .buttonStyle(.borderedProminent) was added here to preserve that appearance (SwiftUI would otherwise render an unstyled Button inside a List plainly by default, losing it) — remove or change this modifier if the row was actually meant to look plain.
- **[Low]** Parser note — `Card` was written as a plain-styled Button holding a VStack clipped to its shape (a Material card's surface colour and elevation have no SwiftUI default).
- **[Low]** PostPreviewParameterProvider: class not written — The class `PostPreviewParameterProvider` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).

## InterestsScreen  _(from `app/src/main/java/com/example/jetnews/ui/interests/InterestsScreen.kt`)_

Generated: `InterestsScreenView.swift`

- **[Medium]** InterestsScreen -> InterestsScreenView call — `InterestsScreen(...)` calls another composable in this project that itself got generated as `InterestsScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `InterestsScreenView`'s own parameters were generated).
- **[Low]** Parser note — `updateSection` (Kotlin's destructured `mutableStateOf`) is written where it is used as a closure that sets the state `currentSection`.
- **[Low]** PreviewInterestsScreenDrawer: composable not written — The composable `PreviewInterestsScreenDrawer` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `PreviewInterestsScreenDrawer`. Write it by hand if the app should show it.
- **[Low]** PreviewInterestsScreenNavRail: composable not written — The composable `PreviewInterestsScreenNavRail` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `PreviewInterestsScreenNavRail`. Write it by hand if the app should show it.
- **[Low]** PreviewTopicsTab: composable not written — The composable `PreviewTopicsTab` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `PreviewTopicsTab`. Write it by hand if the app should show it.
- **[Low]** PreviewPeopleTab: composable not written — The composable `PreviewPeopleTab` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `PreviewPeopleTab`. Write it by hand if the app should show it.
- **[Low]** PreviewPublicationsTab: composable not written — The composable `PreviewPublicationsTab` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `PreviewPublicationsTab`. Write it by hand if the app should show it.

## SelectTopicButton  _(from `app/src/main/java/com/example/jetnews/ui/interests/SelectTopicButton.kt`)_

Generated: `SelectTopicButtonView.swift`

- **[Medium]** Surface wrapper — Compose's Surface has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color/elevation/shape with environment modifiers (.background(), .shadow(), .clipShape()) manually.
- **[Low]** SelectTopicButtonPreviewOff: composable not written — The composable `SelectTopicButtonPreviewOff` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `SelectTopicButtonPreviewOff`. Write it by hand if the app should show it.
- **[Low]** SelectTopicButtonPreviewOn: composable not written — The composable `SelectTopicButtonPreviewOn` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `SelectTopicButtonPreviewOn`. Write it by hand if the app should show it.
- **[Low]** SelectTopicButtonPreviewTemplate: composable not written — The composable `SelectTopicButtonPreviewTemplate` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `SelectTopicButtonPreviewTemplate`. Write it by hand if the app should show it.

## PostContent  _(from `app/src/main/java/com/example/jetnews/ui/post/PostContent.kt`)_

Generated: `PostContentView.swift`

- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** PostHeaderImage view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height(defaultSpacerSize) was translated to SwiftUI's .frame(height: defaultSpacerSize) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.headlineLarge was mapped to .font(.largeTitle) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height(8.dp) was translated to SwiftUI's .frame(height: 8) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyMedium was mapped to .font(.callout) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height(defaultSpacerSize) was translated to SwiftUI's .frame(height: defaultSpacerSize) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** PostMetadata view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** Paragraph view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Parser note — `items(post.paragraphs, ...)` was preserved structurally as ForEach — verify SwiftUI ForEach iteration semantics.
- **[Low]** PreviewPost: composable not written — The composable `PreviewPost` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `PreviewPost`. Write it by hand if the app should show it.

## PostScreen  _(from `app/src/main/java/com/example/jetnews/ui/post/PostScreen.kt`)_

Generated: `PostScreenView.swift`

- **[Medium]** Surface wrapper — Compose's Surface has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color/elevation/shape with environment modifiers (.background(), .shadow(), .clipShape()) manually.
- **[Medium]** .width modifier — Compose's Modifier.width(64.dp) was translated to SwiftUI's .frame(width: 64) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** PostScreen -> PostScreenView call — `PostScreen(...)` calls another composable in this project that itself got generated as `PostScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `PostScreenView`'s own parameters were generated).
- **[Medium]** Surface wrapper — Compose's Surface has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color/elevation/shape with environment modifiers (.background(), .shadow(), .clipShape()) manually.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Parser note — Conditional composable (`if (uiState.loading)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Low]** PreviewPostDrawer: composable not written — The composable `PreviewPostDrawer` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `PreviewPostDrawer`. Write it by hand if the app should show it.
- **[Low]** PreviewPostNavRail: composable not written — The composable `PreviewPostNavRail` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `PreviewPostNavRail`. Write it by hand if the app should show it.

## JetnewsTheme  _(from `app/src/main/java/com/example/jetnews/ui/theme/Theme.kt`)_

Generated: `JetnewsThemeView.swift`

- **[Medium]** content parameter — Compose's trailing-content-lambda parameter `content: @Composable () -> Unit` was recognized as this composable's own child-content builder — the struct was made generic (`<Content: View>`) with `content` declared `@ViewBuilder`; verify every call site now supplies a trailing closure (`JetnewsThemeView { ... }`) instead of passing a value positionally.
- **[Low]** colorScheme property — Local value `val colorScheme =
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val context = LocalContext.current
            if (darkTheme) dynamicDarkColorScheme(context) else dynamicLightColorScheme(context)
        } else {
            if (darkTheme) DarkColors else LightColors
        }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `colorScheme` are at least declared; replace its type and add the real logic manually.
- **[Medium]** MaterialTheme wrapper — Compose's MaterialTheme has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color scheme/typography with environment modifiers (.tint(), custom Font) manually.

## FavoriteButton  _(from `app/src/main/java/com/example/jetnews/ui/utils/JetnewsIcons.kt`)_

Generated: `FavoriteButtonView.swift`

- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.

## NewIntentEffect  _(from `app/src/main/java/com/example/jetnews/ui/utils/NewIntentEffect.kt`)_

Generated: `NewIntentEffectView.swift`

- **[Low]** activity property — Local value `val activity = LocalActivity.current as? ComponentActivity` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `activity` are at least declared; replace its type and add the real logic manually.
- **[Low]** Parser note — `val currentOnNewIntent by rememberUpdatedState(onNewIntent)` reads `onNewIntent` where `currentOnNewIntent` was read (SwiftUI builds its closures again on each redraw).
- **[Low]** Parser note — `DisposableEffect(activity) {
        if (activity == null) return@DisposableEffe…` was not translated — DisposableEffect's body isn't a single bare `onDispose { ... }` block (the only shape OneNative translates, to SwiftUI's .onDisappear) — port the logic manually.

## HomeViewModel  _(from `app/src/main/java/com/example/jetnews/ui/home/HomeViewModel.kt`)_

Generated: `HomeViewModel.swift`

- **[Low]** HomeViewModel: ViewModel → ObservableObject — `HomeViewModel` (from app/src/main/java/com/example/jetnews/ui/home/HomeViewModel.kt) was translated except: `provideFactory()` (a companion object function: the type `PostsRepository` isn't a primitive, collection or type declared in the project). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## InterestsViewModel  _(from `app/src/main/java/com/example/jetnews/ui/interests/InterestsViewModel.kt`)_

Generated: `InterestsViewModel.swift`

- **[Low]** InterestsViewModel: ViewModel → ObservableObject — `InterestsViewModel` (from app/src/main/java/com/example/jetnews/ui/interests/InterestsViewModel.kt) was translated except: `provideFactory()` (a companion object function: the type `InterestsRepository` isn't a primitive, collection or type declared in the project). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8). Also: `selectedTopics` collects `interestsRepository`'s flow for the ViewModel's life: the `SharingStarted.WhileSubscribed` policy has no Swift counterpart (the stream is not stopped when no view reads it); `selectedPeople` collects `interestsRepository`'s flow for the ViewModel's life: the `SharingStarted.WhileSubscribed` policy has no Swift counterpart (the stream is not stopped when no view reads it); `selectedPublications` collects `interestsRepository`'s flow for the ViewModel's life: the `SharingStarted.WhileSubscribed` policy has no Swift counterpart (the stream is not stopped when no view reads it).

## PostViewModel  _(from `app/src/main/java/com/example/jetnews/ui/post/PostViewModel.kt`)_

Generated: `PostViewModel.swift`

- **[Low]** PostViewModel: ViewModel → ObservableObject — `PostViewModel` (from app/src/main/java/com/example/jetnews/ui/post/PostViewModel.kt) was translated except: `provideFactory()` (a companion object function: the type `PostsRepository` isn't a primitive, collection or type declared in the project). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## ViewModelTypes  _(from ``)_

Generated: `ViewModelTypes.swift`

- **[Medium]** ErrorMessage: data class → struct — `ErrorMessage` (from app/src/main/java/com/example/jetnews/utils/ErrorMessage.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** HomeViewModelState: data class → struct — `HomeViewModelState` (from app/src/main/java/com/example/jetnews/ui/home/HomeViewModel.kt) was declared as a Swift struct; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** InterestSection: data class → struct — `InterestSection` (from app/src/main/java/com/example/jetnews/data/interests/InterestsRepository.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** InterestsUiState: data class → struct — `InterestsUiState` (from app/src/main/java/com/example/jetnews/ui/interests/InterestsViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Post: data class → struct — `Post` (from app/src/main/java/com/example/jetnews/model/Post.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** PostUiState: data class → struct — `PostUiState` (from app/src/main/java/com/example/jetnews/ui/post/PostViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** PostsFeed: data class → struct — `PostsFeed` (from app/src/main/java/com/example/jetnews/model/PostsFeed.kt) was declared as a Swift struct; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** TopicSelection: data class → struct — `TopicSelection` (from app/src/main/java/com/example/jetnews/data/interests/InterestsRepository.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Publication: data class → struct — `Publication` (from app/src/main/java/com/example/jetnews/model/Post.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Metadata: data class → struct — `Metadata` (from app/src/main/java/com/example/jetnews/model/Post.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Paragraph: data class → struct — `Paragraph` (from app/src/main/java/com/example/jetnews/model/Post.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** PostAuthor: data class → struct — `PostAuthor` (from app/src/main/java/com/example/jetnews/model/Post.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Markup: data class → struct — `Markup` (from app/src/main/java/com/example/jetnews/model/Post.kt) was declared as a Swift struct with its stored properties.

## ViewModelScope  _(from ``)_

Generated: `ViewModelScope.swift`

No review items — every construct used was a direct, unambiguous mapping.

## AppDependencies  _(from ``)_

Generated: `AppDependencies.swift`

- **[Low]** AppDependencies: crashes when the screen opens — This app crashes when the screen opens: `InterestsRepository` (needed by `InterestsViewModel`) is still a `fatalError` provider: no `@Binds`, `@Provides` or `@Inject constructor` provides `InterestsRepository`; `PostsRepository` (needed by `HomeViewModel`, `PostViewModel`) is still a `fatalError` provider: no `@Binds`, `@Provides` or `@Inject constructor` provides `PostsRepository`. Creating the ViewModel calls `fatalError`; implement each in AppDependencies.swift before running.

## Result  _(from `app/src/main/java/com/example/jetnews/data/Result.kt`)_

Generated: `Result.swift`

- **[Medium]** Success: data class → struct — `Success` (from app/src/main/java/com/example/jetnews/data/Result.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to Result<T>() weren't carried over — reverse interface translation isn't attempted by this pass.

## DeepLinkMatcher  _(from `app/src/main/java/com/example/jetnews/deeplink/util/DeepLinkMatcher.kt`)_

Generated: `DeepLinkMatcher.swift`

- **[Low]** Declaration not translated — `data class DeepLinkMatchResult<...>` isn't translated — its type parameters aren't plain names

## HomeViewModel  _(from `app/src/main/java/com/example/jetnews/ui/home/HomeViewModel.kt`)_

Generated: `HomeViewModelModels.swift`

- **[Low]** Declaration not translated — `data class NoPosts` wasn't translated — one of its constructor parameters (`override val isLoading: Boolean`) isn't a recognized `val`/`var name: Type` shape
- **[Low]** Declaration not translated — `data class HasPosts` wasn't translated — one of its constructor parameters (`override val isLoading: Boolean`) isn't a recognized `val`/`var name: Type` shape

## InterestsScreen  _(from `app/src/main/java/com/example/jetnews/ui/interests/InterestsScreen.kt`)_

Generated: `InterestsScreen.swift`

- **[Medium]** Sections: enum class → enum — `Sections` (from app/src/main/java/com/example/jetnews/ui/interests/InterestsScreen.kt) was declared as a Swift enum with its cases.

## ListDetailScene  _(from `app/src/main/java/com/example/jetnews/ui/navigation/ListDetailScene.kt`)_

Generated: `ListDetailScene.swift`

- **[Low]** Declaration not translated — `data class ListConfiguration` wasn't translated — one of its constructor parameters (`override val modifier: Modifier = Modifier`) isn't a recognized `val`/`var name: Type` shape
- **[Low]** Declaration not translated — `data class DetailConfiguration` wasn't translated — one of its constructor parameters (`override val modifier: Modifier = Modifier`) isn't a recognized `val`/`var name: Type` shape

## NavigationItem  _(from `app/src/main/java/com/example/jetnews/ui/navigation/NavigationItem.kt`)_

Generated: `NavigationItem.swift`

- **[Medium]** NavigationItem: data class → struct — `NavigationItem` (from app/src/main/java/com/example/jetnews/ui/navigation/NavigationItem.kt) was declared as a Swift struct with its stored properties.

## Navigator  _(from `app/src/main/java/com/example/jetnews/ui/navigation/Navigator.kt`)_

Generated: `Navigator.swift`

- **[Medium]** PopUpTo: data class → struct — `PopUpTo` (from app/src/main/java/com/example/jetnews/ui/navigation/Navigator.kt) was declared as a Swift struct with its stored properties.

## PostContent  _(from `app/src/main/java/com/example/jetnews/ui/post/PostContent.kt`)_

Generated: `PostContent.swift`

- **[Medium]** ParagraphStyling: data class → struct — `ParagraphStyling` (from app/src/main/java/com/example/jetnews/ui/post/PostContent.kt) was declared as a Swift struct with its stored properties.

## PostScreen  _(from `app/src/main/java/com/example/jetnews/ui/post/PostScreen.kt`)_

Generated: `PostScreen.swift`

- **[Medium]** PostKey: data class → struct — `PostKey` (from app/src/main/java/com/example/jetnews/ui/post/PostScreen.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to DeepLinkKey weren't carried over — reverse interface translation isn't attempted by this pass; `parent` wasn't carried over — a member with no type annotation isn't a recognized shape.

## InterestsScreenWithTabContentView  _(from `app/src/main/java/com/example/jetnews/ui/interests/InterestsScreen.kt`)_

Generated: `InterestsScreenWithTabContentView.swift`

- **[Low]** context property — Local value `val context = LocalContext.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `context` are at least declared; replace its type and add the real logic manually.
- **[Low]** InterestScreenContent view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Text argument — Compose's `stringResource(...)` has no Swift equivalent — rewrote it to `String(localized:)`; verify the key matches an actual String Catalog entry, and (for the multi-argument form) that the localized format string declares matching `%@`/`%d` placeholders.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.titleLarge was mapped to .font(.title3) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — `CenterAlignedTopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.
- **[Medium]** InterestsScreen(tabContent: ...) -> InterestsScreenWithTabContentView — `InterestsScreen` is declared twice in Kotlin with different parameters; this one, `InterestsScreen(tabContent, currentSection, isExpandedScreen, onTabChange, openDrawer, snackbarHostState)`, is the view `InterestsScreenWithTabContentView`, and the calls with its labels call it.

## PostScreenWithPostView  _(from `app/src/main/java/com/example/jetnews/ui/post/PostScreen.kt`)_

Generated: `PostScreenWithPostView.swift`

- **[Low]** context property — Local value `val context = LocalContext.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `context` are at least declared; replace its type and add the real logic manually.
- **[Low]** FunctionalityNotAvailablePopup view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** ZStack argument _0 — Not converted: the Compose argument `_0` of `ZStack` has no SwiftUI spelling (SwiftUI's stacks take only an alignment and a spacing), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Low]** PostScreenContent view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** FavoriteButton view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** BookmarkButton view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** ShareButton view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** TextSettingsButton view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** PostTopBar view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** Root view wrapping — Multiple top-level views were wrapped in a VStack since SwiftUI requires a single root view — verify this is the intended layout.
- **[Medium]** Parser note — Conditional composable (`if (showUnimplementedActionDialog)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional composable (`if (isExpandedScreen)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Low]** Parser note — `windowInsetsPadding(...)` was left out: SwiftUI keeps a view inside the safe area by itself.
- **[Medium]** PostScreen(post: ...) -> PostScreenWithPostView — `PostScreen` is declared twice in Kotlin with different parameters; this one, `PostScreen(post, isExpandedScreen, onBack, isFavorite, onToggleFavorite, modifier, lazyListState)`, is the view `PostScreenWithPostView`, and the calls with its labels call it.

## HomeScreens  _(from `app/src/main/java/com/example/jetnews/ui/home/HomeScreens.kt`)_

Generated: `HomeScreensClasses.swift`

- **[Medium]** HomeScreen -> HomeScreenView call — `HomeScreen(...)` calls another composable in this project that itself got generated as `HomeScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeScreenView`'s own parameters were generated).
- **[Low]** Parser note — `homeViewModel` is a ViewModel this view owns (`@StateObject`), built as `HomeViewModel.provideFactory(...)` built it.
- **[Medium]** Surface wrapper — Compose's Surface has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color/elevation/shape with environment modifiers (.background(), .shadow(), .clipShape()) manually.
- **[Medium]** Text argument — Compose's `stringResource(...)` has no Swift equivalent — rewrote it to `String(localized:)`; verify the key matches an actual String Catalog entry, and (for the multi-argument form) that the localized format string declares matching `%@`/`%d` placeholders.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.labelLarge was mapped to .font(.subheadline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Low]** HomeScreenWithList view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** PostList view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** LoadingContent view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** FullScreenLoading view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:), plain when its label has the text's colour; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** ZStack argument _0 — Not converted: the Compose argument `_0` of `ZStack` has no SwiftUI spelling (SwiftUI's stacks take only an alignment and a spacing), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Low]** LoadingContent argument — Kotlin's `when` expression has no Swift equivalent — copied through as-is; rewrite manually as an if/else chain (Swift's switch is a statement, not an expression, so it can't be substituted directly).
- **[Medium]** Scaffold padding `innerPadding` — The Scaffold's content padding `innerPadding` is zero insets here: the bars are `.safeAreaInset`s, which already keep the content clear of them (a ScrollView or List is inset by its safe area). Check the content that receives it does not need the bars' heights.
- **[Low]** HomeTopAppBar view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** JetnewsSnackbarHost -> JetnewsSnackbarHostView call — `JetnewsSnackbarHost(...)` calls another composable in this project that itself got generated as `JetnewsSnackbarHostView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `JetnewsSnackbarHostView`'s own parameters were generated).
- **[Medium]** LaunchedEffect in a branch -> an invisible view with .task — A `LaunchedEffect` inside a branch that holds no view of its own is attached to an invisible view (`Color.clear.frame(width: 0, height: 0)`) in that branch: it starts when the branch appears and is cancelled when it goes away, as the effect is in Compose; it starts again when `errorMessageText` changes (only the effect's first key is watched).
- **[Medium]** Root view wrapping — Multiple top-level views were wrapped in a VStack since SwiftUI requires a single root view — verify this is the intended layout.
- **[Low]** Parser note — `val onErrorDismissState by rememberUpdatedState(onErrorDismiss)` reads `onErrorDismiss` where `onErrorDismissState` was read (SwiftUI builds its closures again on each redraw).
- **[Low]** Parser note — `val onRefreshPostsState by rememberUpdatedState(onRefreshPosts)` reads `onRefreshPosts` where `onRefreshPostsState` was read (SwiftUI builds its closures again on each redraw).
- **[Medium]** Parser note — Conditional composable (`if (uiState.errorMessages.isNotEmpty())`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** HomeSearch view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** PostListTopSection view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** PostListSimpleSection view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** PostListPopularSection view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** PostListHistorySection view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Parser note — Conditional composable (`if (showExpandedSearch)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional composable (`if (postsFeed.recommendedPosts.isNotEmpty())`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional composable (`if (postsFeed.popularPosts.isNotEmpty() && !showExpandedSearch)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional composable (`if (postsFeed.recentPosts.isNotEmpty())`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** context property — Local value `val context = LocalContext.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `context` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Low]** keyboardController property — Local value `val keyboardController = LocalSoftwareKeyboardController.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `keyboardController` are at least declared; replace its type and add the real logic manually.
- **[Medium]** OutlinedTextField -> TextField — Compose's OutlinedTextField(value:, onValueChange:, label:) was translated to SwiftUI's TextField(_:text:) — verify the binding writes back correctly and the label text matches (onValueChange's body wasn't re-parsed; only a plain `= it` assignment is assumed).
- **[Low]** .onSubmit modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Low]** .submitLabel modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Low]** Parser note — `.interceptKey(Key.Enter) { ... }` was written as `.onSubmit { ... }` (a text field's Enter key); hiding the keyboard and clearing the focus are what a submit does already.
- **[Low]** context property — Local value `val context = LocalContext.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `context` are at least declared; replace its type and add the real logic manually.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — `CenterAlignedTopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions; not kept: scrollBehavior.
- **[Medium]** emptyContent parameter — Compose's trailing-content-lambda parameter `emptyContent: @Composable () -> Unit` was recognized as this composable's own child-content builder — the struct was made generic (`<Content: View, Content2: View>`) with `emptyContent` declared `@ViewBuilder`; verify every call site now supplies a trailing closure (`LoadingContentView { ... }`) instead of passing a value positionally.
- **[Low]** refreshState property — Local value `val refreshState = rememberPullToRefreshState()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `refreshState` are at least declared; replace its type and add the real logic manually.
- **[Low]** emptyContent view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .refreshable modifier — Compose's PullToRefreshBox(isRefreshing:, onRefresh:) wrapping this view was rewritten to SwiftUI's .refreshable { ... } — verify the refresh body's async/suspend behavior; the synthesized isRefreshing/coroutine-scope state from the original Compose source may be left behind as an unused @State property or a stale "not translated" note elsewhere in this file — harmless to compilation, safe to delete.
- **[Medium]** Parser note — Conditional composable (`if (empty)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Low]** Parser note — `PullToRefreshBox` is its content with `.refreshable` (SwiftUI's pull to refresh, with its own indicator); `isRefreshing`, `state` and `indicator` are left out.
- **[Low]** PostCardHistory view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** PostListDivider view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** Parser note — `posts.forEach { ... }` was written as a ForEach — verify the iteration.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.titleLarge was mapped to .font(.title3) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** ScrollView view — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** PostCardPopular -> PostCardPopularView call — `PostCardPopular(...)` calls another composable in this project that itself got generated as `PostCardPopularView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `PostCardPopularView`'s own parameters were generated).
- **[Low]** .fixedSize modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height(16.dp) was translated to SwiftUI's .frame(height: 16) — the standard fixed single-axis size idiom on each platform.
- **[Low]** PostListDivider view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Parser note — `for (post in posts)` loop was preserved structurally — verify SwiftUI ForEach iteration semantics.
- **[Low]** Parser note — `Modifier.horizontalScroll(...)` on `HStack` was written as a ScrollView(.horizontal) holding it.
- **[Low]** PostCardSimple view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** PostListDivider view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** Parser note — `posts.forEach { ... }` was written as a ForEach — verify the iteration.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.titleMedium was mapped to .font(.headline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** PostCardTop -> PostCardTopView call — `PostCardTop(...)` calls another composable in this project that itself got generated as `PostCardTopView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `PostCardTopView`'s own parameters were generated).
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Low]** PostListDivider view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Root view wrapping — Multiple top-level views were wrapped in a VStack since SwiftUI requires a single root view — verify this is the intended layout.
- **[Medium]** submitSearch: top-level function → func — `submitSearch` (from app/src/main/java/com/example/jetnews/ui/home/HomeScreens.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.

## InterestsScreen  _(from `app/src/main/java/com/example/jetnews/ui/interests/InterestsScreen.kt`)_

Generated: `InterestsScreenClasses.swift`

- **[Medium]** InterestsScreen -> InterestsScreenView call — `InterestsScreen(...)` calls another composable in this project that itself got generated as `InterestsScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `InterestsScreenView`'s own parameters were generated).
- **[Low]** Parser note — `interestsViewModel` is a ViewModel this view owns (`@StateObject`), built as `InterestsViewModel.provideFactory(...)` built it.
- **[Medium]** TabContent: class → class — `TabContent` (from app/src/main/java/com/example/jetnews/ui/interests/InterestsScreen.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** rememberTabContent: top-level function → func — `rememberTabContent` (from app/src/main/java/com/example/jetnews/ui/interests/InterestsScreen.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.
- **[Medium]** VStack argument _0 — Not converted: the Compose argument `_0` of `VStack` has no SwiftUI spelling (SwiftUI's stacks take only an alignment and a spacing), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Low]** InterestsTabRow view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity, alignment: .top) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Low]** InterestsTabRowContent view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** ScrollView view — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Low]** InterestsTabRowContent view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** Parser note — `when (isExpandedScreen) { ... }` was written as an if / else if chain — verify each branch's condition.
- **[Low]** Parser note — `PrimaryTabRow` was written as its tabs in an HStack filling the width; each tab shows its own selection; not kept: contentColor.
- **[Low]** Parser note — `PrimaryScrollableTabRow` was written as its tabs in an HStack in a horizontal ScrollView; each tab shows its own selection; not kept: contentColor, edgePadding.
- **[Medium]** ScrollView view — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Low]** .accessibilityAddTraits modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.titleMedium was mapped to .font(.headline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Low]** InterestsAdaptiveContentLayout view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** TopicItem view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — `sections.forEach { (section, topics) -> ... }` was written as a ForEach whose names are the element's title, interests — verify the iteration.
- **[Low]** Parser note — `topics.forEach { ... }` was written as a ForEach — verify the iteration.
- **[Low]** Parser note — `Modifier.verticalScroll(...)` on `VStack` was written as a ScrollView(.vertical) holding it.
- **[Medium]** ScrollView view — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Low]** InterestsAdaptiveContentLayout view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** TopicItem view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — `topics.forEach { ... }` was written as a ForEach — verify the iteration.
- **[Low]** Parser note — `Modifier.verticalScroll(...)` on `InterestsAdaptiveContentLayout` was written as a ScrollView(.vertical) holding it.
- **[Medium]** content parameter — Compose's trailing-content-lambda parameter `content: @Composable () -> Unit` was recognized as this composable's own child-content builder — the struct was made generic (`<Content: View>`) with `content` declared `@ViewBuilder`; verify every call site now supplies a trailing closure (`InterestsAdaptiveContentLayoutView { ... }`) instead of passing a value positionally.
- **[Low]** itemWidth property — Local value `val itemWidth = if (columns == 1) {
            outerConstraints.maxWidth
        } else {
            val maxWidthWithSpaces = outerConstraints.maxWidth - (columns - 1) * itemSpacingPx
            (maxWidthWithSpaces / columns).coerceIn(0, itemMaxWidthPx)
        }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `itemWidth` are at least declared; replace its type and add the real logic manually.
- **[Low]** placeables property — Local value `val placeables = measurables.mapIndexed { index, measureable ->
            val placeable = measureable.measure(itemConstraints)
            // Update the height for each row
            val row = index.floorDiv(columns)
            rowHeights[row] = max(rowHeights[row], placeable.height)
            placeable
        }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `placeables` are at least declared; replace its type and add the real logic manually.
- **[Low]** Parser note — Parsing stopped partway through a composable body — the remainder was copied verbatim for manual review.
- **[Low]** Parser note — A custom `Layout { measurables, constraints -> ... }` is not converted (its measure policy is code): its children are stacked in a column.
- **[Medium]** ForEach item identity — Compose's `items(..., key = { it.offset })` key selector was translated to `ForEach(..., id: \.offset)` — verify `offset` is Hashable and uniquely identifies each item.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.titleMedium was mapped to .font(.headline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .overlay modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .buttonStyle modifier — Compose's Button has no implicit "plain inside a List row" default the way SwiftUI's List does — an ordinary, unstyled Kotlin Button used as a list row is genuinely filled/prominent, so an explicit .buttonStyle(.borderedProminent) was added here to preserve that appearance (SwiftUI would otherwise render an unstyled Button inside a List plainly by default, losing it) — remove or change this modifier if the row was actually meant to look plain.
- **[Low]** Parser note — `tabContent.forEachIndexed { ... }` was written as a ForEach — verify the iteration.
- **[Low]** Parser note — `paddingFromBaseline(...)` was written as padding at the view's edge (SwiftUI pads from the edge, not from the text's baseline): the text sits a little lower than in Compose.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(56.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .cornerRadius modifier — Compose's clip(RoundedCornerShape(4.dp)) was translated to .cornerRadius(4) — verify the radius value/unit round-tripped correctly.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.titleMedium was mapped to .font(.headline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .width modifier — Compose's Modifier.width(16.dp) was translated to SwiftUI's .frame(width: 16) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** SelectTopicButton -> SelectTopicButtonView call — `SelectTopicButton(...)` calls another composable in this project that itself got generated as `SelectTopicButtonView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `SelectTopicButtonView`'s own parameters were generated).
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Low]** .accessibilityAddTraits modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.

## PostScreen  _(from `app/src/main/java/com/example/jetnews/ui/post/PostScreen.kt`)_

Generated: `PostScreenClasses.swift`

- **[Medium]** PostScreen -> PostScreenView call — `PostScreen(...)` calls another composable in this project that itself got generated as `PostScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `PostScreenView`'s own parameters were generated).
- **[Low]** Parser note — `postViewModel` is a ViewModel this view owns (`@StateObject`), built as `PostViewModel.provideFactory(...)` built it.
- **[Medium]** sharePost: top-level function → func — `sharePost` (from app/src/main/java/com/example/jetnews/ui/post/PostScreen.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.
- **[Medium]** navigationIconContent parameter — Compose's trailing-content-lambda parameter `navigationIconContent: @Composable () -> Unit` was recognized as this composable's own child-content builder — the struct was made generic (`<Content: View, Content2: View>`) with `navigationIconContent` declared `@ViewBuilder`; verify every call site now supplies a trailing closure (`PostScreenContentView { ... }`) instead of passing a value positionally.
- **[Medium]** PostContent -> PostContentView call — `PostContent(...)` calls another composable in this project that itself got generated as `PostContentView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `PostContentView`'s own parameters were generated).
- **[Medium]** Scaffold padding `innerPadding` — The Scaffold's content padding `innerPadding` is zero insets here: the bars are `.safeAreaInset`s, which already keep the content clear of them (a ScrollView or List is inset by its safe area). Check the content that receives it does not need the bars' heights.
- **[Low]** TopAppBar view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** bottomBarContent view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Surface wrapper — Compose's Surface has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color/elevation/shape with environment modifiers (.background(), .shadow(), .clipShape()) manually.
- **[Medium]** FavoriteButton -> FavoriteButtonView call — `FavoriteButton(...)` calls another composable in this project that itself got generated as `FavoriteButtonView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `FavoriteButtonView`'s own parameters were generated).
- **[Low]** BookmarkButton view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** ShareButton view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** TextSettingsButton view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** .overlay modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** navigationIconContent parameter — Compose's trailing-content-lambda parameter `navigationIconContent: @Composable () -> Unit` was recognized as this composable's own child-content builder — the struct was made generic (`<Content: View>`) with `navigationIconContent` declared `@ViewBuilder`; verify every call site now supplies a trailing closure (`TopAppBarView { ... }`) instead of passing a value positionally.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(36.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** Text argument — Compose's `stringResource(...)` has no Swift equivalent — rewrote it to `String(localized:)`; verify the key matches an actual String Catalog entry, and (for the multi-argument form) that the localized format string declares matching `%@`/`%d` placeholders.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.labelLarge was mapped to .font(.subheadline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — `CenterAlignedTopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions; not kept: scrollBehavior.

## AppContainerImpl  _(from `app/src/main/java/com/example/jetnews/data/AppContainerImpl.kt`)_

Generated: `AppContainerImplClasses.swift`

- **[Medium]** AppContainer: class → class — `AppContainer` (from app/src/main/java/com/example/jetnews/data/AppContainerImpl.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** AppContainerImpl: class → class — `AppContainerImpl` (from app/src/main/java/com/example/jetnews/data/AppContainerImpl.kt) was declared in Swift because the generated Swift refers to it.

## HomeViewModel  _(from `app/src/main/java/com/example/jetnews/ui/home/HomeViewModel.kt`)_

Generated: `HomeViewModelClasses.swift`

- **[Medium]** HomeUiState: sealed class → enum — `HomeUiState` (from app/src/main/java/com/example/jetnews/ui/home/HomeViewModel.kt) was declared in Swift because the generated Swift refers to it.

## NavigationState  _(from `app/src/main/java/com/example/jetnews/ui/navigation/NavigationState.kt`)_

Generated: `NavigationStateClasses.swift`

- **[Medium]** NavigationState: class → class — `NavigationState` (from app/src/main/java/com/example/jetnews/ui/navigation/NavigationState.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** rememberNavigationState: top-level function → func — `rememberNavigationState` (from app/src/main/java/com/example/jetnews/ui/navigation/NavigationState.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.

## Navigator  _(from `app/src/main/java/com/example/jetnews/ui/navigation/Navigator.kt`)_

Generated: `NavigatorClasses.swift`

- **[Medium]** Navigator: class → class — `Navigator` (from app/src/main/java/com/example/jetnews/ui/navigation/Navigator.kt) was declared in Swift because the generated Swift refers to it.

## JetnewsApp  _(from `app/src/main/java/com/example/jetnews/ui/JetnewsApp.kt`)_

Generated: `JetnewsAppClasses.swift`

- **[Medium]** rememberSizeAwareDrawerState: top-level function → func — `rememberSizeAwareDrawerState` (from app/src/main/java/com/example/jetnews/ui/JetnewsApp.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.

## JetnewsIcons  _(from `app/src/main/java/com/example/jetnews/ui/utils/JetnewsIcons.kt`)_

Generated: `JetnewsIconsClasses.swift`

- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .accessibilityHint modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .buttonStyle modifier — Compose's Button has no implicit "plain inside a List row" default the way SwiftUI's List does — an ordinary, unstyled Kotlin Button used as a list row is genuinely filled/prominent, so an explicit .buttonStyle(.borderedProminent) was added here to preserve that appearance (SwiftUI would otherwise render an unstyled Button inside a List plainly by default, losing it) — remove or change this modifier if the row was actually meant to look plain.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.

## AppDrawer  _(from `app/src/main/java/com/example/jetnews/ui/AppDrawer.kt`)_

Generated: `AppDrawerClasses.swift`

- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .width modifier — Compose's Modifier.width(8.dp) was translated to SwiftUI's .frame(width: 8) — the standard fixed single-axis size idiom on each platform.

## PostContent  _(from `app/src/main/java/com/example/jetnews/ui/post/PostContent.kt`)_

Generated: `PostContentClasses.swift`

- **[Low]** BulletParagraph view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** CodeBlockParagraph view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** .font modifier — `textStyle.merge(paragraphStyle)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Low]** .font modifier — `textStyle` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Low]** Parser note — `when (paragraph.type) { ... }` was written as an if / else if chain — verify each branch's condition.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(40.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .width modifier — Compose's Modifier.width(8.dp) was translated to SwiftUI's .frame(width: 8) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.labelLarge was mapped to .font(.subheadline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodySmall was mapped to .font(.footnote) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Low]** .accessibilityElement modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** defaultSpacerSize: top-level val → let — `defaultSpacerSize` (from app/src/main/java/com/example/jetnews/ui/post/PostContent.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** paragraphToAnnotatedString: top-level function → func — `paragraphToAnnotatedString` (from app/src/main/java/com/example/jetnews/ui/post/PostContent.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** .alignBy modifier declined — Declined (no iOS form): `alignBy` (`.alignBy({ 9.sp.roundToPx() })`) is a Compose modifier with no SwiftUI form: it is a comment where it stood in the modifier chain, and the view is drawn without it.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .alignBy modifier declined — Declined (no iOS form): `alignBy` (`.alignBy(FirstBaseline)`) is a Compose modifier with no SwiftUI form: it is a comment where it stood in the modifier chain, and the view is drawn without it.
- **[Low]** .font modifier — `textStyle.merge(paragraphStyle)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** Surface wrapper — Compose's Surface has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color/elevation/shape with environment modifiers (.background(), .shadow(), .clipShape()) manually.
- **[Low]** .font modifier — `textStyle.merge(paragraphStyle)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.

## NavigationItem  _(from `app/src/main/java/com/example/jetnews/ui/navigation/NavigationItem.kt`)_

Generated: `NavigationItemClasses.swift`

- **[Medium]** NAVIGATION_ITEMS: top-level val → let — `NAVIGATION_ITEMS` (from app/src/main/java/com/example/jetnews/ui/navigation/NavigationItem.kt) was declared in Swift because the generated Swift refers to it.

## PostsData  _(from `app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt`)_

Generated: `PostsDataClasses.swift`

- **[Medium]** publication: top-level val → let — `publication` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** posts: top-level val → let — `posts` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** post1: top-level val → let — `post1` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** post2: top-level val → let — `post2` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** post3: top-level val → let — `post3` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** post4: top-level val → let — `post4` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** post5: top-level val → let — `post5` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** post6: top-level val → let — `post6` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** androidstudioteam: top-level val → let — `androidstudioteam` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** florina: top-level val → let — `florina` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** jose: top-level val → let — `jose` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** manuel: top-level val → let — `manuel` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** paragraphsPost1: top-level val → let — `paragraphsPost1` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** paragraphsPost2: top-level val → let — `paragraphsPost2` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** paragraphsPost3: top-level val → let — `paragraphsPost3` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** paragraphsPost4: top-level val → let — `paragraphsPost4` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** paragraphsPost5: top-level val → let — `paragraphsPost5` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** paragraphsPost6: top-level val → let — `paragraphsPost6` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** pietro: top-level val → let — `pietro` (from app/src/main/java/com/example/jetnews/data/posts/impl/PostsData.kt) was declared in Swift because the generated Swift refers to it.

## FakeInterestsRepository  _(from `app/src/main/java/com/example/jetnews/data/interests/impl/FakeInterestsRepository.kt`)_

Generated: `FakeInterestsRepositoryClasses.swift`

- **[Medium]** FakeInterestsRepository: class → class — `FakeInterestsRepository` (from app/src/main/java/com/example/jetnews/data/interests/impl/FakeInterestsRepository.kt) was declared in Swift because the generated Swift refers to it.

## FakePostsRepository  _(from `app/src/main/java/com/example/jetnews/data/posts/impl/FakePostsRepository.kt`)_

Generated: `FakePostsRepositoryClasses.swift`

- **[Medium]** FakePostsRepository: class → class — `FakePostsRepository` (from app/src/main/java/com/example/jetnews/data/posts/impl/FakePostsRepository.kt) was declared in Swift because the generated Swift refers to it.

## PostCards  _(from `app/src/main/java/com/example/jetnews/ui/home/PostCards.kt`)_

Generated: `PostCardsClasses.swift`

- **[Low]** PostImage view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.labelMedium was mapped to .font(.caption) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Low]** PostTitle view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** AuthorAndReadTime -> AuthorAndReadTimeView call — `AuthorAndReadTime(...)` calls another composable in this project that itself got generated as `AuthorAndReadTimeView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `AuthorAndReadTimeView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** AlertDialog -> .alert — Compose's conditionally-shown AlertDialog was rewritten to SwiftUI's .alert(_:isPresented:) — verify each button's action/label.
- **[Low]** PostImage view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** PostTitle view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** AuthorAndReadTime -> AuthorAndReadTimeView call — `AuthorAndReadTime(...)` calls another composable in this project that itself got generated as `AuthorAndReadTimeView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `AuthorAndReadTimeView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Low]** BookmarkButton view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .accessibilityHidden modifier — SwiftUI's .accessibilityHidden(true) <-> Compose's Modifier.clearAndSetSemantics {} (which removes this node and its children from the accessibility tree entirely) — .accessibilityHidden(false) has no Compose equivalent to apply (nodes are already visible to accessibility by default) and is dropped with its own note rather than emitting a no-op modifier. Swift source direction only, same reasoning as accessibilityLabel.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Low]** .accessibilityAction modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** Text argument overflow — Not converted: the Compose argument `overflow` of `Text` has no SwiftUI spelling (SwiftUI's Text takes only its content as an argument; styling is a modifier), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.titleMedium was mapped to .font(.headline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.

## BlockingFakePostsRepository  _(from `app/src/main/java/com/example/jetnews/data/posts/impl/BlockingFakePostsRepository.kt`)_

Generated: `BlockingFakePostsRepositoryNotWritten.swift`

- **[Low]** BlockingFakePostsRepository: class not written — The class `BlockingFakePostsRepository` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).

## DeepLinkRequest  _(from `app/src/main/java/com/example/jetnews/deeplink/util/DeepLinkRequest.kt`)_

Generated: `DeepLinkRequestNotWritten.swift`

- **[Low]** DeepLinkRequest: class not written — The class `DeepLinkRequest` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).

## KeyDecoder  _(from `app/src/main/java/com/example/jetnews/deeplink/util/KeyDecoder.kt`)_

Generated: `KeyDecoderNotWritten.swift`

- **[Low]** KeyDecoder: class not written — The class `KeyDecoder` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).

## OneNativeNavigation3  _(from ``)_

Generated: `OneNativeNavigation3.swift`

- **[Medium]** Navigation 3 -> OneNativeNavigation3.swift — The app keeps its own Navigation 3 state, so its Swift uses Navigation 3's model, given in OneNativeNavigation3.swift: a key is any Hashable value (`NavKey` is `AnyHashable`), `NavBackStack` and `MutableState` tell the views that show them when they change, `entryProvider` / `entry(T.self)` choose a key's view by its type, and `NavDisplay` shows the entries as a NavigationStack whose pops call `onBack`. A list-detail scene (two panes on a wide screen) is part of it; entry decorators, transitions and predictive back are not. Not run on a device.

## OneNativeComposeState  _(from ``)_

Generated: `OneNativeComposeState.swift`

- **[Low]** Compose state holders -> OneNativeComposeState.swift — The app keeps Compose's state holders (LazyListState, DrawerState, TopAppBarState, a top app bar's scroll behavior); OneNativeComposeState.swift gives them in Swift so the code that holds, passes and reads them keeps its shape. They only hold values: SwiftUI's List does not scroll to `firstVisibleItemIndex`, a drawer is not opened by `drawerState.open()`, and the navigation bar collapses on its own. Connect each one to its SwiftUI counterpart (ScrollViewReader, a presented sidebar, the toolbar) where the app relies on it.

## OneNativeTextField  _(from ``)_

Generated: `OneNativeTextField.swift`

- **[Medium]** TextFieldState -> OneNativeTextField.swift — The app uses Compose's state-based text field: OneNativeTextField.swift gives `TextFieldState` (`text`, `clearText()`), `TextFieldLineLimits`, `KeyboardOptions` / `ImeAction` (the keyboard's action key), `Icon` and `StateTextField`, the view the field is written as. The field is drawn as an outlined box; Material's exact look is not copied. Not run on a device.

## OneNativeMaterial  _(from ``)_

Generated: `OneNativeMaterial.swift`

- **[Medium]** MaterialTheme -> OneNativeMaterial.swift — The app reads Material 3's theme in code (`MaterialTheme.colorScheme`, `.typography`, `.shapes`) or uses `FilledIconButton`; OneNativeMaterial.swift gives them in Swift with the baseline Material 3 light colours, type scale and shapes. The app's own theme colours (its Theme.kt) are not read: replace the values there to match. Not run on a device.

## OneNativeRichText  _(from ``)_

Generated: `OneNativeRichText.swift`

- **[Medium]** AnnotatedString -> OneNativeRichText.swift — The app builds Compose's styled text; OneNativeRichText.swift gives `AnnotatedString` (the text and its spans by offset), `SpanStyle`, `FontStyle`, `TextDecoration`, `FontFamily` and `Text(annotatedString)`, shown as an `AttributedString`: bold, italic, monospace, underline, strike-through, colour and background are carried; font size and family of a span, links (`LinkAnnotation`) and `ParagraphStyle` are not. Not run on a device.

## OneNativeFlows  _(from ``)_

Generated: `OneNativeFlows.swift`

- **[Medium]** MutableStateFlow -> OneNativeFlows.swift — A class of the app keeps its state in Kotlin's MutableStateFlow; OneNativeFlows.swift gives it in Swift: `value`, `update { }`, and `stream`, an AsyncStream of the value now and of each change (what the app's ViewModels collect). Not run on a device.

## KotlinExtensions  _(from ``)_

Generated: `KotlinExtensions.swift`

- **[Medium]** Collection extensions -> KotlinExtensions.swift — The project's extension functions on Kotlin collections (addOrRemove, IllegalArgumentException, IllegalStateException) are methods of extensions of the Swift collections.

## ProjectExtensions  _(from ``)_

Generated: `ProjectExtensions.swift`

- **[Low]** Extensions of project types -> ProjectExtensions.swift — The Kotlin extension properties and functions of MaterialColorScheme, ParagraphType, Markup, LazyListState are written as Swift extensions because the generated Swift calls them. A body that could not be translated is a `fatalError` stub with its Kotlin as a comment.

## OneNativeStrings  _(from `res/values`)_

Generated: `OneNativeStrings.swift`

- **[Medium]** strings.xml -> Localizable.xcstrings + OneNativeStrings.swift — The app's `stringResource(...)` calls read an Xcode String Catalog (Localizable.xcstrings, from res/values*/strings.xml; the default values are the `en` source language) through OneNativeStrings; format arguments (%s, %d, ...) become %@ / %ld, and an argument of a %s is written `String(describing:)`. Check an argument of a %d is an integer.

