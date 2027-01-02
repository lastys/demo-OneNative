# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **3**

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## FieldsScreen  _(from `Fields.kt`)_

Generated: `FieldsScreenView.swift`

- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Medium]** OutlinedTextField -> TextField — Compose's OutlinedTextField(value:, onValueChange:, label:) was translated to SwiftUI's TextField(_:text:) — verify the binding writes back correctly and the label text matches (onValueChange's body wasn't re-parsed; only a plain `= it` assignment is assumed). Also carried: the placeholder is the field's title, shown while it is empty; its icons stand beside it in a row, without Material's outline; its keyboard options and actions are `.submitLabel`, `.onSubmit`.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** OutlinedTextField -> TextField — Compose's OutlinedTextField(value:, onValueChange:, label:) was translated to SwiftUI's TextField(_:text:) — verify the binding writes back correctly and the label text matches (onValueChange's body wasn't re-parsed; only a plain `= it` assignment is assumed). Also carried: its keyboard options and actions are `.keyboardType`, `.textInputAutocapitalization`, `.autocorrectionDisabled`, `.submitLabel`, `.onSubmit`.
- **[Low]** TextField argument — Of the text field over `email`, the placeholder `"name@example.com"` is left out: a SwiftUI field shows one text while it is empty, and it has the label.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** OutlinedTextField -> TextField — Compose's OutlinedTextField(value:, onValueChange:, label:) was translated to SwiftUI's TextField(_:text:) — verify the binding writes back correctly and the label text matches (onValueChange's body wasn't re-parsed; only a plain `= it` assignment is assumed). Also carried: the placeholder is the field's title, shown while it is empty; its keyboard options and actions are `.keyboardType`.
- **[Medium]** .disabled modifier — SwiftUI disabled(cond) vs Compose enabled(cond) are inverted — codegen negates the condition automatically, verify the result.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.

## OneNativeTextField  _(from ``)_

Generated: `OneNativeTextField.swift`

- **[Medium]** TextFieldState -> OneNativeTextField.swift — The app uses Compose's state-based text field: OneNativeTextField.swift gives `TextFieldState` (`text`, `clearText()`), `TextFieldLineLimits`, `KeyboardOptions` / `ImeAction` (the keyboard's action key), `Icon` and `StateTextField`, the view the field is written as. The field is drawn as an outlined box; Material's exact look is not copied. Not run on a device.

## OneNativeStrings  _(from `res/values`)_

Generated: `OneNativeStrings.swift`

- **[Medium]** strings.xml -> Localizable.xcstrings + OneNativeStrings.swift — The app's `stringResource(...)` calls read an Xcode String Catalog (Localizable.xcstrings, from res/values*/strings.xml; the default values are the `en` source language) through OneNativeStrings; format arguments (%s, %d, ...) become %@ / %ld, and an argument of a %s is written `String(describing:)`. Check an argument of a %d is an integer.

