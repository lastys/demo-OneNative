# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **4**

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## AnimationsScreen  _(from `com/onenative/animations/Animations.kt`)_

Generated: `AnimationsScreenView.swift`

- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height(16.dp) was translated to SwiftUI's .frame(height: 16) — the standard fixed single-axis size idiom on each platform.
- **[Low]** GrowingBar view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .width modifier — Compose's Modifier.width(40.dp) was translated to SwiftUI's .frame(width: 40) — the standard fixed single-axis size idiom on each platform.
- **[Low]** ScalingBox view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .height modifier — Compose's Modifier.height(160.dp) was translated to SwiftUI's .frame(height: 160) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height(24.dp) was translated to SwiftUI's .frame(height: 24) — the standard fixed single-axis size idiom on each platform.
- **[Low]** SpinningBar view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .width modifier — Compose's Modifier.width(40.dp) was translated to SwiftUI's .frame(width: 40) — the standard fixed single-axis size idiom on each platform.
- **[Low]** Bubbles view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .height modifier — Compose's Modifier.height(160.dp) was translated to SwiftUI's .frame(height: 160) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Medium]** Parser note — Conditional composable (`if (started)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — Conditional composable (`if (started)`) was preserved structurally — verify the condition and branches compile as translated.

## Animations  _(from `com/onenative/animations/Animations.kt`)_

Generated: `AnimationsClasses.swift`

- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(30.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .offset modifier — SwiftUI's .offset(x:y:) was translated to Modifier.offset(x = ....dp, y = ....dp) with dp units appended automatically — only this two-argument form is translated; a single-CGSize-argument .offset(_:) has no Foundation CGSize bridge anywhere in this tool and falls back to the generic unmapped-modifier note instead.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(160.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** Parser note — `for (index in 0 until count)` loop was preserved structurally — verify SwiftUI ForEach iteration semantics.
- **[Low]** Parser note — `y` (infinite.animateFloat, repeating) is computed from the elapsed time in a TimelineView around the screen, as Compose's infinite transition computes it from the frame time: every read is the animated number.
- **[Medium]** .width modifier — Compose's Modifier.width(40.dp) was translated to SwiftUI's .frame(width: 40) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .height modifier — Compose's Modifier.height(height) was translated to SwiftUI's .frame(height: height) — the standard fixed single-axis size idiom on each platform.
- **[Low]** Parser note — `height` (transition.animateDp) is animated frame by frame (OneNativeMotion, .tween(duration: 1, delay: 0, easing: nil)): every read, a condition or a drawing included, is the animated number, retargeted from its current value and velocity when the target changes, as Compose's Animatable is.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(40.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Low]** .scale modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(160.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** LaunchedEffect -> .onChange — Compose's LaunchedEffect(started) was rewritten to SwiftUI's .onChange(of: started) { ... }, re-running whenever the watched value changes — verify the effect's timing matches (LaunchedEffect does not necessarily run on the exact same occasions onChange would, depending on the source's own logic).
- **[Medium]** .width modifier — Compose's Modifier.width(120.dp) was translated to SwiftUI's .frame(width: 120) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .height modifier — Compose's Modifier.height(20.dp) was translated to SwiftUI's .frame(height: 20) — the standard fixed single-axis size idiom on each platform.
- **[Low]** .rotate modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(160.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Low]** Parser note — `angle` (infinite.animateFloat, repeating) is computed from the elapsed time in a TimelineView around the screen, as Compose's infinite transition computes it from the frame time: every read is the animated number.

## OneNativeTransition  _(from ``)_

Generated: `OneNativeTransition.swift`

- **[Medium]** Transition -> OneNativeTransition.swift — A transition handed to a child composable is `OneNativeTransition` (its target state); the child's `animateDp` / `animateFloat` / `animateColor` values are functions of it, animated on the child's root. A transition's own child transitions, `AnimatedContent` and `Crossfade` are not part of it. Not run on a device.

## OneNativeAnimatable  _(from ``)_

Generated: `OneNativeAnimatable.swift`

- **[Medium]** Animatable -> OneNativeAnimatable.swift — `Animatable` is a class the view observes, whose `animateTo` runs `tween`, `spring`, `snap` and `infiniteRepeatable(tween)` frame by frame and returns when done; a newer `animateTo` ends the one running (the effect that started it stops, as a cancelled coroutine does). Animatable vectors, `Animatable.VectorConverter`, `animateDecay` and keyframes are not part of it. Not run on a device.

