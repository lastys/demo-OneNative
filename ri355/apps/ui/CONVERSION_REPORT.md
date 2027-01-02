# OneNative Conversion Report

Target platform: **Android**
Screens converted: **5**

## ContentView  _(from `TextsUi/App.swift`)_

Generated: `ContentViewScreen.kt`

- **[Medium]** onAppear -> LaunchedEffect — SwiftUI's .onAppear was rewritten to Compose's LaunchedEffect(Unit) { ... } — verify this runs at the intended time (LaunchedEffect fires once per composition entry, not on every recomposition, which usually matches SwiftUI's onAppear semantics, but re-verify for this case).

## Texts  _(from `TextsUi/Texts.swift`)_

Generated: `Texts.kt`

- **[Medium]** Note: struct → data class — `Note` (from TextsUi/Texts.swift) was declared in Kotlin with its stored properties.
- **[Medium]** Title: struct → data class — `Title` (from TextsUi/Texts.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** Body: enum → sealed class — `Body` (from TextsUi/Texts.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Data: extension → extension members — `Data` (from TextsUi/Texts.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Texts: struct → data class — `Texts` (from TextsUi/Texts.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).

## OneNativeUtf8  _(from ``)_

Generated: `OneNativeUtf8.kt`

- **[Medium]** String(decoding:as:), String(data:encoding:) -> OneNativeUtf8.kt — `String(decoding: data, as: UTF8.self)` is `swiftUtf8(data)` and `String(data: data, encoding: .utf8)` is `swiftUtf8OrNull(data)`: the text an iPhone makes of the same bytes, also of bytes that are no UTF-8 (null from the second). Another encoding is not translated.

## OneNativeTextCharacters  _(from ``)_

Generated: `OneNativeTextCharacters.kt`

- **[Medium]** String.count -> OneNativeTextCharacters.kt — Swift counts the characters a reader sees (an emoji with a skin tone is one), and `count()`, `take` and `drop` of a text do so here. What is one character follows the Unicode version of the device: before Android 8 such an emoji is two.

## ScalarTypes  _(from ``)_

Generated: `ScalarTypes.kt`

- **[Medium]** Swift scalar type names — Swift's fixed-width integers and `Never` have no Kotlin declaration, so ScalarTypes.kt aliases the ones the generated code still uses: `Int32` is `Int`, `Int64` is `Long`, `Int16` is `Short`, `Int8` is `Byte`, `Never` is `Nothing`, and the unsigned integers are the signed type that holds their range (`UInt8`, `UInt16` are `Int`; `UInt32` is `Long`; `UInt64` and `UInt` are `Long`, so a value above `Long.MAX_VALUE` wraps). Numeric initialisers (`Int32(x)`, `Double(x)`) became conversions (`x.toInt()`, `x.toDouble()`): a failable `Int("12")` of a String is `toInt()`, which throws on bad input instead of giving nil. Not compiled.

