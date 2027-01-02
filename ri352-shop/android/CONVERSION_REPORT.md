# OneNative Conversion Report

Target platform: **Android**
Screens converted: **1**
Screens found but not yet supported: **1**

## Found but not yet supported

OneNative saw these files and recognized what they are, but doesn't translate them yet — nothing was generated for them (they were not silently skipped; see `LOW_CONFIDENCE_CASES.md`, item H8, for the roadmap):

- `AppDelegate.swift` (**AppDelegate**) — AppDelegate — OneNative doesn't translate app-launch/foreground/background lifecycle events yet (didFinishLaunchingWithOptions, applicationDidBecomeActive, etc.). See LOW_CONFIDENCE_CASES.md, item J1, for the roadmap.

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** Notification routing (UNUserNotificationCenterDelegate.didReceive) — The notification tap handler was translated to a generated NotificationRouting.kt: `NotificationRouting.pendingIntent(context, data)` maps the payload (`orderId` -> orderDetail, `ticket` -> ticket, `type` -> promo) to the deep-link URI `shop://notification/...` (each route got a matching navDeepLink and the manifest an intent-filter), and wraps it in a PendingIntent built with TaskStackBuilder so the NavHost opens the screen with its back stack. POST_NOTIFICATIONS was added to the manifest. Generated starter code: AppFirebaseMessagingService (shows a tappable notification for a data message whose payload names a screen, via NotificationRouting.pendingIntent), NotificationChannels (the default channel + a `RequestNotificationPermission()` composable — call it once from your root composable for the Android 13+ runtime permission) and the manifest <service> entry. Manual steps that stay yours: the Firebase project (google-services.json + the google-services Gradle plugin), your notification icon (a placeholder is used), and the server payload contract (the same keys the iOS handler reads).

## ContentView  _(from `ContentView.swift`)_

Generated: `ContentViewScreen.kt`

- **[Medium]** path initial value — Kotlin has no bracket array-literal syntax — rewrote Swift's `[e1, e2, ...]` to `listOf(e1, e2, ...)`; verify the element type is inferred correctly.
- **[Medium]** NavigationStack -> NavHost — SwiftUI's NavigationStack + .navigationDestination(for:) switch was translated into a NavHost with one composable("...") route per switch case — verify the graph shape (start route, nesting) matches; path.append(...)/removeLast() calls are reported separately.
- **[Medium]** NavigationStack root content -> route — The NavigationStack's own body (its content before .navigationDestination(for:)) has no Compose equivalent — a NavHost has no separate "initial content" slot, every screen including the start screen must be a registered route — so it was synthesized as its own composable("root") route and set as the startDestination; verify that route id doesn't collide with a real route your app navigates to elsewhere.
- **[Medium]** Route arguments — A Route case's associated values were translated to a Compose path template (composable("x/{arg}")); each value is typed from the route enum's case declaration (Int/Int64/Float/Bool/Double/String, optional or defaulted values in the ?name={name} query) with a matching navArgument and getter, and otherwise read as a String — verify the type matches and fix if not. path.append(Route.x(arg: value)) calls that pass argument values are matched against this route and translated too — see the navigate() call notes below for each trigger's own result.
- **[Medium]** .onOpenURL -> navDeepLink — SwiftUI's .onOpenURL handler was translated to navDeepLink pattern(s) "shop://notification/orderDetail/{id}" on the "orderDetail" route, and the URL scheme was registered in AndroidManifest.xml. Two behavior differences: a link opened from another app starts this NavHost's back stack over (start destination, then the linked screen) instead of pushing onto the current screen as iOS does; and only a NavHost the app's launch screen composes receives links.
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** .onOpenURL -> navDeepLink — SwiftUI's .onOpenURL handler was translated to navDeepLink pattern(s) "shop://notification/ticket/{number}" on the "ticket" route, and the URL scheme was registered in AndroidManifest.xml. Two behavior differences: a link opened from another app starts this NavHost's back stack over (start destination, then the linked screen) instead of pushing onto the current screen as iOS does; and only a NavHost the app's launch screen composes receives links.
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Medium]** .onOpenURL -> navDeepLink — SwiftUI's .onOpenURL handler was translated to navDeepLink pattern(s) "shop://notification/promo" on the "promo" route, and the URL scheme was registered in AndroidManifest.xml. Two behavior differences: a link opened from another app starts this NavHost's back stack over (start destination, then the linked screen) instead of pushing onto the current screen as iOS does; and only a NavHost the app's launch screen composes receives links.
- **[Medium]** navigationBarTitleDisplayMode(.inline) -> CenterAlignedTopAppBar — An inline navigation title became a `CenterAlignedTopAppBar` (iOS centres an inline title); it does not collapse.
- **[Medium]** NavigationStack + .navigationTitle/.toolbar -> Scaffold(topBar = TopAppBar) — SwiftUI's .navigationTitle/.toolbar were rewritten to a real Compose TopAppBar (title, plus leading/trailing ToolbarItems bucketed into navigationIcon/actions by placement) instead of the catalog's plain structural-stub Scaffold — verify each toolbar item's icon/action and the title's styling.
- **[Low]** Not in the output: `Route` (ContentView.swift:2) — `Route` isn't in any Kotlin file; declare it by hand

