# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **3**

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## FragmentDetail  _(from `app\src\main\res\layout\fragment_detail.xml`)_

Generated: `FragmentDetailView.swift`

- **[Low]** .font modifier — `.system(size: 24)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.

## FragmentHome  _(from `app\src\main\res\layout\fragment_home.xml`)_

Generated: `FragmentHomeView.swift`

- **[Low]** .font modifier — `.system(size: 24)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.

## NavGraphNavHost  _(from `app\src\main\res\navigation\nav_graph.xml`)_

Generated: `NavGraphNavHostView.swift`

- **[Medium]** Navigation graph nav_graph -> NavigationStack — Destinations (routes with their argument payloads) and action targets are translated, and the payload reaches the destination view as properties (the graph's android:defaultValue, else 0, 0.0, empty or false, when the view is built without a route, as the start destination is). The code that triggers each action (findNavController().navigate) is handler logic and is not translated (ticket 25); Fragment lifecycle callbacks are translated on each destination screen when they fit the handler translator. Deep links open through onOpenURL: path placeholders and query items (`?key={argument}`) become the route's arguments.

