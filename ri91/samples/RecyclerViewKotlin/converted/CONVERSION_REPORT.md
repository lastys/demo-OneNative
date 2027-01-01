# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **12**
Screens found but not yet supported: **1**

## Found but not yet supported

OneNative saw these files and recognized what they are, but doesn't translate them yet — nothing was generated for them (they were not silently skipped; see `LOW_CONFIDENCE_CASES.md`, item H8, for the roadmap):

- `app/src/main/res/layout/flower_detail_activity.xml` (**flower_detail_activity**) — Android XML layout not converted: onCreate: `removeFlowerButton.setOnClickListener {`: a click listener in this form is not translated (`binding.view.setOnClickListener { ... }` or `findViewById<T>(R.id.view).setOnClickListener { ... }` at the top level of the callback)

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Low]** AddFlowerActivity -> WindowGroup(id: "addFlower") — The secondary Activity `AddFlowerActivity` was declared as the App scene `WindowGroup(id: "addFlower")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.
- **[Low]** FlowerDetailActivity -> WindowGroup(id: "flowerDetail") — The secondary Activity `FlowerDetailActivity` was declared as the App scene `WindowGroup(id: "flowerDetail")`. On iPad/macOS `openWindow` opens a real window; on iPhone (no windows, like an Activity on a phone) the generated WindowLauncher presents the same view full screen with a Close button. The scene renders an EMPTY view until the root is supplied (its root composable wasn't converted). Activity-specific launchMode / task affinity / result APIs are not carried over.
- **[Medium]** App icon -> AppIcon — The launcher icon @mipmap/ic_launcher was copied as AppIcon.appiconset/AppIcon.png. @mipmap/ic_launcher is an adaptive icon (background and foreground layers), which cannot be composited into the single PNG iOS wants; the legacy PNG is used instead; the largest @mipmap/ic_launcher PNG is 192x192; it was scaled to the 1024x1024 iOS needs, so replace AppIcon.appiconset/AppIcon.png with a sharp one before shipping; the @mipmap/ic_launcher PNG has transparency (an alpha channel); an iOS app icon must be opaque, so it was laid on white.

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- The source declares `minSdk = 21`, which maps to iOS 8 by release year; `IPHONEOS_DEPLOYMENT_TARGET` stays at the 16.0 default.
- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## FlowerDetailViewModel  _(from `app/src/main/java/com/example/recyclersample/flowerDetail/FlowerDetailViewModel.kt`)_

Generated: `FlowerDetailViewModel.swift`

- **[Medium]** FlowerDetailViewModel: ViewModel → ObservableObject — `FlowerDetailViewModel` (from app/src/main/java/com/example/recyclersample/flowerDetail/FlowerDetailViewModel.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## FlowersListViewModel  _(from `app/src/main/java/com/example/recyclersample/flowerList/FlowersListViewModel.kt`)_

Generated: `FlowersListViewModel.swift`

- **[Medium]** FlowersListViewModel: ViewModel → ObservableObject — `FlowersListViewModel` (from app/src/main/java/com/example/recyclersample/flowerList/FlowersListViewModel.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## ViewModelTypes  _(from ``)_

Generated: `ViewModelTypes.swift`

- **[Medium]** Flower: data class → struct — `Flower` (from app/src/main/java/com/example/recyclersample/data/Flower.kt) was declared as a Swift struct with its stored properties.

## DataSource  _(from `app/src/main/java/com/example/recyclersample/data/DataSource.kt`)_

Generated: `DataSourceClasses.swift`

- **[Medium]** DataSource: class → class — `DataSource` (from app/src/main/java/com/example/recyclersample/data/DataSource.kt) was declared in Swift because the generated Swift refers to it.

## Flowers  _(from `app/src/main/java/com/example/recyclersample/data/Flowers.kt`)_

Generated: `FlowersClasses.swift`

- **[Medium]** flowerList: top-level function → func — `flowerList` (from app/src/main/java/com/example/recyclersample/data/Flowers.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.

## ActivityMain  _(from `app/src/main/res/layout/activity_main.xml`)_

Generated: `ActivityMainView.swift`

- **[Medium]** flowersListViewModel: hiltViewModel() → @StateObject — `flowersListViewModel: FlowersListViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `FlowersListViewModel` (FlowersListViewModel.swift), built by `FlowersListViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Low]** FlowersListView view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .accessibilityLabel modifier — SwiftUI's .accessibilityLabel("...") <-> Compose's Modifier.semantics { contentDescription = "..." } — a lambda-based DSL, not a plain chain call with the same argument, so codegen builds the whole semantics block by hand (see RenderAccessibilityLabel); Swift source direction only — a real Compose semantics {} block is too free-form (it can set many other properties too) to reliably reverse-collapse into just accessibilityLabel.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .onChange modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Low]** .navigationDestination modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Low]** Parser note — Observer `flowersListViewModel.flowersLiveData.observe(this, {` is not translated (the screen does not get its updates): `flowersLiveData` is not an exposed state (StateFlow or LiveData) of FlowersListViewModel
- **[Low]** Parser note — The items of FlowersListView are not read (the list starts empty): `it as MutableList<Flower>` is not a list written in code (`listOf(Item(...), ...)`)
- **[Low]** Parser note — Lifecycle callback onCreate is not translated: onCreate: the expression `HeaderAdapter()` is not a literal, a local, getString or a view's text; onCreate: the expression `FlowersAdapter { flower -> adapterOnClick(flower) }` is not a literal, a local, getString or a view's text; onCreate: the expression `ConcatAdapter(headerAdapter, flowersAdapter)` is not a literal, a local, getString or a view's text; onCreate: `val recyclerView: RecyclerView = findViewById(R.id.recycler_view)`: a local declared `RecyclerView` is not translated (only Int, String, Boolean, Long, Double and String?); onCreate: `recyclerView.adapter = concatAdapter` is outside the translated handler statements (text and checked state, locals, if/else); onCreate: `val fab: View = findViewById(R.id.fab)`: a local declared `View` is not translated (only Int, String, Boolean, Long, Double and String?)
- **[Medium]** Title bar — The Activity's theme shows an action bar titled "RecyclerView Sample": the screen shows it at the start of the navigation bar, in the theme's colorPrimary. Its menu items are not converted here.

## AddFlowerLayout  _(from `app/src/main/res/layout/add_flower_layout.xml`)_

Generated: `AddFlowerLayoutView.swift`

- **[Low]** .font modifier — `.system(size: 34)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Low]** .multilineTextAlignment modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** OutlinedTextField -> TextField — Compose's OutlinedTextField(value:, onValueChange:, label:) was translated to SwiftUI's TextField(_:text:) — verify the binding writes back correctly and the label text matches (onValueChange's body wasn't re-parsed; only a plain `= it` assignment is assumed).
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .overlay modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .accessibilityLabel modifier — SwiftUI's .accessibilityLabel("...") <-> Compose's Modifier.semantics { contentDescription = "..." } — a lambda-based DSL, not a plain chain call with the same argument, so codegen builds the whole semantics block by hand (see RenderAccessibilityLabel); Swift source direction only — a real Compose semantics {} block is too free-form (it can set many other properties too) to reliably reverse-collapse into just accessibilityLabel.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** OutlinedTextField -> TextField — Compose's OutlinedTextField(value:, onValueChange:, label:) was translated to SwiftUI's TextField(_:text:) — verify the binding writes back correctly and the label text matches (onValueChange's body wasn't re-parsed; only a plain `= it` assignment is assumed).
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .overlay modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .accessibilityLabel modifier — SwiftUI's .accessibilityLabel("...") <-> Compose's Modifier.semantics { contentDescription = "..." } — a lambda-based DSL, not a plain chain call with the same argument, so codegen builds the whole semantics block by hand (see RenderAccessibilityLabel); Swift source direction only — a real Compose semantics {} block is too free-form (it can set many other properties too) to reliably reverse-collapse into just accessibilityLabel.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .textCase modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .buttonStyle modifier — Compose's Button has no implicit "plain inside a List row" default the way SwiftUI's List does — an ordinary, unstyled Kotlin Button used as a list row is genuinely filled/prominent, so an explicit .buttonStyle(.borderedProminent) was added here to preserve that appearance (SwiftUI would otherwise render an unstyled Button inside a List plainly by default, losing it) — remove or change this modifier if the row was actually meant to look plain.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — layout_gravity "center" on <com.google.android.material.textfield.TextInputLayout>: the part along the LinearLayout's orientation has no effect on Android either
- **[Low]** Parser note — layout_gravity "center" on <Button>: the part along the LinearLayout's orientation has no effect on Android either
- **[Medium]** Title bar — The Activity's theme shows an action bar titled "RecyclerView Sample": the screen shows it at the start of the navigation bar, in the theme's colorPrimary. Its menu items are not converted here.

## FlowerItem  _(from `app/src/main/res/layout/flower_item.xml`)_

Generated: `FlowerItemView.swift`

- **[Medium]** Image view — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Low]** .resizable modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .accessibilityLabel modifier — SwiftUI's .accessibilityLabel("...") <-> Compose's Modifier.semantics { contentDescription = "..." } — a lambda-based DSL, not a plain chain call with the same argument, so codegen builds the whole semantics block by hand (see RenderAccessibilityLabel); Swift source direction only — a real Compose semantics {} block is too free-form (it can set many other properties too) to reliably reverse-collapse into just accessibilityLabel.
- **[Low]** .font modifier — `.system(size: 24)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — ImageView 'flower_image' shows R.drawable.rose; `item.image` (a drawable resource id) is not translated, so the row never shows it.

## HeaderItem  _(from `app/src/main/res/layout/header_item.xml`)_

Generated: `HeaderItemView.swift`

- **[Low]** .font modifier — `.system(size: 48)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .font modifier — `.system(size: 20)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .fontWeight modifier — Weight token spelling differs (.bold vs FontWeight.Bold) — verify the value translated to a valid token on the target platform.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .font modifier — `.system(size: 20)` is not a recognized Compose typography token (MaterialTheme.typography.titleMedium, etc.) — copied through as-is; find an equivalent SwiftUI Font style manually.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .fontWeight modifier — Weight token spelling differs (.bold vs FontWeight.Bold) — verify the value translated to a valid token on the target platform.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** Parser note — layout_gravity "center" on <TextView>: the part along the LinearLayout's orientation has no effect on Android either

## FlowersListView  _(from `app/src/main/res/layout/flower_item.xml`)_

Generated: `FlowersListView.swift`

- **[Medium]** FlowersAdapter -> FlowersListView — RecyclerView adapter translated to a List (or LazyVGrid for GridLayoutManager) of the item layout's row view. The items array is empty until data wiring is translated (ticket 15); DiffUtil is not needed because SwiftUI diffs the list itself. Paging 3 stays a non-goal.

## OneNativeLiveData  _(from ``)_

Generated: `OneNativeLiveData.swift`

- **[Medium]** LiveData -> OneNativeLiveData.swift — A class of the app keeps its state in Android's LiveData / MutableLiveData; OneNativeLiveData.swift gives both in Swift: `value`, `postValue`, `setValue` and `observe`. Android's `Resources` is a class there with `getString(name)`. Not run on a device.

## OneNativeSynchronized  _(from ``)_

Generated: `OneNativeSynchronized.swift`

- **[Medium]** synchronized -> OneNativeSynchronized.swift — Kotlin's `synchronized(lock) { }` is a function holding one reentrant lock per object (or per class, for `X::class`). Not run on a device.

