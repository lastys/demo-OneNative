# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **4**

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## Ri315Screen  _(from `Ri315.kt`)_

Generated: `Ri315ScreenView.swift`

- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** actionScope property — Local value `val actionScope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `actionScope` are at least declared; replace its type and add the real logic manually.
- **[Medium]** total: collectAsState() → property — `val total by model.total.collectAsState()` became `total`, a computed property over the ViewModel's `@Published total` — SwiftUI re-renders whenever it changes, exactly as Compose recomposes on the collected state.
- **[Medium]** model: hiltViewModel() → @StateObject — `model: Ri315Model = hiltViewModel()` is now a `@StateObject` owning the translated `Ri315Model` (Ri315Model.swift), built by `Ri315Model.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Medium]** coroutines in actions -> Task / try? await — The Kotlin coroutine forms of the actions were written as Swift concurrency: a `rememberCoroutineScope()`'s `launch { … }` is `Task { … }`, `tryOrNull { x }` is `try? await x`, `runCatching { x }` is `try? x`, `delay(ms)` is `Task.sleep(nanoseconds:)`, and a view model's suspending function is called with `await`. A `Task` started from a view is not cancelled when the view goes away, as the Compose scope's coroutines were.

## Ri315Model  _(from `Ri315.kt`)_

Generated: `Ri315Model.swift`

- **[Medium]** Ri315Model: ViewModel → ObservableObject — `Ri315Model` (from Ri315.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## ViewModelTypes  _(from ``)_

Generated: `ViewModelTypes.swift`

No review items — every construct used was a direct, unambiguous mapping.

## AppDependencies  _(from ``)_

Generated: `AppDependencies.swift`

- **[Low]** AppDependencies: crashes when the screen opens — This app crashes when the screen opens: `Ri315Repo` (needed by `Ri315Model`) is still a `fatalError` provider: no `@Binds`, `@Provides` or `@Inject constructor` provides `Ri315Repo`. Creating the ViewModel calls `fatalError`; implement each in AppDependencies.swift before running.

