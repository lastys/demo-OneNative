# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **3**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** App icon -> AppIcon — The launcher icon @mipmap/ic_launcher was copied as AppIcon.appiconset/AppIcon.png. @mipmap/ic_launcher is an adaptive icon (background and foreground layers), which cannot be composited into the single PNG iOS wants; the legacy PNG is used instead; the largest @mipmap/ic_launcher PNG is 192x192; it was scaled to the 1024x1024 iOS needs, so replace AppIcon.appiconset/AppIcon.png with a sharp one before shipping; the @mipmap/ic_launcher PNG has transparency (an alpha channel); an iOS app icon must be opaque, so it was laid on white.

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- The source declares `minSdk = 21`, which maps to iOS 8 by release year; `IPHONEOS_DEPLOYMENT_TARGET` stays at the 16.0 default.
- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## ActivityMain  _(from `app/src/main/res/layout/activity_main.xml`)_

Generated: `ActivityMainView.swift`

- **[Low]** FlowerListView view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — Lifecycle callback onCreate is not translated: onCreate: the expression `Datasource(this).getFlowerList()` is not a literal, a local, getString or a view's text; onCreate: `val recyclerView: RecyclerView = findViewById(R.id.recycler_view)`: a local declared `RecyclerView` is not translated (only Int, String, Boolean, Long, Double and String?); onCreate: `recyclerView.adapter = FlowerAdapter(flowerList)` is outside the translated handler statements (text and checked state, locals, if/else)
- **[Medium]** Title bar — The Activity's theme shows an action bar titled "RecyclerView Sample": the screen shows it at the start of the navigation bar, in the theme's colorPrimary. Its menu items are not converted here.

## FlowerItem  _(from `app/src/main/res/layout/flower_item.xml`)_

Generated: `FlowerItemView.swift`

- **[Low]** .font modifier — `.system(size: 50)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.

## FlowerListView  _(from `app/src/main/res/layout/flower_item.xml`)_

Generated: `FlowerListView.swift`

- **[Medium]** FlowerAdapter -> FlowerListView — RecyclerView adapter translated to a List (or LazyVGrid for GridLayoutManager) of the item layout's row view. The items array is empty until data wiring is translated (ticket 15); DiffUtil is not needed because SwiftUI diffs the list itself. Paging 3 stays a non-goal.

