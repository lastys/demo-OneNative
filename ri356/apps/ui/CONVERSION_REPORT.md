# OneNative Conversion Report

Target platform: **Android**
Screens converted: **3**

## ContentView  _(from `FormatsUi/App.swift`)_

Generated: `ContentViewScreen.kt`

- **[Medium]** local functions of ContentView: globals → top-level declarations — The top-level declarations of ContentView.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Text argument — Swift's `String(format:)` has no Kotlin equivalent — rewrote it to `"fmt".format(...)`; format SPECIFIERS themselves weren't translated (Apple's `%@` vs the JVM's `%s`, etc.) — verify they still match.
- **[Medium]** Text argument — Swift's `String(format:)` has no Kotlin equivalent — rewrote it to `"fmt".format(...)`; format SPECIFIERS themselves weren't translated (Apple's `%@` vs the JVM's `%s`, etc.) — verify they still match.
- **[Medium]** onAppear -> LaunchedEffect — SwiftUI's .onAppear was rewritten to Compose's LaunchedEffect(Unit) { ... } — verify this runs at the intended time (LaunchedEffect fires once per composition entry, not on every recomposition, which usually matches SwiftUI's onAppear semantics, but re-verify for this case).

## Formats  _(from `FormatsUi/Formats.swift`)_

Generated: `Formats.kt`

- **[Medium]** Double: extension → extension members — `Double` (from FormatsUi/Formats.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Price: struct → data class — `Price` (from FormatsUi/Formats.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** Report: struct → data class — `Report` (from FormatsUi/Formats.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## OneNativeComputed  _(from ``)_

Generated: `OneNativeComputed.kt`

- **[Medium]** Computed properties of a view -> OneNativeComputed — A read-only computed property of a SwiftUI view is a local of its composable delegated to its getter (`val x: T by OneNativeComputed(::xGetter)`), read again on each use as Swift's getter is.

