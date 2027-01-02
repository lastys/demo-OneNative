# OneNative Conversion Report

Target platform: **Android**
Screens converted: **5**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** Plural strings — 1 plural string(s) became `<plurals>` resources. A text with a count (`Text("items \(count)")`, `String(format: NSLocalizedString(…), count)`) reads its form with `pluralStringResource`; a lookup without the count shows the key.

## NumbersView  _(from `NumbersView.swift`)_

Generated: `NumbersViewScreen.kt`

- **[Medium]** Level: enum → enum class — `Level` (from NumbersView.swift) was declared in Kotlin with its stored properties.
- **[Medium]** Visit: struct → data class — `Visit` (from NumbersView.swift) was declared in Kotlin with its stored properties.
- **[Medium]** City: struct → data class — `City` (from NumbersView.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** store: CityStore ViewModel bridging — `@StateObject var store` was translated structurally: `CityStore`'s `@Published` properties became a generated ViewModel class exposing StateFlow, hoisted here via collectAsState(). Its methods, computed properties and other stored properties were translated into the ViewModel (published state read and written through the StateFlow); any that couldn't be are TODO(...) bodies, listed in their own note. Code outside the class that assigns a published property goes through its generated setter (`vm.tab = x` → `vm.setTab(x)`); in-place mutation from outside (`vm.items.append(x)`) isn't rewritten.
- **[Medium]** Column composable — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** Text argument — Kotlin has no ternary operator — rewrote Swift's `cond ? a : b` to `if (cond) a else b`; verify both branches still read correctly.
- **[Medium]** Optional binding condition — Swift's `if let n = ...` was translated to a null check plus a force-unwrapped local — safe here since the check right above it already guarantees non-null, but this only handles a single, simple optional binding; verify that's really all the original condition was doing.
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** Text argument — Swift's `String(format:)` has no Kotlin equivalent — rewrote it to `"fmt".format(...)`; format SPECIFIERS themselves weren't translated (Apple's `%@` vs the JVM's `%s`, etc.) — verify they still match.
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** ForEach item identity — SwiftUI's `id: \.offset` was dropped — this renders as a plain Kotlin for-loop, which has no per-item identity/diffing concept; wire up `items(..., key = { ... })` manually inside a LazyColumn/LazyRow if you need it.
- **[Medium]** Button -> TextButton — A SwiftUI Button with no `.buttonStyle` is borderless (accent-coloured label, no container) on iOS, so it became Compose's `TextButton`; spell out `.buttonStyle(.borderedProminent)` in the source for the filled look.
- **[Medium]** Label -> Row(Icon, Text) — Compose has no direct Label equivalent — SwiftUI's Label(_:systemImage:) was rewritten to a Row pairing Icon(imageVector = Icons.Default.StarBorder, ...) with Text; verify spacing/alignment (SF Symbol shapes aren't pixel-identical to Material icons).
- **[Low]** font modifier — SwiftUI's .font() applies to any view, but Compose's `style` parameter only exists on specific composables (Text among OneNative's known ones) — `Label` isn't in OneNative's catalog, so whether it accepts a matching parameter is unknown; dropped here rather than guessed — add it manually if it does.
- **[Medium]** font modifier — SwiftUI's .font(.footnote) was mapped to MaterialTheme.typography.bodySmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Parser note — `@StateObject private var store = CityStore()` was translated structurally: `CityStore` became a generated ViewModel — its `@Published` properties exposed as StateFlow (hoisted here via collectAsState()), its methods and other members translated into the class, with any that couldn't be translated left as TODO(...) bodies.
- **[Medium]** Parser note — Conditional view (`if let n = optional`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `ForEach(store.cities, ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — `ForEach(Array(store.cities.enumerated()), ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — `ForEach(store.cities[0].visits, ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — `line(count, label: "x")` (a @ViewBuilder helper function call) was inlined here, substituting `count` for its own `total`, `"x"` for its own `text` parameters throughout its body — verify its content and placement round-tripped correctly.

## CityStore  _(from `this file`)_

Generated: `CityStore.kt`

No review items — every construct used was a direct, unambiguous mapping.

## OneNativeGrouped  _(from ``)_

Generated: `OneNativeGrouped.kt`

- **[Medium]** A whole number in a Text -> OneNativeGrouped — SwiftUI writes a whole number in a `Text` with the digit groups of the device's language (43,851,043), a year too (2,027), and so does the converted screen. `Text(verbatim:)`, `String(n)` and `String(format:)` are not grouped.

## OneNativeStrings  _(from ``)_

Generated: `OneNativeStrings.kt`

No review items — every construct used was a direct, unambiguous mapping.

## OneNativeTextCharacters  _(from ``)_

Generated: `OneNativeTextCharacters.kt`

- **[Medium]** String.count -> OneNativeTextCharacters.kt — Swift counts the characters a reader sees (an emoji with a skin tone is one), and `count()`, `take` and `drop` of a text do so here. What is one character follows the Unicode version of the device: before Android 8 such an emoji is two.

