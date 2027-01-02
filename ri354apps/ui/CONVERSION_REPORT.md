# OneNative Conversion Report

Target platform: **Android**
Screens converted: **6**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** Manifest usesCleartextTraffic — `android:usesCleartextTraffic="true"` was added because the Info.plist allows plain `http` to every server (`NSAppTransportSecurity`). Remove it if every server the app calls uses https.

## ContentView  _(from `HeadersUi/ContentView.swift`)_

Generated: `ContentViewScreen.kt`

- **[Medium]** model: NamesModel ViewModel bridging — `@StateObject var model` was translated structurally: `NamesModel`'s `@Published` properties became a generated ViewModel class exposing StateFlow, hoisted here via collectAsState(). Its methods, computed properties and other stored properties were translated into the ViewModel (published state read and written through the StateFlow); any that couldn't be are TODO(...) bodies, listed in their own note. Code outside the class that assigns a published property goes through its generated setter (`vm.tab = x` → `vm.setTab(x)`); in-place mutation from outside (`vm.items.append(x)`) isn't rewritten.
- **[Medium]** task -> LaunchedEffect — SwiftUI's .task was rewritten to Compose's LaunchedEffect(Unit) { ... } — verify this runs/restarts at the intended time (LaunchedEffect restarts whenever its key changes, matching .task(id:)'s restart-on-id-change semantics; a plain .task with no id runs once per composition entry like .onAppear, and is auto-cancelled the same way SwiftUI cancels the underlying Task on disappearance).
- **[Medium]** Parser note — `@StateObject private var model = NamesModel()` was translated structurally: `NamesModel` became a generated ViewModel — its `@Published` properties exposed as StateFlow (hoisted here via collectAsState()), its methods and other members translated into the class, with any that couldn't be translated left as TODO(...) bodies.

## NamesAPI  _(from `HeadersUi/NamesAPI.swift`)_

Generated: `NamesAPI.kt`

- **[Medium]** NamesAPI: struct → data class — `NamesAPI` (from HeadersUi/NamesAPI.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).

## NamesModel  _(from `HeadersUi/NamesModel.swift`)_

Generated: `NamesModel.kt`

No review items — every construct used was a direct, unambiguous mapping.

## OneNativeUrl  _(from ``)_

Generated: `OneNativeUrl.kt`

- **[Medium]** URL(string:) -> swiftUrl — Swift's `URL(string:)` is `swiftUrl(text)`: what a URL cannot hold (a space, an accented letter, an emoji) is percent-encoded and a host that is not ASCII is written as `xn--…`, as from iOS 17 on; null where Swift's is nil.

## OneNativeTextCharacters  _(from ``)_

Generated: `OneNativeTextCharacters.kt`

- **[Medium]** String.count -> OneNativeTextCharacters.kt — Swift counts the characters a reader sees (an emoji with a skin tone is one), and `count()`, `take` and `drop` of a text do so here. What is one character follows the Unicode version of the device: before Android 8 such an emoji is two.

## HttpSupport  _(from ``)_

Generated: `HttpSupport.kt`

- **[Medium]** URLSession -> OkHttp — Swift's `URLSession` / `URLRequest` / `HTTPURLResponse` are HttpSupport.kt's, over OkHttp on the IO dispatcher; a request's `Data` body and a response's `Data` are bytes. A header's value is sent as far as URLSession sends it, up to the first character that Latin-1 does not have (remaining-issues 354); an accented letter leaves as UTF-8, where URLSession writes Latin-1. The session's caching and background sessions are not translated. A session's delegate (`URLSession(configuration:delegate:delegateQueue:)`) is told an upload task's progress and end, and a web socket's opening and closing, on the session's delegate queue (remaining-issues 326); its other methods are not called.

