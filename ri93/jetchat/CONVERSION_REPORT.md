# OneNative Conversion Report

Target platform: **Android**
Screens converted: **63**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** Asset colors — 7 color(s) from the asset catalog became `support/AssetColors.kt` (`AssetColors.named("grey_base")`, light and dark); `UIColor(named:)` resolves through it.
- **[Medium]** Asset images — 29 vector (SVG or PDF) image set(s) became vector drawables in res/drawable (and res/drawable-night for the dark appearance): ic_add, ic_arrow_downward, ic_chat, ic_close, ic_create, ic_duo, ic_fullscreen, ic_fullscreen_exit, ic_info, ic_insert_photo, ic_jetchat, ic_jetchat_back, ic_jetchat_front, ic_mic, ic_mood, ic_pause, ic_play_arrow, ic_search, ic_send, ic_text_border_color, ic_text_format, ic_text_format_bold, ic_text_format_italic, ic_text_format_size, ic_text_format_underlined, ic_text_strikethrough, ic_volume_off, ic_volume_up, jetchat_logo.
- **[Medium]** Asset images — 30 image set(s) were copied to res/drawable-*dpi (the highest scale of each, names lower-cased to [a-z0-9_]): ali, almonds, android_profile_pic, apple_chips, apple_juice, apple_pie, cheese, chips, cupcake, desserts, donut, eclair, froyo, fruit, gingerbread, honeycomb, ice_cream_sandwich, jelly_bean, kitkat, lollipop, marshmallow, nougat, oreo, pie, placeholder, popcorn, pretzels, smoothies, someone_else, sticker.
- **[Medium]** App icon — AppIcon.appiconset (1024x1024) was copied as-is to res/mipmap-xxxhdpi/ic_launcher.png and named by `android:icon`; Android expects 192x192 there and OneNative cannot resize it, so the launcher scales it. No adaptive (foreground/background) icon is generated.
- **[Medium]** Unmapped assets — Not converted: AccentColor.colorset: no readable sRGB color; AppIcon.appiconset: appiconset assets are not converted.

## Deployment target

`minSdk = 33`.

- The source declares iOS 16, which maps to Android API 33 by release year.
- Device coverage: `minSdk = 33` follows the release year of iOS 16 (the table pairs each iOS major with the Android API level that shipped the same year), so Android devices older than that release are not supported. If the app must reach more devices, lower `minSdk` by hand in `app/build.gradle.kts` (the generated code itself runs on 24).

## IconAndTextRow  _(from `Sources/Jetchat/Screens/AnimatingFabContentClasses.swift`)_

Generated: `IconAndTextRowScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.

## AnimatingFabContentView  _(from `Sources/Jetchat/Screens/AnimatingFabContentView.swift`)_

Generated: `AnimatingFabContentViewScreen.kt`

- **[Medium]** IconAndTextRow -> IconAndTextRowScreen call — `IconAndTextRow(...)` calls another View in this project that itself got generated as `IconAndTextRowScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `IconAndTextRowScreen`'s own parameters were generated).

## ChannelNameBar  _(from `Sources/Jetchat/Screens/ConversationClasses.swift`)_

Generated: `ChannelNameBarScreen.kt`

- **[Low]** ChatItemBubbleOneNativeMotion: struct → data class — `ChatItemBubbleOneNativeMotion` (from ChannelNameBar.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: a property whose type can't be inferred from `Date.distantPast`; a property whose type can't be inferred from `Date.distantPast`; func ease (the body uses a nested function declaration). Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** top-level declarations in ChannelNameBar.swift: globals → top-level declarations — The top-level declarations of ChannelNameBar.swift were declared in Kotlin with its stored properties.
- **[Medium]** weight modifier
- **[Medium]** FunctionalityNotAvailablePopupView -> FunctionalityNotAvailablePopupViewScreen call — `FunctionalityNotAvailablePopupView(...)` calls another View in this project that itself got generated as `FunctionalityNotAvailablePopupViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FunctionalityNotAvailablePopupViewScreen`'s own parameters were generated).
- **[Medium]** JetchatAppBarView -> JetchatAppBarViewScreen call — `JetchatAppBarView(...)` calls another View in this project that itself got generated as `JetchatAppBarViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JetchatAppBarViewScreen`'s own parameters were generated).
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** fillMaxHeight modifier
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(RoundedRectangle(cornerRadius: 20))` became `clip(RoundedCornerShape((20).dp))`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** font modifier — SwiftUI's .font(.headline) was mapped to MaterialTheme.typography.titleMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** fontWeight modifier — SwiftUI's .fontWeight(.bold) was mapped to FontWeight.Bold.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((4).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(Circle())` became `clip(CircleShape)`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** overlay(Shape.strokeBorder) -> border — SwiftUI's stroked-shape overlay became Modifier.border(width, color, shape); it is drawn inside any padding applied before it in the chain — compare against the design.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (24).dp, height = (24).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Low]** clipToBounds modifier — Not converted: `clipToBounds` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(Circle())` became `clip(CircleShape)`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** overlay(Shape.strokeBorder) -> border — SwiftUI's stroked-shape overlay became Modifier.border(width, color, shape); it is drawn inside any padding applied before it in the chain — compare against the design.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (24).dp, height = (24).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Low]** clipToBounds modifier — Not converted: `clipToBounds` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(Circle())` became `clip(CircleShape)`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** overlay(Shape.strokeBorder) -> border — SwiftUI's stroked-shape overlay became Modifier.border(width, color, shape); it is drawn inside any padding applied before it in the chain — compare against the design.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (24).dp, height = (24).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Low]** clipToBounds modifier — Not converted: `clipToBounds` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** FilledIconButton composable — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (40).dp, height = (40).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (20).dp, height = (20).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.width((8).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Low]** FilledIconButton composable — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (40).dp, height = (40).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** accessibilityLabel modifier — SwiftUI's .accessibilityLabel(...) was translated to Modifier.semantics { contentDescription = ... } — verify the value reads naturally with a screen reader (SwiftUI's accessibility label and Compose's contentDescription serve the same role but aren't guaranteed identical in every edge case).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (20).dp, height = (20).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.width((8).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Parser note — Conditional view (`if functionalityNotAvailablePopupShown`) was preserved structurally — verify the condition and branches compile as translated.

## MessageView  _(from `Sources/Jetchat/Screens/ConversationClasses.swift`)_

Generated: `MessageViewScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** AuthorNameTimestamp -> AuthorNameTimestampScreen call — `AuthorNameTimestamp(...)` calls another View in this project that itself got generated as `AuthorNameTimestampScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `AuthorNameTimestampScreen`'s own parameters were generated).
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** AuthorAvatar -> AuthorAvatarScreen call — `AuthorAvatar(...)` calls another View in this project that itself got generated as `AuthorAvatarScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `AuthorAvatarScreen`'s own parameters were generated).
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.width((74).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** AuthorAndTextMessage -> AuthorAndTextMessageScreen call — `AuthorAndTextMessage(...)` calls another View in this project that itself got generated as `AuthorAndTextMessageScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `AuthorAndTextMessageScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** AuthorAvatar -> AuthorAvatarScreen call — `AuthorAvatar(...)` calls another View in this project that itself got generated as `AuthorAvatarScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `AuthorAvatarScreen`'s own parameters were generated).
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.width((74).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Parser note — Conditional view (`if !isUserMe && isLastMessageByAuthor`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if isLastMessageByAuthor`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if !isUserMe`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if isLastMessageByAuthor`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if isUserMe`) was preserved structurally — verify the condition and branches compile as translated.

## Messages  _(from `Sources/Jetchat/Screens/ConversationClasses.swift`)_

Generated: `MessagesScreen.kt`

- **[Medium]** Task{} -> actionScope.launch{} — A `Task { ... }` literal inside an action closure (a Button tap handler, .onTapGesture, etc.) was rewritten to `actionScope.launch { ... }` — `val actionScope = rememberCoroutineScope()` was hoisted to the top of this composable for it, since Compose's rememberCoroutineScope() can only be called from directly within the composable body, not from inside the action closure itself.
- **[Medium]** LazyColumn composable — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** listStyle modifier — Compose's LazyColumn has no list-style concept to map to — SwiftUI's list style variants (.plain/.grouped/.insetGrouped/etc.) mostly control background/section-spacing visuals that Compose's LazyColumn doesn't replicate automatically; dropped rather than guessed at — port any visual differences manually.
- **[Medium]** testTag modifier — Compose's Modifier.testTag(...) (a UI-testing hook) was translated to SwiftUI's .accessibilityIdentifier(...) — the standard equivalent testing hook on each platform, but the two testing frameworks (Espresso/Compose UI Test vs XCUITest) query by it differently; verify your UI tests still find this element.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Group wrapper — SwiftUI's Group has no Compose equivalent wrapping composable, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** listRowInsets modifier — .listRowInsets was chained onto this ForEach but could not be translated — a Kotlin for-loop has no expression to attach a Modifier to, and Compose has no direct equivalent anyway (real Compose code wires up reordering via manual gesture detection); port `.listRowInsets`'s behavior manually.
- **[Low]** listRowBackground modifier — .listRowBackground was chained onto this ForEach but could not be translated — a Kotlin for-loop has no expression to attach a Modifier to, and Compose has no direct equivalent anyway (real Compose code wires up reordering via manual gesture detection); port `.listRowBackground`'s behavior manually.
- **[Medium]** DayHeader -> DayHeaderScreen call — `DayHeader(...)` calls another View in this project that itself got generated as `DayHeaderScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DayHeaderScreen`'s own parameters were generated).
- **[Medium]** DayHeader -> DayHeaderScreen call — `DayHeader(...)` calls another View in this project that itself got generated as `DayHeaderScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DayHeaderScreen`'s own parameters were generated).
- **[Medium]** MessageView -> MessageViewScreen call — `MessageView(...)` calls another View in this project that itself got generated as `MessageViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `MessageViewScreen`'s own parameters were generated).
- **[Medium]** JumpToBottomView -> JumpToBottomViewScreen call — `JumpToBottomView(...)` calls another View in this project that itself got generated as `JumpToBottomViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JumpToBottomViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .bottom` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Parser note — `ForEach(messages.indices, ...)` was preserved structurally — verify Compose iteration semantics.
- **[Medium]** Parser note — Conditional view (`if index == 2`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if index == messages.count - 1`) was preserved structurally — verify the condition and branches compile as translated.

## AuthorAndTextMessage  _(from `Sources/Jetchat/Screens/ConversationClasses.swift`)_

Generated: `AuthorAndTextMessageScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** ChatItemBubble -> ChatItemBubbleScreen call — `ChatItemBubble(...)` calls another View in this project that itself got generated as `ChatItemBubbleScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ChatItemBubbleScreen`'s own parameters were generated).
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((8).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((4).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Parser note — Conditional view (`if isFirstMessageByAuthor`) was preserved structurally — verify the condition and branches compile as translated.

## AuthorAvatar  _(from `Sources/Jetchat/Screens/ConversationClasses.swift`)_

Generated: `AuthorAvatarScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** Image composable — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Low]** resizable modifier — Not converted: `resizable` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** scaledToFill modifier — Not converted: `scaledToFill` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** overlay(Shape.strokeBorder) -> border — SwiftUI's stroked-shape overlay became Modifier.border(width, color, shape); it is drawn inside any padding applied before it in the chain — compare against the design.
- **[Medium]** overlay(Shape.strokeBorder) -> border — SwiftUI's stroked-shape overlay became Modifier.border(width, color, shape); it is drawn inside any padding applied before it in the chain — compare against the design.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(Circle())` became `clip(CircleShape)`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (42).dp, height = (42).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.

## AuthorNameTimestamp  _(from `Sources/Jetchat/Screens/ConversationClasses.swift`)_

Generated: `AuthorNameTimestampScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** cornerRadius modifier — SwiftUI's .cornerRadius(24) was translated to clip(RoundedCornerShape(24.dp)) — verify the radius unit and that a plain rounded-rect clip is what was intended.
- **[Medium]** accessibilityElement modifier — SwiftUI's `.accessibilityElement`: talkBack reads the views inside as one.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(RoundedRectangle(cornerRadius: 24))` became `clip(RoundedCornerShape((24).dp))`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** font modifier — SwiftUI's .font(.callout) was mapped to MaterialTheme.typography.bodyMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.width((8).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** font modifier — SwiftUI's .font(.footnote) was mapped to MaterialTheme.typography.bodySmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.

## DayHeader  _(from `Sources/Jetchat/Screens/ConversationClasses.swift`)_

Generated: `DayHeaderScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (24).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** DayHeaderLine -> DayHeaderLineScreen call — `DayHeaderLine(...)` calls another View in this project that itself got generated as `DayHeaderLineScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DayHeaderLineScreen`'s own parameters were generated).
- **[Low]** font modifier — `MaterialTheme.typography.labelMedium.copy(
                fontWeight: Font.Weight.semibold,
            )` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** DayHeaderLine -> DayHeaderLineScreen call — `DayHeaderLine(...)` calls another View in this project that itself got generated as `DayHeaderLineScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DayHeaderLineScreen`'s own parameters were generated).

## ChatItemBubble  _(from `Sources/Jetchat/Screens/ConversationClasses.swift`)_

Generated: `ChatItemBubbleScreen.kt`

- **[Medium]** local functions of ChatItemBubble: globals → top-level declarations — The top-level declarations of ChatItemBubble.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Parser note — `TimelineView(.animation(minimumInterval: nil, paused: Date() >= motionsEnd)) { t…` was not translated — TimelineView's context.date (a Foundation Date) has no Kotlin type bridge anywhere in this tool (the same gap DatePicker's own binding already discloses); wire up a periodic re-render (e.g. a LaunchedEffect ticking loop) manually.
- **[Low]** Parser note — Parsing stopped partway through a view body — the remainder was copied verbatim for manual review.
- **[Low]** `.tween(duration = 0.35, delay = 0, easing = (0.4, 0, 0.2, 1))` not translated — `.tween(duration = 0.35, delay = 0, easing = (0.4, 0, 0.2, 1))`: the project's Swift does not state its type here.

## DayHeaderLine  _(from `Sources/Jetchat/Screens/ConversationClasses.swift`)_

Generated: `DayHeaderLineScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Low]** foregroundColor modifier — SwiftUI's .foregroundColor() applies to any view, but Compose's `color` parameter only exists on Text — attaching it to Divider would be invalid Kotlin, so it was dropped here; wrap the affected content in one of those composables, or apply the equivalent styling another way, manually.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.

## ClickableMessage  _(from `Sources/Jetchat/Screens/ConversationClasses.swift`)_

Generated: `ClickableMessageScreen.kt`

- **[Low]** font modifier — `MaterialTheme.typography.bodyLarge.copy(
            color: Color.primary,
        )` is not a recognized SwiftUI Font style (.largeTitle, .title, .headline, etc.) — copied through as-is; find an equivalent MaterialTheme.typography.* token manually.

## ConversationContentView  _(from `Sources/Jetchat/Screens/ConversationContentView.swift`)_

Generated: `ConversationContentViewScreen.kt`

- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .topLeading` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling above the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** ChannelNameBar -> ChannelNameBarScreen call — `ChannelNameBar(...)` calls another View in this project that itself got generated as `ChannelNameBarScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ChannelNameBarScreen`'s own parameters were generated).
- **[Medium]** safeAreaInset -> Column with persistent inset content — Compose has no direct safeAreaInset equivalent — SwiftUI's .safeAreaInset was rewritten to a Column with the inset content placed as a persistent sibling below the main content (given weight(1f) so it fills the remaining space) — verify spacing/alignment and that the main content's own scrolling still works inside its weighted slot.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** border modifier
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Messages -> MessagesScreen call — `Messages(...)` calls another View in this project that itself got generated as `MessagesScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `MessagesScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxHeight() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Optional binding condition — Swift's `if let uri = ...` was translated to a null check plus a force-unwrapped local — safe here since the check right above it already guarantees non-null, but this only handles a single, simple optional binding; verify that's really all the original condition was doing.
- **[Medium]** Parser note — Conditional view (`if let uri = activeVideoUri`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional view (`if activeVideoUri != nil`) was preserved structurally — verify the condition and branches compile as translated.

## FunctionalityNotAvailablePopupView  _(from `Sources/Jetchat/Screens/FunctionalityNotAvailablePopupView.swift`)_

Generated: `FunctionalityNotAvailablePopupViewScreen.kt`

- **[Medium]** Color -> filled Box — SwiftUI's Color conforms to View directly (used as one, it fills all available space) — rewritten to a Box filling max size with that color as its background; verify sizing matches — a Color used inside an already-constrained parent (e.g. as an .overlay/.background's content) may not need the fillMaxSize() this adds by default.
- **[Medium]** alert -> AlertDialog — SwiftUI's .alert(_:isPresented:) was rewritten to a conditionally-shown Compose AlertDialog — verify each button's action/label and that the dismiss button (if two buttons were present) is the one actually intended as the cancel action (OneNative assumes source order: first = dismiss, last = confirm).

## ImmersiveSystemBarsEffectView  _(from `Sources/Jetchat/Screens/ImmersiveSystemBarsEffectView.swift`)_

Generated: `ImmersiveSystemBarsEffectViewScreen.kt`

- **[Low]** EmptyView composable — Not in OneNative's component catalog — copied through as-is.

## JetchatAppBarView  _(from `Sources/Jetchat/Screens/JetchatAppBarView.swift`)_

Generated: `JetchatAppBarViewScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((64).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** fillMaxWidth modifier
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .top)` was mapped to Compose's `verticalAlignment = Alignment.Top`.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.

## ConversationEntryContent  _(from `Sources/Jetchat/Screens/JetchatAppClasses.swift`)_

Generated: `ConversationEntryContentScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** top-level declarations in ConversationEntryContent.swift: globals → top-level declarations — The top-level declarations of ConversationEntryContent.swift were declared in Kotlin with its stored properties.
- **[Medium]** viewModel: ConversationViewModel ViewModel bridging — `@StateObject var viewModel` was translated structurally: `ConversationViewModel`'s `@Published` properties became a generated ViewModel class exposing StateFlow, hoisted here via collectAsState(). Its methods, computed properties and other stored properties were translated into the ViewModel (published state read and written through the StateFlow); any that couldn't be are TODO(...) bodies, listed in their own note. Code outside the class that assigns a published property goes through its generated setter (`vm.tab = x` → `vm.setTab(x)`); in-place mutation from outside (`vm.items.append(x)`) isn't rewritten.
- **[Medium]** Task{} -> actionScope.launch{} — A `Task { ... }` literal inside an action closure (a Button tap handler, .onTapGesture, etc.) was rewritten to `actionScope.launch { ... }` — `val actionScope = rememberCoroutineScope()` was hoisted to the top of this composable for it, since Compose's rememberCoroutineScope() can only be called from directly within the composable body, not from inside the action closure itself.
- **[Medium]** ConversationContentView -> ConversationContentViewScreen call — `ConversationContentView(...)` calls another View in this project that itself got generated as `ConversationContentViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ConversationContentViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — `@StateObject private var viewModel: ConversationViewModel` was translated structurally: `ConversationViewModel` became a generated ViewModel — its `@Published` properties exposed as StateFlow (hoisted here via collectAsState()), its methods and other members translated into the class, with any that couldn't be translated left as TODO(...) bodies.
- **[Low]** Not in the output: `conversationEntry` of `extension EntryProviderScope` (Sources/Jetchat/Screens/JetchatAppClasses.swift:3) — no Kotlin function or property has this name; check that what the app does with it is in the output, or write it by hand
- **[Low]** Not in the output: `profileEntry` of `extension EntryProviderScope` (Sources/Jetchat/Screens/JetchatAppClasses.swift:33) — no Kotlin function or property has this name; check that what the app does with it is in the output, or write it by hand

## ProfileEntryContent  _(from `Sources/Jetchat/Screens/JetchatAppClasses.swift`)_

Generated: `ProfileEntryContentScreen.kt`

- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Low]** Declaration not translated — `extension EntryProviderScope where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** viewModel: ProfileViewModel ViewModel bridging — `@StateObject var viewModel` was translated structurally: `ProfileViewModel`'s `@Published` properties became a generated ViewModel class exposing StateFlow, hoisted here via collectAsState(). Its methods, computed properties and other stored properties were translated into the ViewModel (published state read and written through the StateFlow); any that couldn't be are TODO(...) bodies, listed in their own note. Code outside the class that assigns a published property goes through its generated setter (`vm.tab = x` → `vm.setTab(x)`); in-place mutation from outside (`vm.items.append(x)`) isn't rewritten.
- **[Medium]** ProfileError -> ProfileErrorScreen call — `ProfileError(...)` calls another View in this project that itself got generated as `ProfileErrorScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ProfileErrorScreen`'s own parameters were generated).
- **[Medium]** ProfileScreenView -> ProfileScreenViewScreen call — `ProfileScreenView(...)` calls another View in this project that itself got generated as `ProfileScreenViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ProfileScreenViewScreen`'s own parameters were generated).
- **[Medium]** Parser note — `@StateObject private var viewModel: ProfileViewModel` was translated structurally: `ProfileViewModel` became a generated ViewModel — its `@Published` properties exposed as StateFlow (hoisted here via collectAsState()), its methods and other members translated into the class, with any that couldn't be translated left as TODO(...) bodies.
- **[Medium]** Parser note — Conditional view (`if userData == nil`) was preserved structurally — verify the condition and branches compile as translated.

## JetchatAppView  _(from `Sources/Jetchat/Screens/JetchatAppView.swift`)_

Generated: `JetchatAppViewScreen.kt`

- **[Medium]** Task{} -> actionScope.launch{} — A `Task { ... }` literal inside an action closure (a Button tap handler, .onTapGesture, etc.) was rewritten to `actionScope.launch { ... }` — `val actionScope = rememberCoroutineScope()` was hoisted to the top of this composable for it, since Compose's rememberCoroutineScope() can only be called from directly within the composable body, not from inside the action closure itself.
- **[Low]** Local value of a view — Local declaration `let entryProvider: (NavKey) -> NavEntry<NavKey> = EntryProviderScope<NavKey>.pro…` was not translated; what reads it needs it declared by hand.
- **[Medium]** JetchatDrawerView -> JetchatDrawerViewScreen call — `JetchatDrawerView(...)` calls another View in this project that itself got generated as `JetchatDrawerViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JetchatDrawerViewScreen`'s own parameters were generated).
- **[Low]** NavDisplay composable — Not in OneNative's component catalog — copied through as-is.
- **[Low]** Parser note — `@ObservedObject private var oneNativeNavigation = OneNativeNavigation.shared   // the navigation state changes: entries are read again` was not translated — @ObservedObject has no direct Compose equivalent: it observes a reference-type ObservableObject, not a plain value — hoist a ViewModel and observe its state manually.
- **[Low]** `.Closed` not translated — `.Closed`: the project's Swift does not state its type here.

## ChatItem  _(from `Sources/Jetchat/Screens/JetchatDrawerClasses.swift`)_

Generated: `ChatItemScreen.kt`

- **[Medium]** top-level declarations in ChatItem.swift: globals → top-level declarations — The top-level declarations of ChatItem.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (56).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(Circle())` became `clip(CircleShape)`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** font modifier — SwiftUI's .font(.callout) was mapped to MaterialTheme.typography.bodyMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** foregroundColor modifier argument — Kotlin has no ternary operator — rewrote Swift's `cond ? a : b` to `if (cond) a else b`; verify both branches still read correctly.

## DividerItem  _(from `Sources/Jetchat/Screens/JetchatDrawerClasses.swift`)_

Generated: `DividerItemScreen.kt`

- **[Low]** foregroundColor modifier — SwiftUI's .foregroundColor() applies to any view, but Compose's `color` parameter only exists on Text — attaching it to Divider would be invalid Kotlin, so it was dropped here; wrap the affected content in one of those composables, or apply the equivalent styling another way, manually.

## DrawerHeader  _(from `Sources/Jetchat/Screens/JetchatDrawerClasses.swift`)_

Generated: `DrawerHeaderScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** padding modifier — SwiftUI's .padding(...) single argument was assumed to be a plain CGFloat length and rendered with a `.dp` suffix — if this is actually SwiftUI's separate `.padding(_ insets: EdgeInsets)` overload (an `EdgeInsets` value or variable, not a plain number), that's wrong, since Compose has no single-Dp equivalent for per-edge insets; verify the argument's real type.
- **[Medium]** JetchatIconView -> JetchatIconViewScreen call — `JetchatIconView(...)` calls another View in this project that itself got generated as `JetchatIconViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JetchatIconViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (24).dp, height = (24).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Low]** foregroundColor modifier — SwiftUI's .foregroundColor() applies to any view, but Compose's `color` parameter only exists on Text — attaching it to Image would be invalid Kotlin, so it was dropped here; wrap the affected content in one of those composables, or apply the equivalent styling another way, manually.

## DrawerItemHeader  _(from `Sources/Jetchat/Screens/JetchatDrawerClasses.swift`)_

Generated: `DrawerItemHeaderScreen.kt`

- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (52).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** font modifier — SwiftUI's .font(.footnote) was mapped to MaterialTheme.typography.bodySmall by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.

## ProfileItem  _(from `Sources/Jetchat/Screens/JetchatDrawerClasses.swift`)_

Generated: `ProfileItemScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (56).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(Circle())` became `clip(CircleShape)`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** Optional binding condition — Swift's `if let profilePic = ...` was translated to a null check plus a force-unwrapped local — safe here since the check right above it already guarantees non-null, but this only handles a single, simple optional binding; verify that's really all the original condition was doing.
- **[Medium]** Image composable — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Low]** resizable modifier — Not converted: `resizable` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** scaledToFill modifier — Not converted: `scaledToFill` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (24).dp, height = (24).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.size(width = (24).dp, height = (24).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** font modifier — SwiftUI's .font(.callout) was mapped to MaterialTheme.typography.bodyMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Parser note — Conditional view (`if let profilePic = profilePic`) was preserved structurally — verify the condition and branches compile as translated.

## WidgetDiscoverability  _(from `Sources/Jetchat/Screens/JetchatDrawerClasses.swift`)_

Generated: `WidgetDiscoverabilityScreen.kt`

- **[Medium]** Row spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Row alignment — SwiftUI's `HStack(alignment: .center)` was mapped to Compose's `verticalAlignment = Alignment.CenterVertically`.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** contentShape modifier — Not converted: `contentShape` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Compose's `clickable` already hit-tests the whole composable bounds, so the SwiftUI hit-test shape has nothing to map to; left off. Check that a transparent or padded area that was tappable still is.
- **[Medium]** onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.heightIn(min = (56).dp) with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** clipShape -> clip — SwiftUI's `.clipShape(Circle())` became `clip(CircleShape)`. The corners of a rounded rectangle are plain arcs, not iOS's `.continuous` ones.
- **[Medium]** font modifier — SwiftUI's .font(.callout) was mapped to MaterialTheme.typography.bodyMedium by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.

## JetchatDrawerContentView  _(from `Sources/Jetchat/Screens/JetchatDrawerContentView.swift`)_

Generated: `JetchatDrawerContentViewScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** fillMaxHeight modifier
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** DrawerHeader -> DrawerHeaderScreen call — `DrawerHeader(...)` calls another View in this project that itself got generated as `DrawerHeaderScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DrawerHeaderScreen`'s own parameters were generated).
- **[Medium]** DividerItem -> DividerItemScreen call — `DividerItem(...)` calls another View in this project that itself got generated as `DividerItemScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DividerItemScreen`'s own parameters were generated).
- **[Medium]** DrawerItemHeader -> DrawerItemHeaderScreen call — `DrawerItemHeader(...)` calls another View in this project that itself got generated as `DrawerItemHeaderScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DrawerItemHeaderScreen`'s own parameters were generated).
- **[Medium]** ChatItem -> ChatItemScreen call — `ChatItem(...)` calls another View in this project that itself got generated as `ChatItemScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ChatItemScreen`'s own parameters were generated).
- **[Medium]** ChatItem -> ChatItemScreen call — `ChatItem(...)` calls another View in this project that itself got generated as `ChatItemScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ChatItemScreen`'s own parameters were generated).
- **[Medium]** DividerItem -> DividerItemScreen call — `DividerItem(...)` calls another View in this project that itself got generated as `DividerItemScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DividerItemScreen`'s own parameters were generated).
- **[Medium]** DrawerItemHeader -> DrawerItemHeaderScreen call — `DrawerItemHeader(...)` calls another View in this project that itself got generated as `DrawerItemHeaderScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `DrawerItemHeaderScreen`'s own parameters were generated).
- **[Medium]** ProfileItem -> ProfileItemScreen call — `ProfileItem(...)` calls another View in this project that itself got generated as `ProfileItemScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ProfileItemScreen`'s own parameters were generated).
- **[Medium]** ProfileItem -> ProfileItemScreen call — `ProfileItem(...)` calls another View in this project that itself got generated as `ProfileItemScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ProfileItemScreen`'s own parameters were generated).

## JetchatDrawerView  _(from `Sources/Jetchat/Screens/JetchatDrawerView.swift`)_

Generated: `JetchatDrawerViewScreen.kt`

- **[Medium]** JetchatThemeView -> JetchatThemeViewScreen call — `JetchatThemeView(...)` calls another View in this project that itself got generated as `JetchatThemeViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JetchatThemeViewScreen`'s own parameters were generated).
- **[Low]** ModalNavigationDrawer composable — Not in OneNative's component catalog — copied through as-is.
- **[Low]** `.leading` not translated — `.leading`: the project's Swift does not state its type here.
- **[Low]** `.infinity` not translated — `.infinity`: the project's Swift does not state its type here.
- **[Low]** `.topLeading` not translated — `.topLeading`: the project's Swift does not state its type here.

## JetchatIconView  _(from `Sources/Jetchat/Screens/JetchatIconView.swift`)_

Generated: `JetchatIconViewScreen.kt`

- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Medium]** renderingMode modifier — SwiftUI's `.renderingMode`: the picture is drawn in one colour, the one of the content around it or its own.
- **[Low]** foregroundColor modifier — SwiftUI's .foregroundColor() applies to any view, but Compose's `color` parameter only exists on Text — attaching it to Image would be invalid Kotlin, so it was dropped here; wrap the affected content in one of those composables, or apply the equivalent styling another way, manually.

## JetchatThemeView  _(from `Sources/Jetchat/Screens/JetchatThemeView.swift`)_

Generated: `JetchatThemeViewScreen.kt`

No review items — every construct used was a direct, unambiguous mapping.

## JumpToBottomView  _(from `Sources/Jetchat/Screens/JumpToBottomView.swift`)_

Generated: `JumpToBottomViewScreen.kt`

- **[Low]** JumpToBottomViewOneNativeMotion: struct → data class — `JumpToBottomViewOneNativeMotion` (from JumpToBottomView.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: a property whose type can't be inferred from `Date.distantPast`; a property whose type can't be inferred from `Date.distantPast`; func ease (the body uses a nested function declaration). Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).
- **[Medium]** local functions of JumpToBottomView: globals → top-level declarations — The top-level declarations of JumpToBottomView.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Parser note — `TimelineView(.animation(minimumInterval: nil, paused: Date() >= motionsEnd)) { t…` was not translated — TimelineView's context.date (a Foundation Date) has no Kotlin type bridge anywhere in this tool (the same gap DatePicker's own binding already discloses); wire up a periodic re-render (e.g. a LaunchedEffect ticking loop) manually.
- **[Low]** Parser note — Parsing stopped partway through a view body — the remainder was copied verbatim for manual review.
- **[Low]** `.spring(stiffness = 1500, damping = 77.46)` not translated — `.spring(stiffness = 1500, damping = 77.46)`: the project's Swift does not state its type here.

## ProfileHeader  _(from `Sources/Jetchat/Screens/ProfileClasses.swift`)_

Generated: `ProfileHeaderScreen.kt`

- **[Medium]** Optional binding condition — Swift's `if let it = ...` was translated to a null check plus a force-unwrapped local — safe here since the check right above it already guarantees non-null, but this only handles a single, simple optional binding; verify that's really all the original condition was doing.
- **[Medium]** Image composable — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Low]** resizable modifier — Not converted: `resizable` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Low]** scaledToFit modifier — Not converted: `scaledToFit` has no entry in OneNative's modifier catalog, so it was left off the output instead of being written in the source spelling, which does not compile. Port its effect by hand.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxWidth() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Parser note — Conditional view (`if let it = data.photo`) was preserved structurally — verify the condition and branches compile as translated.

## UserInfoFields  _(from `Sources/Jetchat/Screens/ProfileClasses.swift`)_

Generated: `UserInfoFieldsScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** fillMaxHeight modifier
- **[Medium]** Spacer composable — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.height((40).dp) with dp units appended automatically — verify the resulting layout matches.
- **[Medium]** NameAndPosition -> NameAndPositionScreen call — `NameAndPosition(...)` calls another View in this project that itself got generated as `NameAndPositionScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `NameAndPositionScreen`'s own parameters were generated).
- **[Medium]** ProfileProperty -> ProfilePropertyScreen call — `ProfileProperty(...)` calls another View in this project that itself got generated as `ProfilePropertyScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ProfilePropertyScreen`'s own parameters were generated).
- **[Medium]** ProfileProperty -> ProfilePropertyScreen call — `ProfileProperty(...)` calls another View in this project that itself got generated as `ProfilePropertyScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ProfilePropertyScreen`'s own parameters were generated).
- **[Medium]** ProfileProperty -> ProfilePropertyScreen call — `ProfileProperty(...)` calls another View in this project that itself got generated as `ProfilePropertyScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ProfilePropertyScreen`'s own parameters were generated).
- **[Medium]** Optional binding condition — Swift's `if let it = ...` was translated to a null check plus a force-unwrapped local — safe here since the check right above it already guarantees non-null, but this only handles a single, simple optional binding; verify that's really all the original condition was doing.
- **[Medium]** ProfileProperty -> ProfilePropertyScreen call — `ProfileProperty(...)` calls another View in this project that itself got generated as `ProfilePropertyScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ProfilePropertyScreen`'s own parameters were generated).
- **[Medium]** Parser note — Conditional view (`if let it = userData.timeZone`) was preserved structurally — verify the condition and branches compile as translated.

## NameAndPosition  _(from `Sources/Jetchat/Screens/ProfileClasses.swift`)_

Generated: `NameAndPositionScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** Name -> NameScreen call — `Name(...)` calls another View in this project that itself got generated as `NameScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `NameScreen`'s own parameters were generated).
- **[Medium]** Position -> PositionScreen call — `Position(...)` calls another View in this project that itself got generated as `PositionScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `PositionScreen`'s own parameters were generated).

## ProfileError  _(from `Sources/Jetchat/Screens/ProfileClasses.swift`)_

Generated: `ProfileErrorScreen.kt`

No review items — every construct used was a direct, unambiguous mapping.

## ProfileProperty  _(from `Sources/Jetchat/Screens/ProfileClasses.swift`)_

Generated: `ProfilePropertyScreen.kt`

- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.

## Name  _(from `Sources/Jetchat/Screens/ProfileClasses.swift`)_

Generated: `NameScreen.kt`

- **[Medium]** font modifier — SwiftUI's .font(.largeTitle) was mapped to MaterialTheme.typography.headlineLarge by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.

## Position  _(from `Sources/Jetchat/Screens/ProfileClasses.swift`)_

Generated: `PositionScreen.kt`

- **[Medium]** font modifier — SwiftUI's .font(.body) was mapped to MaterialTheme.typography.bodyLarge by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.

## ProfilePreview340View  _(from `Sources/Jetchat/Screens/ProfilePreview340View.swift`)_

Generated: `ProfilePreview340ViewScreen.kt`

- **[Medium]** JetchatThemeView -> JetchatThemeViewScreen call — `JetchatThemeView(...)` calls another View in this project that itself got generated as `JetchatThemeViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `JetchatThemeViewScreen`'s own parameters were generated).
- **[Medium]** ProfileScreenView -> ProfileScreenViewScreen call — `ProfileScreenView(...)` calls another View in this project that itself got generated as `ProfileScreenViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ProfileScreenViewScreen`'s own parameters were generated).

## ProfileScreenView  _(from `Sources/Jetchat/Screens/ProfileScreenView.swift`)_

Generated: `ProfileScreenViewScreen.kt`

- **[Medium]** weight modifier
- **[Medium]** FunctionalityNotAvailablePopupView -> FunctionalityNotAvailablePopupViewScreen call — `FunctionalityNotAvailablePopupView(...)` calls another View in this project that itself got generated as `FunctionalityNotAvailablePopupViewScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `FunctionalityNotAvailablePopupViewScreen`'s own parameters were generated).
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. SwiftUI's `alignment: .topLeading` has no Modifier.size()/width()/height() equivalent and was dropped — apply the equivalent placement manually via a parent Box's `contentAlignment` or `Modifier.wrapContentSize(align = ...)`. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** weight modifier
- **[Medium]** Column composable — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** frame modifier — SwiftUI's .frame(...) was translated to Modifier.fillMaxSize() with dp units appended automatically — verify the resulting layout matches. The flexible frame arguments became fillMaxWidth()/fillMaxHeight()/fillMaxSize() for `.infinity` and widthIn/heightIn bounds for numbers.
- **[Medium]** Column spacing — SwiftUI stack spacing was mapped to Arrangement.spacedBy(...) — verify the value is a plain number (dp units were appended automatically).
- **[Medium]** Column alignment — SwiftUI's `VStack(alignment: .leading)` was mapped to Compose's `horizontalAlignment = Alignment.Start`.
- **[Medium]** ProfileHeader -> ProfileHeaderScreen call — `ProfileHeader(...)` calls another View in this project that itself got generated as `ProfileHeaderScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `ProfileHeaderScreen`'s own parameters were generated).
- **[Medium]** UserInfoFields -> UserInfoFieldsScreen call — `UserInfoFields(...)` calls another View in this project that itself got generated as `UserInfoFieldsScreen` — this call site was renamed to match; verify the argument shape (a named argument here may need to become positional, or vice versa, depending on how `UserInfoFieldsScreen`'s own parameters were generated).
- **[Medium]** Parser note — Conditional view (`if functionalityNotAvailablePopupShown`) was preserved structurally — verify the condition and branches compile as translated.

## AnimatingFabContent  _(from `Sources/Jetchat/Screens/AnimatingFabContent.swift`)_

Generated: `AnimatingFabContent.kt`

- **[Medium]** ExpandableFabStates: enum → enum class — `ExpandableFabStates` (from Sources/Jetchat/Screens/AnimatingFabContent.swift) was declared in Kotlin with its stored properties.

## BaseLineHeightModifier  _(from `Sources/Jetchat/Screens/BaseLineHeightModifier.swift`)_

Generated: `BaseLineHeightModifier.kt`

- **[Medium]** BaselineHeightModifier: struct → data class — `BaselineHeightModifier` (from Sources/Jetchat/Screens/BaseLineHeightModifier.swift) was declared in Kotlin with its stored properties.

## ConversationUiState  _(from `Sources/Jetchat/Screens/ConversationUiState.swift`)_

Generated: `ConversationUiState.kt`

- **[Medium]** Message: struct → data class — `Message` (from Sources/Jetchat/Screens/ConversationUiState.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).

## ConversationUiStateClasses  _(from `Sources/Jetchat/Screens/ConversationUiStateClasses.swift`)_

Generated: `ConversationUiStateClasses.kt`

- **[Low]** ConversationUiState: class → class — `ConversationUiState` (from Sources/Jetchat/Screens/ConversationUiStateClasses.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: 2 init(...) overloads; func addMessage (the body uses an array `insert`/`remove(at:)`). Also: its constructor takes the properties without defaults, in declaration order.

## ConversationViewModel  _(from `Sources/Jetchat/Screens/ConversationViewModel.swift`)_

Generated: `ConversationViewModel_Screens.kt`

- **[Low]** ConversationViewModel: extension → extension members — `ConversationViewModel` (from Sources/Jetchat/Screens/ConversationViewModel.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: static func make (Kotlin extensions can't add static members).
- **[Low]** Not in the output: `make` of `extension ConversationViewModel` (Sources/Jetchat/Screens/ConversationViewModel.swift:17) — no Kotlin function or property has this name; check that what the app does with it is in the output, or write it by hand

## FakeDataClasses  _(from `Sources/Jetchat/Screens/FakeDataClasses.swift`)_

Generated: `FakeDataClasses.kt`

- **[Medium]** EMOJIS: enum → enum class — `EMOJIS` (from Sources/Jetchat/Screens/FakeDataClasses.swift) was declared in Kotlin with its stored properties.
- **[Medium]** top-level declarations in Sources/Jetchat/Screens/FakeDataClasses.swift: globals → top-level declarations — The top-level declarations of Sources/Jetchat/Screens/FakeDataClasses.swift were declared in Kotlin with its stored properties.

## JetchatNavKeys  _(from `Sources/Jetchat/Screens/JetchatNavKeys.swift`)_

Generated: `JetchatNavKeys.kt`

- **[Medium]** Conversation: struct → data class — `Conversation` (from Sources/Jetchat/Screens/JetchatNavKeys.swift) was declared in Kotlin with its stored properties.
- **[Medium]** Profile: struct → data class — `Profile` (from Sources/Jetchat/Screens/JetchatNavKeys.swift) was declared in Kotlin with its stored properties.

## JumpToBottom  _(from `Sources/Jetchat/Screens/JumpToBottom.swift`)_

Generated: `JumpToBottom.kt`

- **[Medium]** Visibility: enum → enum class — `Visibility` (from Sources/Jetchat/Screens/JumpToBottom.swift) was declared in Kotlin with its stored properties.

## KotlinExtensions  _(from `Sources/Jetchat/Screens/KotlinExtensions.swift`)_

Generated: `KotlinExtensions.kt`

- **[Medium]** Array: extension → extension members — `Array` (from Sources/Jetchat/Screens/KotlinExtensions.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** String: extension → extension members — `String` (from Sources/Jetchat/Screens/KotlinExtensions.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** String: extension → extension members — `String` (from Sources/Jetchat/Screens/KotlinExtensions.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: var isBlank (part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding)).
- **[Medium]** Array: extension → extension members — `Array` (from Sources/Jetchat/Screens/KotlinExtensions.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## MessageFormatter  _(from `Sources/Jetchat/Screens/MessageFormatter.swift`)_

Generated: `MessageFormatter.kt`

- **[Medium]** SymbolAnnotationType: enum → enum class — `SymbolAnnotationType` (from Sources/Jetchat/Screens/MessageFormatter.swift) was declared in Kotlin with its stored properties.

## ProfileViewModel  _(from `Sources/Jetchat/Screens/ProfileViewModel.swift`)_

Generated: `ProfileViewModel_Screens.kt`

- **[Low]** ProfileViewModel: extension → extension members — `ProfileViewModel` (from Sources/Jetchat/Screens/ProfileViewModel.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: static func make (Kotlin extensions can't add static members).

## ProjectExtensions  _(from `Sources/Jetchat/Screens/ProjectExtensions.swift`)_

Generated: `ProjectExtensions.kt`

- **[Low]** Declaration not translated — `extension NavBackStack where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** top-level declarations in Sources/Jetchat/Screens/ProjectExtensions.swift: globals → top-level declarations — The top-level declarations of Sources/Jetchat/Screens/ProjectExtensions.swift were declared in Kotlin with its stored properties.
- **[Low]** Not in the output: `openConversation`, `openProfile` of `extension NavBackStack` (Sources/Jetchat/Screens/ProjectExtensions.swift:4) — no Kotlin function or property has these names; check that what the app does with them is in the output, or write it by hand

## RichTextState  _(from `Sources/Jetchat/Screens/RichTextState.swift`)_

Generated: `RichTextState.kt`

- **[Medium]** InlineStyle: enum → enum class — `InlineStyle` (from Sources/Jetchat/Screens/RichTextState.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## UserInput  _(from `Sources/Jetchat/Screens/UserInput.swift`)_

Generated: `UserInput.kt`

- **[Medium]** InputSelector: enum → enum class — `InputSelector` (from Sources/Jetchat/Screens/UserInput.swift) was declared in Kotlin with its stored properties.
- **[Medium]** EmojiStickerSelector: enum → enum class — `EmojiStickerSelector` (from Sources/Jetchat/Screens/UserInput.swift) was declared in Kotlin with its stored properties.

## ViewModelTypes  _(from `Sources/Jetchat/Screens/ViewModelTypes.swift`)_

Generated: `ViewModelTypes.kt`

- **[Medium]** ProfileScreenState: struct → data class — `ProfileScreenState` (from Sources/Jetchat/Screens/ViewModelTypes.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so a change is a new value assigned back (`x = x.copy(...)`).

## ConversationViewModel  _(from `Sources/Jetchat/Screens/ConversationViewModel.swift`)_

Generated: `ConversationViewModel.kt`

- **[Medium]** ConversationViewModel ViewModel state — These `@Published` properties were typed by a text approximation rather than the checked translator: `uiState`.

## ProfileViewModel  _(from `Sources/Jetchat/Screens/ProfileViewModel.swift`)_

Generated: `ProfileViewModel.kt`

No review items — every construct used was a direct, unambiguous mapping.

## OneNativeComputed  _(from ``)_

Generated: `OneNativeComputed.kt`

- **[Medium]** Computed properties of a view -> OneNativeComputed — A read-only computed property of a SwiftUI view is a local of its composable delegated to its getter (`val x: T by OneNativeComputed(::xGetter)`), read again on each use as Swift's getter is.

## OneNativeStrings  _(from ``)_

Generated: `OneNativeStrings.kt`

No review items — every construct used was a direct, unambiguous mapping.

## OneNativeHaptics  _(from ``)_

Generated: `OneNativeHaptics.kt`

- **[Medium]** Feedback generators -> OneNativeHaptics — UIKit's selection, impact and notification feedback are short vibrations; the manifest asks for the VIBRATE permission.

## OneNativeAppContext  _(from ``)_

Generated: `OneNativeAppContext.kt`

- **[Medium]** Application context — Code that reaches an app-wide service without a context in Swift (a SwiftData container) reads the application's context from `OneNativeAppContext`, set first by the generated Application class.

## OneNativeSystemColors  _(from ``)_

Generated: `OneNativeSystemColors.kt`

- **[Medium]** UIColor's system colours -> IosColors — `Color(.systemBackground)` and the others have iOS's values for the light and the dark theme. One held in a state (`@State`) keeps the value it was given; and in a view with `.environment(\.colorScheme, …)` they follow the app's scheme, not that view's.

## OneNativeOpacity  _(from ``)_

Generated: `OneNativeOpacity.kt`

- **[Medium]** Color.opacity — SwiftUI's `opacity(_:)` of a colour multiplies the transparency it has.

## Tuples  _(from ``)_

Generated: `Tuples.kt`

- **[Medium]** Swift tuples of four or more elements — Kotlin has `Pair` and `Triple` only, so a Swift tuple of 2 or 3 elements became one of those (labels dropped: read `.0` / `.1` / `.2` as `first` / `second` / `third`) and a tuple of 4 or more became a generated generic data class in Tuples.kt: `Tuple4<...>` read by position (`first` ... `fourth`), or `Tuple_x_y_w_h<...>` with the labels as properties when every element was labelled. A labelled tuple of 2 or 3 elements is read by label in Swift (`value.toggle`), which a `Pair` does not have: those reads are for the reviewer. Not compiled.

