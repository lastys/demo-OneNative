# iPhone runs

One section per feature. Fill **Result** with `pass` or `fail`; for a fail, say what you saw instead in **Notes** and put a screenshot in `shots/<feature>/` (name it after the step, for example `P1.png`).

Device and iOS version of the run: the user's iPhone (not recorded)  Date: 2026-11-25 (fcd-10), 2026-11-28 (ri-09, ri-10, ri-11, ri-12 and ri-13), 2026-11-29 (ri-14), 2026-12-01 (ri-17 and ri-18); all steps reported as passing, ri-12 and ri-13 after a fix

## fcd-10 · Full-screen cover (fullscreen-cover-destination 10)

Start from the launcher: **fcd-10 · Full-screen cover**. Steps P1-P5, P7, P8a, P9 and P10 use **Start the Navigation demo**; P6 and P8b use **Start the Cover lab**. The **Launcher** button at the bottom left of the demo's menu goes back.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| P1 | Tap "Browse the Catalog". | The Catalog covers the whole screen, the status bar and the bottom edge included; nothing of the menu shows at the edges. | pass | reported as a whole, 2026-11-25 |
| P2 | In the Catalog tap the round X (top right). Then open "Your Account", close it, and open "Order Alerts". | Each X brings back the menu; every demo opens again after a close. | pass | reported as a whole, 2026-11-25 |
| P3 | Open three different rows of the menu, one after the other (close in between). | Each row opens its own screen (Catalog, Your Account, Messages…), never the previous one. | pass | reported as a whole, 2026-11-25 |
| P4 | Open "Track Your Order" and tap the X on its first screen ("Order Summary"). | Only the cover closes; the menu is back as it was, not closed or reset with it. | pass | reported as a whole, 2026-11-25 |
| P5 | Open any demo and swipe down from the middle of the screen. | Nothing closes (a full-screen cover has no swipe-down, unlike a sheet). | pass | reported as a whole, 2026-11-25 |
| P6 | Cover lab: open a cover and close it; do it three times. | "onDismiss has run" goes up by exactly 1 each time, after the cover has gone. | pass | reported as a whole, 2026-11-25 |
| P7 | Open and close any demo while watching the menu behind it. | The cover slides up from the bottom and back down; the menu does not move. | pass | reported as a whole, 2026-11-25 |
| P8a | Open "Browse the Catalog", tap "Dune", then the back button, then the X. | Back returns to the Catalog (the cover stays); the X then closes the cover. | pass | reported as a whole, 2026-11-25 |
| P8b | Cover lab: open a cover, "Open a sheet", close the sheet; "Open a second cover", close it, then close the first. | The sheet is a sheet (the cover shows behind it) and closing it leaves the cover; the second cover sits on top of the first, and they close in order. | pass | reported as a whole, 2026-11-25 |
| P9 | Open "Browse the Catalog", tap "Dune", rotate the phone to landscape and back. | The cover stays open on Dune's details through both rotations. | pass | reported as a whole, 2026-11-25 |
| P10 | Scroll the menu down to "About OneNative", open it, close it. | The menu is at the same scroll position as before: it was not rebuilt behind the cover. | pass | reported as a whole, 2026-11-25 |

## ri-09 · Auto Layout runtime (remaining-issues 09)

Start from the launcher: **ri-09 · Auto Layout runtime**, then **Start the Auto Layout check**. The **Launcher** button at the bottom left goes back. The cases are generated from OneNative's solver tests (`tools/autolayout-runtime/generate-demo-cases.ps1` in the OneNative repository writes `Ri09Cases.swift`); change them there, not here.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| R1 | Start the Auto Layout check. Read the line at the top. | "12 of 12 cases match the solver" in green, and PASS on every card. A FAIL card: screenshot it and name the case. | pass | reported as a whole, 2026-11-28 |
| R2 | Open "Show the layout" on the first card (inequality) and on a "priority below required" card. | The boxes sit where the numbers say: on the first card b starts at x 160 (not 60); on the first priority card the box starts at x 10. | pass | reported as a whole, 2026-11-28 |
| R3 | Compare the two "priority below required" cards. | Leading at 750 against centre at 500: x 10. Priorities swapped: centred, x 110. Both pass. | pass | reported as a whole, 2026-11-28 |
| R4 | Read the "Hugging" and "Compression resistance" cards. | Pinned both sides: 280 wide. Hugging 251 against 250: a 100, b 220. Content 200 against width 150 at 500: 200; with the width required: 150. | pass | reported as a whole, 2026-11-28 |
| R5 | Read the "Equal hugging" card; write iOS's two widths in Notes. | They add up to 320, each at least 100 (the card passes on that). The split is not compared. | pass | reported as a whole, 2026-11-28 |
| R6 | Rotate the phone to landscape and back. | The numbers do not change (a fixed 320 x 480 container). | pass | reported as a whole, 2026-11-28 |

## ri-10 · Real constraint-heavy screens (remaining-issues 10)

Start from the launcher: **ri-10 · Real constraint-heavy screens**, then **Start the real screens check**. The cases (`Ri10Cases.swift`) are generated by OneNative's `tools/autolayout-runtime/generate-demo-cases.ps1` from constraints of real Wikipedia iOS screens; a label's size is assumed in each.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| S1 | Start the real screens check. Read the line at the top. | "3 of 3 cases match the solver" in green, and PASS on every card. A FAIL card: screenshot it and name the case. | pass | reported as a whole, 2026-11-28 |
| S2 | On the reference popover card read the frames; open "Show the layout". | Header container 47 high (label 16 high, 18 above and 13 below); the thin line 1 high at the header's bottom; the text view at y 51, 421 high. The container is 320 wide. | pass | reported as a whole, 2026-11-28 |
| S3 | Read the two text size cards. | A 200 wide label is centred (x 60); a 400 wide one is squeezed to 286 wide at x 17. | pass | reported as a whole, 2026-11-28 |
| S4 | Rotate the phone to landscape and back. | The numbers do not change. | pass | reported as a whole, 2026-11-28 |

## ri-11 · Real screens, converted (remaining-issues 10)

Start from the launcher: **ri-11 · Real screens, converted**, then **Start the real screens run**. The XIBs in `Sources/OneNativeDemo/Features/Ri11RealXibs/Original/` are Wikipedia iOS's own files, unchanged (MIT). The Android pictures are in `shots/ri-11/` (`android-<name>.png`, the Pixel_10_Pro emulator, 1280 x 2856 px: the converted screen sits in the top-left 360 x 640 dp, the rest is the emulator's own background); four more (SavedProgress, BarButtonPopover, ReferencePopover, TodayWidget) are converted storyboards that have no XIB to load on the iPhone. `Ri11AndroidFrames.swift` holds the emulator's frames.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| R1 | Start the real screens run. Open each of the six screens. | Each shows its screen in a grey-outlined 360 x 640 box and a list of frames; no crash. "Text size example" is blank on purpose. | pass | reported as a whole, 2026-11-28 |
| R2 | Compare each screen with `shots/ri-11/android-<name>.png`. | Same arrangement: Share: a picture centred and Cancel at the bottom centre; Welcome panel: "Label" top left filling the width; Share-a-fact: "Title" top left, "Made with the Wikipedia app" bottom right. | pass | reported as a whole, 2026-11-28 |
| R3 | On Share and Share-a-fact read the "Android Δ" lines. | Green: x and y within 2 pt of the Android node. Write any orange line's numbers in Notes. | pass | reported as a whole, 2026-11-28 |
| R4 | Rotate the phone to landscape and back. | The box and the numbers do not change. | pass | reported as a whole, 2026-11-28 |

Emulator side (run by Claude on this PC, 2026-11-28): the six XIB screens and the four converted storyboard screens (SavedProgress, BarButtonPopover, ReferencePopover, TodayWidget) were composed in a 360 x 640 dp host and read back; none crashed. Its first run found two blank screens: the bar button popover collapsed to no width (fixed in OneNative: a view pinned on both sides by required constraints beside a width below required priority is stretched); the Text size example is blank by design (its text is set by Wikipedia's Swift).

## ri-12 · Android layouts, converted to iOS (remaining-issues 10)

Start from the launcher: **ri-12 · Android layouts, converted to iOS**, then **Start the Android layouts check**. `Generated/` holds the UIKit view controllers OneNative produced from Google's constraint_example_1 and constraint_example_6 (Apache-2.0, `views-widgets-samples`, unchanged XML); `Ri12AndroidFrames.swift` holds the frames real Android ConstraintLayout 2.1.4 gave the originals on the Pixel_10_Pro emulator (360 x 640 dp box); the Android pictures are in `shots/ri-12/`. The sample's manifest says `supportsRtl="true"`, which OneNative refuses to translate (a Start margin beside a Left constraint reads differently under right-to-left); both sides of this run are left to right (the manifest's flag set to false), and that is the only change.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| A1 | Start the Android layouts check. Read the top line and the line under each box. | "14 of 14 views are where Android put them" in green; "6 of 6 match" under Basic centering, "8 of 8 match" under Basic chains; PASS on every view. A FAIL: screenshot it, name the view. | pass | first run failed, 13 of 14: button33 collapsed (iOS x 280.7 y 328 w 0 h 0, Android x 236.7 y 304.3 w 88 h 48); Basic chains 8 of 8 passed (2026-11-28); rerun after the fix: 14 of 14 (reported by the user, 2026-11-28) |
| A2 | Under "Basic centering" compare the box with `shots/ri-12/android-constraint_example_1.png`. | Same arrangement: heading at the top, "Centered Button" below, four buttons placed relative to each other, one at the bottom centre. | pass | reported as a whole, 2026-11-28 |
| A3 | Under "Basic chains" compare the box with `shots/ri-12/android-constraint_example_6.png`. | A column of four buttons at the left, a heading above, a row of three buttons across the bottom. | pass | reported as a whole, 2026-11-28 |
| A4 | Rotate the phone to landscape and back. | The boxes and numbers do not change. | pass | reported as a whole, 2026-11-28 |

## ri-13 · Drawing, gestures and animation (remaining-issues 12)

Start from the launcher: **ri-13 · Drawing, gestures and animation**. Five entries. Android to iOS: `Generated/` is OneNative's SwiftUI, untouched, for a small Android sample written for the run (four custom Views in one LinearLayout) and a Compose screen of tap gestures in the shapes of Google's compose-samples. The Android originals ran on the Pixel_10_Pro emulator (density 3) in a 360 x 560 dp box at the top left; their screenshots at five animation checkpoints are `shots/ri-13/android-checkpoint-<n>.png` (n = 0, 0.25, 0.5, 0.75, 1 of the 2 s animators). iOS to Android: Bark's own `MessageGroupHeaderView` and `ShowLessAndClearView` (MIT, `Original/`, unchanged, with SnapKit) and Bark's expansion call, measured.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| D1 | "Drawing at the animation checkpoints": pick each of 0, 0.25, 0.5, 0.75, 1 and compare the white box with `shots/ri-13/android-checkpoint-<n>.png`. | The same drawing, size and place (on a 3x iPhone): rectangle, red circle, black ring; yellow-to-magenta bar, three-quarter pie, diagonal line; wavy line and "OneNative" (font differs). Blue tick up at 0 and 1, right at 0.25, down at 0.5, left at 0.75; red ball left at 0, mid-way at 0.5, right at 1. On a 2x iPhone everything is 1.5 times larger. Screenshot every checkpoint to `shots/ri-13/ios-checkpoint-<n>.png` (the parity gate compares them with the Android ones). | pass | reported as a whole, 2026-11-28; no iOS screenshots were added to shots/ri-13 |
| D2 | "The converted layout, live": watch 5 s, then drag in the framed area. | The tick turns once every 2 s, evenly; the ball slides right and back, easing at each end; the green dot follows the finger. | pass | reported as a whole, 2026-11-28 |
| G1 | "Tap gestures, converted": do each numbered line, read the first line. | 1 double tap flips liked; 2 tap +1, double tap sets 0 (without adding 1 first), long press sets liked false; 3 tap flips liked; 4 tap +10; 5 tap flips enabled; 6 +100 only while enabled. | pass | reported as a whole, 2026-11-28 |
| G2 | (optional) VoiceOver on lines 4 and 6. | 4: a button, hint "Play video". 6: a button. | pass | reported as a whole, 2026-11-28 |
| B1 | "Bark's group header": tap X, then "Clear", then the arrow, then "Show less". | X does not clear: in about 0.3 s the pill grows into "Clear" and "Show less" shrinks to its arrow ("Clear ran" 0). "Clear" makes it 1. The arrow brings back "Show less" and the X. "Show less" makes "Show less ran" 1. | pass | reported as a whole, 2026-11-28 |
| B2 | "Bark's expansion spring": Expand, wait for the table; then collapse. Write the largest Δ and both overshoots in Notes for each. | The panel grows 80 to 320 pt with a small overshoot, settled in about 0.6 s; the table gives iOS's fraction of the way beside Compose's spring (0.8, 109.66). Green within 0.10. Orange rows are a finding (the spring's stiffness is derived, not measured), not a failed run. | pass | reported as a whole, 2026-11-28; the Δ and overshoot numbers were not written down |
| R1 | On the checkpoint screen rotate to landscape and back. | The box keeps its size and drawing. | pass | reported as a whole, 2026-11-28 |

Emulator side (run by Claude on this PC, 2026-11-28): the sample's original Views in the probe app (`ri13-probe`, the layout unchanged in a 360 x 560 dp box), each ValueAnimator stopped with `setCurrentFraction` at the checkpoint; logged values: spinner 0, 90, 180, 270, 360 degrees, ball x 20, 61.005, 160, 258.995, 300 px; the converted SwiftUI computes the same, with 360 degrees as 0 (the same picture). The first capture found that the converted SwiftUI drew Android's pixel numbers as points (three times the size on a 3x screen); OneNative now draws an Android View's canvas in device pixels.

## ri-14 · Compose animations, converted (remaining-issues 28)

Start from the launcher: **ri-14 · Compose animations, converted**, then **Start the converted animations**. `Generated/AnimationsScreenView.swift` is OneNative's SwiftUI, untouched, for `shots/ri-14/Animations.kt` (a Compose screen written for the run from the animation shapes of Google's compose-samples). The Android original ran on the Pixel_10_Pro emulator in the same 360 x 560 box: `shots/ri-14/android-run.mp4` (expand, show, heat, a quick double tap on expand, hide, cool) and a strip of its frames, `android-run-frames.png`.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| A1 | Watch the two squares at the bottom. | The black square fades light to black and back, 1 s each way, evenly, without stopping; the blue one stays blue. | pass | reported as a whole, 2026-11-29 |
| A2 | Tap "1. Tap to expand"; after 2 s tap it again. | The green bar grows to 300 pt fast with no bounce; the cyan box grows to 160 pt more slowly and overshoots, bouncing before it settles. The second tap reverses both. | pass | reported as a whole, 2026-11-29 |
| A3 | Tap "1. Tap to expand" twice quickly. | Both turn round smoothly where they are, no jump. | pass | reported as a whole, 2026-11-29 |
| A4 | Tap "2. Tap to show / hide", then again. | After 0.2 s "Sliding in" slides in from the right over 0.6 s, easing to a stop; the second tap slides it out to the right and it disappears only when fully out. | pass | reported as a whole, 2026-11-29 |
| A5 | Tap "3. Tap to heat", then again. | Blue to red over 0.8 s and back (iOS's own shades; the in-between colour can differ slightly). | pass | reported as a whole, 2026-11-29 |
| A6 | Play `shots/ri-14/android-run.mp4` and do the same taps. | The same motions: speeds, the cyan box's bounce, the label's delay and slide, the colour fade. Fonts and colour shades differ. | pass | reported as a whole, 2026-11-29 |
| A7 | Leave the screen 10 s, then tap expand again. | Nothing jumps when things settle; the next tap animates as before. | pass | reported as a whole, 2026-11-29 |

Emulator side (run by Claude on this PC, 2026-11-29): the sample's original `AnimationsScreen` in a probe app (`ri14-probe`, unchanged, in a 360 x 560 dp box), the taps sent with `adb input`, recorded with `screenrecord` (720 x 1280). The converted SwiftUI's springs and tweens were checked numerically against an integration of the same spring (remaining-issues 28's ticket).

## ri-15 · Navigation 3 state, converted (remaining-issues 28)

Start from the launcher: **ri-15 · Navigation 3 state, converted**, then **Start the converted app**. `Generated/` is OneNative's Swift, untouched, for `shots/ri-15/` (a Compose app written for the run in the shape of JetNews's navigation: JetNews's `NavigationState` and `Navigator`, adapted, Apache License 2.0; three keys, entry functions, a `NavDisplay`, the Activity that shows it), including `OneNativeNavigation3.swift`, the Swift of Navigation 3's model that OneNative writes for it. The Android side is the original, built with the real `androidx.navigation3` 1.0.1 (the Android demo's build was upgraded for it, 2026-11-29). On Android there is no navigation bar: the system back (the gesture or the back key) does what the iPhone's back arrow and edge swipe do.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| B1 | Start the converted app. | "Home", "Open post 1" and "Interests"; no back arrow. | pass | reported as a whole, 2026-11-29 |
| B2 | Tap "Open post 1". | "Post post-1" slides in with a "Back" button; the bar has a back arrow. | pass | reported as a whole, 2026-11-29 |
| B3 | On the post, tap the screen's "Back". | Back to Home. | pass | reported as a whole, 2026-11-29 |
| B4 | Open the post; tap the bar's back arrow. Open it again; swipe back from the left edge. | Home each time, in one step. | pass | reported as a whole, 2026-11-29 |
| B5 | Open the post, back, open it again, back once. | Home after one back (no second post in the history). | pass | reported as a whole, 2026-11-29 |
| B6 | Tap "Interests", then "Home" on it. | Interests slides in over Home; "Home" returns to Home. | pass | reported as a whole, 2026-11-29 |
| B7 | Tap "Interests", then the bar's back arrow (or the edge swipe). | Home in one step. | pass | reported as a whole, 2026-11-29 |

Emulator side (run by Claude on this PC, 2026-11-29): the original in the Android demo app (**Start the original app**), the taps and the system back sent with `adb input`: B1 to B7 all as described (B4, B5 and B7 with the system back), no crash. Screenshots: `shots/ri-15/android-b1-home.png`, `android-b2-post.png`, `android-b6-interests.png`.

Regenerated 2026-11-29 after OneNative's fix of the layout the iPhone run showed (remaining-issues 52): a Compose `Column` is now `VStack(alignment: .leading, spacing: 0)` and each screen is placed at the top-leading corner, as Android places it (it was centred). To check on the iPhone: the screens start at the top left with the text and buttons left-aligned and no gaps between them, like the Android original; the fonts (San Francisco / Roboto) and the button look (SwiftUI's plain button / Material's filled one) stay each platform's own.

Layout recheck: pass (reported by the user, 2026-11-29): the regenerated screens start at the top left with no gaps, as on Android.

## ri-16 · JetNews, converted (remaining-issues 28 / 53)

Start from the launcher: **ri-16 · JetNews, converted**, then **Start the converted app**. `Sources/Ri16JetNews/Generated/` is OneNative's Swift for Google's JetNews sample (compose-samples at c7a01f04, Apache License 2.0; the Kotlin is in `shots/ri-16/jetnews/`, the conversion report in `shots/ri-16/CONVERSION_REPORT.md`), untouched, in a framework target of its own so that its names stay apart from ri-15's. Not copied: the generated `@main` (`JetnewsApp.swift`); the demo's `Ri16JetNewsRoot` shows what it showed. JetNews's strings and images are the app's (`Resources/Localizable.xcstrings`, `Resources/Ri16JetNews.xcassets`). OneNative commit: 0899cb25 (regenerated after the fifth iPhone report). Type-check against OneNative's API interface: 0 errors; not built with Xcode before this run.

Known gaps (ticket 53): colours are SwiftUI's, not JetNews's theme; the article's rich text is plain text; a failed load (JetNews fails every fifth on purpose) shows no snackbar and keeps its error; the post's scroll listener, the wide-screen navigation rail and deep links are left out. The Android side (**Start the original app**) is JetNews's original in `android/app/src/main/java/com/example/jetnews/` (without its Glance widget and MainActivity; `com.onenative.ri16.JetNewsOriginal` shows it as MainActivity does on a normal launch), built offline with no download: the wide-screen check reads the window width against the same 840 dp breakpoint (JetNews: `currentWindowAdaptiveInfo()`, from material3-adaptive), Navigation 3 is 1.0.1 (JetNews: 1.1, so `JetnewsNavDisplay` passes one scene strategy without a shared-transition scope and its predictive back fades in instead of `unveilIn`, and `ListDetailScene` keeps its metadata in a plain map without its scene transition), `@Preview` comes from a stand-in (`androidx/compose/ui/tooling/preview/PreviewStandIn.kt`), and the app opts in to Material3's experimental APIs. Each change is marked in its file. JetNews's `app_name` string is the demo's.

Emulator side (run by Claude on this PC, 2026-11-30): Start the original app: Home with the feed, a post, the drawer and Interests, no crash. Screenshots: `shots/ri-16/android-j1-home.png`, `android-j5-post.png`, `android-j8-drawer.png`, `android-j9-interests.png`.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| J1 | Start the converted app; wait a second. | No crash. Logo, wordmark and search icon in the bar; the feed with a large top story and posts with thumbnails and bookmark icons. | pass | reported as a whole, 2026-11-30 |
| J2 | Tap the search icon. | A toast: "Search is not yet implemented in this configuration". | pass | reported as a whole, 2026-11-30 |
| J3 | Pull the feed down. | The refresh spinner, then the feed (every fifth load fails silently: known gap). | pass | reported as a whole, 2026-11-30 |
| J4 | Tap a post's bookmark icon twice. | Filled, then outlined. | pass | reported as a whole, 2026-11-30 |
| J5 | Tap a post. | The article: back arrow and "Published in …", picture, title, author, paragraphs; a bottom bar of four icons. | pass | reported as a whole, 2026-11-30 |
| J6 | Thumb up (close the dialog), share (cancel), bookmark. | "Functionality not available" dialog; the share sheet with the post's link; bookmark filled. | pass | reported as a whole, 2026-11-30 |
| J7 | Back arrow or edge swipe. | Home in one step; the bookmark from J6 is filled. | pass | reported as a whole, 2026-11-30 |
| J8 | Tap the logo at the top left; tap "Interests". | The drawer over a dimmed screen (logo, Home highlighted, Interests); Interests opens. | pass | reported as a whole, 2026-11-30 |
| J9 | Tap topics; switch to People and Publications and tap a row. | Three tabs; a row toggles its check mark; each tab its own list. | pass | reported as a whole, 2026-11-30 |
| J10 | From Interests, open the drawer and tap "Home". | The drawer closes; the feed is back. | pass | reported as a whole, 2026-11-30 |

First iPhone run (reported by the user, 2026-11-30): built and ran, but unlike Android: the feed in iOS's inset grouped cards with the top story cut off on the left, the post screen with the system back button beside JetNews's own and its bottom icons squeezed together, Interests' topic buttons doing nothing. Regenerated with OneNative ff9deb42 (the list is plain, a cropped image fills the screen's width, no system bar over JetNews's own bars with the edge swipe kept, 48-point icon buttons and a full-width bottom bar, the Interests ViewModel observed): J1 to J10 to run again.

Second iPhone run (reported by the user, 2026-11-30): the article showed through the post's top bar while scrolling, and Interests from the drawer flashed a blank screen and went back to Home. Regenerated with OneNative b211240a (opaque top bars; Interests' bar drawn in the screen instead of a second NavigationStack): J1 to J10 to run again.

Third iPhone run: pass (reported by the user, 2026-11-30): it works; Interests opens from the drawer and the top bars stay solid.

Fourth report (the user, 2026-11-30): Interests opened but its three tabs showed no content (a white screen, unlike Android). The tab content read the ViewModel's state once, before its topics had loaded. Regenerated with OneNative b8b1a87a (the tab content reads the ViewModel's state each time it is shown): J9 and J10 to run again.

Fifth report (the user, 2026-12-01): the Interests Topics list could not scroll (People and Publications could). The scroll modifier came from a top-level modifier value the converter did not know. Regenerated with OneNative 0899cb25 (the Topics list is a vertical ScrollView): J9 to run again.

## ri-17 · MotionLayout release and observable fields (remaining-issues 13)

Start from the launcher: **ri-17 · MotionLayout release and observable fields**. Four entries: **Release: decelerate**, **Release: decelerate and complete**, **Release: spring** and **Profile: observable fields**. `Generated/` is OneNative's output, untouched, for a small Android sample written for the run (`shots/ri-17/android-sample/`; the conversion report is `shots/ri-17/conversion-report.md`). The Android demo app runs the sample as real Android (Start buttons: real MotionLayout and a real data binding layout), to put beside the iPhone; the expected behaviour below is what MotionLayout`s `TouchResponse` and `touchAnimateTo` do, read from the androidx source, and was seen on the Android emulator (2026-11-30): the text stops partway after a flick with `decelerate`, and Rename and Reset change the two lines at once. The sample's swipe anchor is a plain TextView: a clickable Button would take the touch first and the swipe would never start on Android. The release engine was compiled and exercised off-device, so this run is the first on a phone. Record the date and iOS version of the run below.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| M1 | "Release: decelerate": flick the "Swipe me" text right and lift; then drag slowly a short way and lift. | After the flick it coasts, slows evenly and stops where the momentum runs out (usually in the middle), not snapping to an end; a slow short drag stops almost where lifted; touching while it coasts stops it and carries on from there. | pass | reported as a whole, 2026-12-01 |
| M2 | "Release: decelerate and complete": lift slowly a third of the way; then flick hard right; then flick hard left. | Slow: it finishes to the nearer end (left) with a smooth speed-up and slow-down, not a straight slide. A hard flick toward an end carries it there and it stops at the edge. It never rests in the middle. | pass | reported as a whole, 2026-12-01 |
| M3 | "Release: spring": drag past the middle and lift, then past the middle on the way back. | A springy pull to the nearer end (stiffness 100, damping 8) that ends exactly at the edge, clearly different from a plain linear slide. | pass | reported as a whole, 2026-12-01 |
| M4 | Any of the three: drag slowly right and left without lifting; rotate the phone and repeat. | The text follows the finger one to one between the ends, also after rotation. | pass | reported as a whole, 2026-12-01 |
| O1 | "Profile: observable fields": read the two lines, tap "Rename", tap "Reset the count". | "Hello" and "5" at first; "Rename" makes the first line "Renamed" at once; "Reset the count" makes the second "0" at once; each keeps its value until the screen is closed. | pass | reported as a whole, 2026-12-01 |

Anything that looks wrong: screenshot or screen-record it, name the step in Notes and say what you saw (for M1 to M3 how the button moved after lifting: kept sliding, snapped, bounced past the edge, froze).

## ri-18 · RecyclerView lists and Fragment navigation (remaining-issues 14)

Start from the launcher: **ri-18 · RecyclerView lists and Fragment navigation**. Four entries: **People list**, **Feed with two row types**, **Horizontal list** and **Two Fragments with a graph**. `Generated/` is OneNative's output, untouched, for two small Android samples written for the run (`shots/ri-18/android-sample/` and `shots/ri-18/android-sample-navigation/`; the conversion reports are beside them). The Android demo app runs the samples as real Android (Start buttons: RecyclerView and a NavHostFragment), to put beside the iPhone; seen on the Android emulator (2026-11-30): Bo Chan's phone line is empty, the feed has section headings and message rows, the tags scroll sideways, Home pushes Detail and Back to Home returns. This run is the first on a phone. Record the date and iOS version of the run below.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| L1 | "People list": read the rows; tap "Ann Lee", then "Bo Chan". | Ann Lee shows 555-0100 and Cy Wong 555-0102 under the name; Bo Chan's second line is empty (no "Optional(...)", "nil" or "null"). A tap writes the name on the top line (first "Tap a row"). | pass | reported as a whole, 2026-12-01 |
| L2 | "Feed with two row types": tap "Today", then "Ann Lee", then "Cy Wong". | "Today" and "Yesterday" are bold headings; messages have a sender and a preview line. A heading does nothing; a message writes its sender on the top line. | pass | reported as a whole, 2026-12-01 |
| L3 | "Horizontal list": swipe the tags sideways, then tap "Compose". | Six tags in one row that scrolls sideways (not a column); a tap writes the tag on the top line. | pass | reported as a whole, 2026-12-01 |
| N1 | "Two Fragments with a graph": tap "Go to Detail", then "Back to Home"; again, with the bar's back button. | Home ("This is Home") pushes Detail ("This is Detail") with a back button; both ways back return to Home as it was. | pass | reported as a whole, 2026-12-01 |
| R1 | On each screen rotate to landscape and back. | Content and the top line are kept; the navigation screen stays on the page it was on. | pass | reported as a whole, 2026-12-01 |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw.

## ri-19 · Handler logic: typed vars, Toast queue (remaining-issues 15)

Start from the launcher: **ri-19 · Handler logic: typed vars, Toast queue**, then **Handler screen**. `Generated/` is OneNative's output (c96a67b1), untouched, for one small Android sample written for the run (`shots/ri-19/android-sample/`: an Activity whose ViewModel comes from `ViewModelProvider(this)[...]`, with click handlers that keep a `String?`, a `Long` and a `Double` in local vars and show three Toasts). The conversion report is `shots/ri-19/conversion-report.md`. `OneNativeToasts.swift` is the Toast store the converter writes; the entry puts its overlay on the screen as a converted app's root does.

Emulator side (run by Claude on this PC, 2026-12-01): the original in the Android demo app (**Handler screen**): the screen opens and the three Toasts show one after another (First, then Third at the last look, Second between), status "Three toasts queued". Screenshots: `shots/ri-19/android-toast-1.png`, `android-toast-5.png`. The other taps were sent with `adb input` but the status text was not captured; expected by the Kotlin: "Hi stranger" / "Hi Ann", "Over an hour: 3690", "Over ten".

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| H1 | "Handler screen": with the name empty tap "Greet"; type Ann and tap "Greet". | The top line (starts "Ready") says "Hi stranger", then "Hi Ann". Never "Optional(...)", "nil" or "null". | pass | reported as a whole, 2026-12-02 |
| H2 | Tap "Long time". | "Over an hour: 3690". | pass | reported as a whole, 2026-12-02 |
| H3 | Tap "Double price". | "Over ten". | pass | reported as a whole, 2026-12-02 |
| T1 | Tap "Three toasts" once; watch the bottom for about seven seconds. | "Three toasts queued" on the top line; First, Second, Third appear one after another, about two seconds each, none skipped or replaced. | pass | reported as a whole, 2026-12-02 |
| V1 | Tap "Greet" several times with different names. | Each tap answers at once, no crash. | pass | reported as a whole, 2026-12-02 |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw.

## ri-20 · A guarded segue and a character filter (remaining-issues 16)

Start from the launcher: **ri-20 · A guarded segue and a character filter**, then **Code screen**. `Original/` is the iOS original, written for the run and not touched by OneNative: `Ri20Main.storyboard` (a navigation controller, Home and Detail) and the two controllers (`shots/ri-20/ios-sample/` has the same files). Home's field takes only letters and digits (`CharacterSet.alphanumerics.inverted`); its Continue segue is guarded by `shouldPerformSegue(withIdentifier:sender:)` (the field must not be empty). On Android the entry is the Compose OneNative converted from the same storyboard (c96a67b1 plus the ticket's changes; the report is `shots/ri-20/conversion-report.md`). Converting it showed a generator bug that is fixed: a safe-area constraint on the leading or trailing edge wrote `PaddingValues.calculateStartPadding` (there is none, and `LocalLayoutDirection.current` was read inside `constrainAs`), so the screen did not compile.

Emulator side (run by Claude on this PC, 2026-12-01): Continue with an empty field does nothing (the screen is unchanged, `shots/ri-20/a2-empty-continue.png`); typing "Ab-1 ..." keeps only the letters and digits (`a3-typed.png`: the dash and the space did not appear); Continue with text opens Detail ("This is Detail", `a4-detail.png`).

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| S1 | "Code screen": with the field empty tap "Continue". | Nothing happens: still "Code", no Detail. | pass | reported as a whole, 2026-12-02 |
| S2 | Type abc123 and tap "Continue". | "Detail" slides in saying "This is Detail", with the bar's back button. | pass | reported as a whole, 2026-12-02 |
| S3 | Go back, clear the field, tap "Continue". | Home again; with the field empty Continue does nothing once more. | pass | reported as a whole, 2026-12-02 |
| C1 | Try to type a space, a dash, "!" and "_", then letters and digits (Ab-1 !2). | Only the letters and digits appear (Ab12). | pass | reported as a whole, 2026-12-02 |
| C2 | With Ab12 delete a character at a time. | Each delete works, down to an empty field. | pass | reported as a whole, 2026-12-02 |

The original is built by Codemagic like every feature; `Ri20Main.storyboard` is the first storyboard of the app. If the build fails on it, that is the first thing to look at.

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw.

## ri-21 · A table of custom cells and a XIB view (remaining-issues 17)

Start from the launcher: **ri-21 · A table of custom cells and a XIB view**, then **Contacts**. `Original/` is the iOS original, written for the run and not touched by OneNative: `Ri21Main.storyboard` (a navigation controller, a `UITableViewController` with a custom prototype cell and a segue from it, and Detail), `Ri21BadgeView.xib` (the reusable view, loaded with `Bundle.main.loadNibNamed`) and the Swift (`shots/ri-21/ios-sample/` has the same files). On Android the entry is the Compose OneNative converted from the same storyboard and XIB (the report is `shots/ri-21/conversion-report.md`). Converting it showed four gaps, all fixed in OneNative: a segue from a custom prototype cell was refused; a XIB whose owner's outlet to its view is `contentView` (the `loadNibNamed(owner: self)` pattern) was refused; the one-line `if segue.identifier == "x", let d = segue.destination as? T, let row = tableView.indexPathForSelectedRow?.row` was outside the translated `prepare(for:)`; a `var name = ""` of an inferred type was not a passed property; and a `UITableViewController` class was also written as a Kotlin class with TODO stubs. Not translated, so left out of the sample: a title set from code (`title = name`).

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| L1 | Open "Contacts". | Three rows, each with a bold name and a grey role under it and a disclosure arrow: Ada Lovelace (Analyst), Grace Hopper (Admiral), Alan Turing (Mathematician). | Pass | iPhone run |
| D1 | Tap "Grace Hopper". | Detail slides in with the bar's back button and shows "Grace Hopper" in large bold type. | Pass | iPhone run |
| B1 | On Detail look under the name. | A blue box, 200 wide, with "Verified contact" in bold white text, centred. | Pass | iPhone run |
| D2 | Go back and tap "Alan Turing". | Detail shows "Alan Turing", with the same blue box below. | Pass | iPhone run |

The original is built by Codemagic like every feature; `Ri21BadgeView.xib` is the first XIB of the app that the Swift loads itself. If the build fails, that is the first thing to look at.

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw.

## ri-22 · Bark, round trip (remaining-issues 18)

Start from the launcher: **ri-22 · Bark, round trip**, then **Bark**. `Sources/Ri22Bark/Generated/` is OneNative's Swift for Bark (Bark iOS -> Android -> iOS), untouched (conversion report: `shots/ri-22/conversion-report.md`); `Ri22BarkRoot` is the host written for the run: a list of the eight screens that were translated whole, each pushed on a navigation stack. Twelve other screens are placeholders and are not listed. The Swift compiled on 2026-12-05 (Xcode 26.6); this is the first run. Some code is still a stub that stops the app when it is reached (`BarkApi.parameters`, the Realm queries, `AESCryptoModel.iv` and `decrypt`, `MarkdownText.configuration`, the DropDown view): when a screen stops, write the step and what you saw in Notes. The Android app of the round trip runs in the Android demo app (**Start Bark**), to put beside the iPhone: its Service, History and Settings tabs and its server and sound screens.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| S1 | Open "Bark". | Bark opens on its Service tab (the server title, the notification card, the usage examples, Server List / Encryption Settings / Custom Sounds, Docs) with the tabs Service, History Message and Settings at the bottom, as the Android app does. The app does not close. | | |
| S2 | Look at the Service tab; tap the GET, POST and JSON examples. | Bark's home screen draws (or stops: say which). Back returns to the list. | | |
| S3 | Open the History Message tab. | The screen draws, empty. It may stop (database queries are stubs). | | |
| S4 | On the Service tab tap Server List. | Both draw. Typing an address works; saving may stop. | | |
| S5 | Open the Settings tab; then, on the Service tab, tap Encryption Settings. | Both draw. The algorithm, mode and key fields take input; computing the IV or decrypting stops (stubs). | | |
| S6 | On the Service tab tap Custom Sounds. | Each draws or stops. Sound rows may be blank. | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw.

Emulator side (run by Claude on this PC, 2026-12-06): Start Bark in the Android demo app: the Service tab draws (the server title, the notification card, the usage examples with the curl text for the current server, Server List / Encryption Settings / Custom Sounds, Docs) and so does the History tab (empty); no crash in logcat. Screenshots: `shots/ri-22/android-home.png`, `android-history.png`. Not every screen was tapped through. 39 members of the Android app are declined stubs (`shots/ri-22/android-conversion-report.md`).

Regenerated 2026-12-11 (OneNative remaining-issues 55), after the iPhone run of that day found Server List crashing: `BarkApi.parameters` was a `fatalError` stub that every request reads (the Server List pings its servers when it opens); it is a `switch` over the API's cases now. The same regeneration makes the Realm message model a RealmSwift `Object` again and declares `Date.lastHour` / `yesterday` / `lastMonth`; OneNative's type-check of the whole framework with `Ri22BarkRoot` gives 0 errors. The 27 files of Bark's watchOS target that an earlier conversion had left in `Generated/` are gone (nothing used them); with them went Bark's `CryptoSettingManager`, so Encryption Settings opens with no saved fields. To check on the iPhone: S4 (Server List opens and lists `api.day.app`), and the steps as before. Known differences from Android (Settings layout, History's missing search and buttons, Service's button and code styles) are listed in OneNative's ticket 55.

Regenerated again 2026-12-20 (OneNative ticket 55, commit ce5b2823): Bark's round trip builds with Xcode with 0 errors, and on an iPhone simulator (iPhone 17 Pro, iOS 26.5) every tab and pushed screen opens: Service, History Message (empty), Settings, Server List, Encryption Settings and Custom Sounds. History and Custom Sounds stopped on opening before this (stubs, now translated). A simulator is not this run: on the iPhone, go through S1 to S6 and D1 to D4. Still stubs that stop the app when tapped: Send Test on the Service tab, decrypting in Encryption Settings, the pop-up messages (HUD), the Markdown of a message and the QR code image.

Differences from Android to check on the same run (OneNative ticket 55, 2026-12-20; put the Android app's **Start Bark** beside the iPhone, or its screenshots `shots/ri-22/android-home.png`, `android-history.png`). For each, say in Notes whether it is still there; a screenshot helps.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| D1 | Open the Settings tab. | As on Android: the section headers ("Message History", "Info", "Other") at the leading edge, no empty white box after each row, rows with a leading inset, "Unknown Status" beside Device Token, the footer text at the leading edge, and the Version line and the Privacy Policy / User Agreement links. | | |
| D2 | Open the History Message tab. | As on Android: a search field and the delete and export buttons; no help button that Android does not have. | | |
| D3 | Open the Service tab. | As on Android: the notification card while notifications are off (check the iPhone's state first); the code block with syntax colours in a monospace font, and the selected one of GET / POST / JSON marked; Copy, Send Test, Parameters and FAQs as rounded filled buttons, Copy's text at the leading edge; the setting rows' titles at the leading edge, their icons filled in colour; Android's light lavender background. | | |
| D4 | On the Service tab tap Encryption Settings. | As on Android: three drop-down fields (Algorithm, Mode, Padding) and a key field under their labels. On the simulator only the labels and the Copy button showed (OneNative declines the drop-down and the key field today). | | |

## ri-23 · An Android XML sample, converted (remaining-issues 19)

Start from the launcher: **ri-23 · An Android XML sample, converted**, then **RecyclerViewSimple**. `Sources/Ri23RecyclerViewSimple/Generated/` is OneNative's SwiftUI, untouched, for Google's RecyclerViewSimple sample (android/views-widgets-samples, Apache License 2.0; the sample's files are in `shots/ri-23/android-sample-src/`, the conversion report is `shots/ri-23/conversion-report.md`), in a framework of its own because its screen is called `ActivityMainView`, as ri-13's is. The Android original runs in the Android demo app (**RecyclerViewSimple**), to put beside the iPhone: the sample's own layouts and adapter, names prefixed. This is the first run of an Android XML sample on a phone.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| S1 | Open "RecyclerViewSimple" and read the list. | Thirteen names: Lily, Poppy, Sunflower, Freesia, Daisy, Rose, Daffodil, Lavender, Peony, Lilac, Dahlia, Tulip, Dandelion; each one line of large text at the left; no row says "TextView". | pass | reported as a whole, 2026-12-04 |
| S2 | Scroll to the end and back. | Smooth; Dandelion is the last row, Lily the first; nothing repeated or missing. iOS shows row separators and an inset that Android's original does not: expected. | pass | reported as a whole, 2026-12-04 |
| R1 | Rotate to landscape and back. | The same thirteen names, usable in both orientations. | pass | reported as a whole, 2026-12-04 |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw.

Emulator side (run by Claude on this PC, 2026-12-03): the original in the Android demo app (**RecyclerViewSimple**): the thirteen names in order, one line each at 50 dp, no separators, the text in the sample theme's grey (the iPhone's is the default black: a known colour difference). Screenshot: `shots/ri-23/android-run.png`.

Parity (reported by the user, 2026-12-04): the Android original and the iPhone looked the same.

## ri-24 · SwiftData, App Intents and the macros (remaining-issues 22)

Start from the launcher: **ri-24 · SwiftData, App Intents and the macros**, then **Memos** or **Fonts (UIKit table)**. `Sources/Ri24SwiftInterface/Generated/` and `Sources/OneNativeDemo/Features/Ri24SwiftInterface/Generated/AppIntents.swift` are OneNative's Swift, untouched, for a small Android app written for this run (a Room entity and DAO, a ViewModel, a screen and a static App Shortcut; its files are in `shots/ri-24/android-sample-src/`, the conversion report is `shots/ri-24/conversion-report.md`): Room became SwiftData (`@Model`, `#Predicate`, `FetchDescriptor`), the shortcut an App Intent with an AppShortcutsProvider. Only the generated `@main` app is not copied. `Ri24SwiftInterfaceRoot.swift` (written for the run) adds a lab with `@Query`, `@Observable`, `LabeledContent`, `Section(content:footer:)`, `#Preview` and a UIKit table of font designs.

What this checks: OneNative type-checks generated Swift on Windows against its own interface of Apple's APIs. All of this feature's Swift passed that check with 0 errors before the push; **the Xcode build is the check that Apple's SDK agrees** (a build error here would be an API the interface declares wrongly), and the steps check that the converted SwiftData code behaves as the Android original. The Android original runs in the Android demo app (**Memos**).

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| B | The Codemagic / GitHub Actions build. | The app builds (the framework Ri24SwiftInterface compiles under Apple's compiler). | | pass | reported as a whole, 2026-12-11 |
| S1 | Open "Memos". Add "Milk", then "Apples". | The field empties after each Add. The list shows Apples, then Milk (sorted by title). Memos 2. | | pass | reported as a whole, 2026-12-11 |
| S2 | Swipe left on Milk, tap Pin. | An orange pin on Milk. Both Pinned counts show 1. | | pass | reported as a whole, 2026-12-11 |
| S3 | Swipe left on Apples, tap Delete. | Only Milk is left, pinned. Memos 1, both Pinned counts 1. | | pass | reported as a whole, 2026-12-11 |
| S4 | Close the app completely, reopen, open "Memos". | Milk is still there and pinned; "Pinned (#Predicate)" 1. "Pinned (the ViewModel's count)" shows 0 until the next Pin or Delete (the ViewModel only counts after those, on Android too). | | pass | reported as a whole, 2026-12-11 |
| S5 | Tap "Tap" three times. | "Taps (@Observable)" goes 1, 2, 3; the footer says "Numbers: 1 3". | | pass | reported as a whole, 2026-12-11 |
| S6 | With "Memos" open, go Home, search for "New memo" (or the Shortcuts app under OneNative Demo) and run it. | "New memo" is an action of OneNative Demo; running it returns to "Memos" with a new memo "From the shortcut". | | pass | reported as a whole, 2026-12-11 |
| U1 | Open "Fonts (UIKit table)". | Four taller rows: "Default 0123", "Serif 0123" (serifs), "Rounded 0123", "Monospaced 0123", semibold; tapping does not highlight. | | pass | reported as a whole, 2026-12-11 |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

Emulator side (run by Claude on this PC, 2026-12-11): the original in the Android demo app (**Memos**): Milk and Apples added and listed by title (Apples first), Milk pinned (Pinned 1, the ViewModel's count 1), Apples deleted (Memos 1); after a force-stop and relaunch Milk is still there and pinned, the ViewModel's count 0 until the next action. Screenshot: `shots/ri-24/android-run.png`.

Parity (reported by the user, 2026-12-11): ri-24 passed: the app built under Xcode with the ri-24 framework (Apple's compiler accepts what OneNative's interface accepted), and the steps ran as listed.

## ri-29 · Round trip: iOS to Android and back to iOS (remaining-issues 29)

Start from the launcher: **ri-29 · Round trip: iOS to Android and back to iOS**, then **Notes**, **Models**, **Tabs** or **Structure report**. `OneNative roundtrip <project> --no-build` (OneNative master 67e4111) converted OneNative's notes, models and tabs samples (A, `OneNative.Tests/Fixtures/Projects`) to Android (B) and back to iOS (A'), and compared A with A' by structure: 0 differences for all three (notes 21 facts, models 12, tabs 9). `Sources/Ri29/` holds each sample twice, untouched: `<Sample>Original/Original/` is A and `<Sample>RoundTrip/Generated/` is A', six frameworks (the samples share names). Only their `@main` apps are left out (the tabs original's is cut from `TabsApp.swift`); each framework's one written file is its root, what that app's window showed. Each sample's page has a switch at the top: Original, Round trip, or Both (A above A'). The report page lists every fact the comparison counted, with how many times A, B and A' have it (`Ri29Facts.swift`, the three structure files copied).

What this checks: A' has never been compiled (the PC has no `swiftc`, so the round trip ran with `--no-build`), so **the build is the first type-check of the round-tripped Swift**; the phone is the first time anyone uses it. The structure comparison counts screens, controls, texts, rows, navigation and model fields, not icons, styles or whether a tap works, so R1 to R3 check what it cannot. The Android demo app shows B, the middle step (**Notes**, **Models** and **Tabs** under ri-29, `android/.../ri29notes`, `ri29models`, `ri29tabs`, the Kotlin as OneNative wrote it).

Expected from reading A' (findings if the phone confirms them): on the round-tripped notes, tapping Hello should not open the detail, because `.navigationDestination` is attached to the `NavigationStack` instead of inside it, and the row's tap pushes the route without setting `selectedNote` first (the Kotlin sets it), so the detail would force-unwrap `nil` if it were reached. On tabs, the Settings tab's gear icon is already gone in B (an empty Android icon), the Home icon comes back as `house.fill`, and the Form comes back as one rounded card.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| B | The GitHub Actions build of the IPA. | The app builds: the frameworks Ri29NotesRoundTrip, Ri29ModelsRoundTrip and Ri29TabsRoundTrip compile under Apple's compiler. | | |
| R1 | Open "Notes". On Original: tap Add, close the sheet, tap Hello, toggle Liked. Switch to Round trip and do the same. | Both: title Notes, Add at the top right, one row (Hello, First note, chevron); Add opens a sheet "New note"; Hello opens Hello (large), First note, a Liked switch, Share. Expected finding: Hello does not open on Round trip (or the app closes). | | |
| R2 | Open "Models", switch between Original and Round trip. | Both: "Hi", then "plain", centred. | | |
| R3 | Open "Tabs". On each version look at both tabs and flip Notifications. | Home: a star above Welcome. Settings: Notifications (on), Version 1.0. Expected on Round trip only: no gear on the Settings tab, a filled house, Settings as one rounded card. Anything else is a finding. | | |
| R4 | Open "Structure report". | notes 21 facts, models 12, tabs 9, each 0 differences. In models, five fields have B 1 and A, A' 0 (Kotlin's computed properties read as fields): not differences. | | |
| R5 | Tap "Copy results" and paste them to Claude with what you saw in R1 to R3. | Starts with "ri-29 round trip", the iOS version, one line per sample. | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.
## ri-30 · Behaviour checklist on both platforms (remaining-issues 30)

Start from the launcher: **ri-30 · Behaviour checklist on both platforms**, then **Notes** (steps N1 to N9) and **Tabs** (T1 to T3). Do the same steps in the Android demo app (ri-30, **Notes** and **Tabs**) and record both phones. iOS to Android: on the iPhone, OneNative's notes and tabs samples as written (`Features/Ri30BehaviourChecklist/Original/`, types renamed with `Ri30` because the app shares type names, the `@main` App structs left out); on Android, OneNative's converted Compose of the same samples (`android/.../ri30notes`, `android/.../ri30tabs`, OneNative 3a3f5cc, untouched).

What this checks: `OneNative checklist` writes each screen's checklist from the source and checks it statically on the converted app; for these two samples it found every check on both sides (notes 17 of 17, tabs 6 of 6). The steps are those checks, done by hand on the running apps, so a difference here is something the static reading missed. T2's tab tap is how you reach Settings; OneNative's checklist does not read tab items yet.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| N1 | Open "Notes". | A screen titled "Notes" with a list of one row. | | | |
| N2 | Read the row. | "Hello" over "First note"; the whole row is one button. | | | |
| N3 | Look at the top bar. | A button "Add". | | | |
| N4 | Tap "Add", then close the sheet. | A sheet that shows "New note"; back on the list after closing it. | | | |
| N5 | Tap the row. | The note's screen opens, with a way back to "Notes". | | | |
| N6 | Read the note's screen. | "Hello" (large) and "First note". | | | |
| N7 | Look under the texts. | A switch "Liked", off. | | | |
| N8 | Tap the switch, then again. | On, then off; nothing else changes. | | | |
| N9 | Tap "Share". | A button "Share" under the switch; tapping it does nothing (its action is empty in the original). | | | |
| T1 | Open "Tabs". | Home: a star and "Welcome", a tab bar of Home and Settings. | | | |
| T2 | Tap "Settings" in the tab bar. | A list with a switch "Notifications" (on) and "Version 1.0". | | | |
| T3 | Tap the "Notifications" switch. | It turns off; tap again and it turns on. | | | |

Anything that differs between the phones: screenshot both, name the step in Notes and say what each showed.

## ri-31 · Logic parity: the same inputs give the same outputs (remaining-issues 31)

Start from the launcher: **ri-31 · Logic parity: the same inputs give the same outputs**, then **Run the vectors**. `Sources/Ri31Logic/` is what `OneNative logic <project> --embed <Name>` wrote (OneNative branch `remaining-issues-31-wider-vectors`, draft PR #4), untouched: for each project, a Swift type with its vectors (each builds a model or enum from one set of inputs and prints every property in one format), the measured models (copies of their declarations alone) and `expected`, what the Kotlin side printed for the same vectors on the PC. JetNews (Android to iOS, compose-samples 924e1b5): OneNative's Swift for 10 models and enums, compared with Google's original Kotlin, 97 vectors. notes and models (iOS to Android, OneNative's own samples): the original Swift, compared with OneNative's Kotlin, 11 and 25 vectors. The page runs the Swift side on the phone and compares line by line; a case name is compared as OneNative compares it (`CodeBlock` and `codeBlock` are one case). A Swift trap ends the app: the page saves after every vector, so the next Run carries on after the one that stopped it and lists it.

What this checks: the Swift vectors have never been type-checked (the PC has no `swiftc`), so **the build is the first check**; the run is the first time the two platforms' values are compared. The Android side (`android/.../ri31/`) runs the same vectors on Kotlin (**Run the vectors** in the Android demo app).

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| B | The GitHub Actions build of the IPA. | The app builds (the framework Ri31Logic compiles under Apple's compiler). | | |
| L1 | Open "Run the vectors", tap Run. | Three rows: JetNews 97 vectors, notes 11, models 25, each with how many agree. The app stays open; if it closes, open the page again and tap Run. | | |
| L2 | Read the differences under each row. | Each names a property, the iPhone's value and Kotlin's. Expected in models: `Message#11.isLong` (three thumbs-up with a skin tone: Swift counts 3 characters, Kotlin 12 chars). Any other difference is a finding. | | |
| L3 | Tap "Copy results" and paste them to Claude. | Starts with "ri-31 logic parity", the iOS version, one line per project, then each difference and the iPhone's lines for those vectors. | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

PC side (run by Claude, 2026-12-19): the Kotlin vectors, compiled with the same copied models, print exactly the 344 JetNews lines (and the notes and models lines) that the iPhone compares with.

## ri-32 · One command on a project outside the set (remaining-issues 32)

Start from the launcher: **ri-32 · One command on a project outside the set**, then **Recipes** (steps V1 to V4) and **Verify table** (V5). Do V1 to V4 in the Android demo app too (ri-32, **Recipes**) and record both phones. iOS to Android: on the iPhone, a recipes list written for this run as a project that is not in OneNative's acceptance set (`Features/Ri32OneCommand/Original/`, the same project as OneNative's `VerifyCommandTests`, types renamed with `Ri32`); on Android, the Compose that `OneNative convert Ri32Recipes --verify` wrote for it (`android/.../ri32recipes`, OneNative 7f1b078, untouched).

What this checks: ticket 32's command ends with the scoreboard's table for the user's project and says what the numbers do not prove. For this project it printed checklist differences 0, stubs 0, declined items 0; compile errors not measured (the PC had no Android SDK), round-trip errors not measured with 7 differences (ticket 66), logic not measured. A difference between the phones in V1 to V4 means the table was not true. The command's first run on this project found that a link row's title was dropped on Android (ticket 65, fixed before this build: V2). V4 checks where a link row goes, which the checklist does not check yet.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions build of the IPA (and `./gradlew :app:assembleDebug --offline` for Android). | Both build. The Android build also needed the ri-29 entry list closed in `Entries.kt` (fixed in this commit). | | | |
| V1 | Open "Recipes". | A screen titled "Recipes" (large title) with a list: a switch "Vegetarian only" (off), then two rows "Soup" and "Salad", each with a chevron. | | | |
| V2 | Read the two link rows. | "Soup" and "Salad" on the left of each row. An empty row with only a chevron is ticket 65's bug. | | | |
| V3 | Tap "Vegetarian only", then tap it again. | It turns on, then off. The rows do not change (the original filters nothing). | | | |
| V4 | Tap "Soup", read the screen, go back, then tap "Salad". | Soup: "Soup" over "20 minutes", with a way back to "Recipes". Salad: "Salad" over "10 minutes". | | | |
| V5 | iPhone: open "Verify table" and compare it with V1 to V4. | Checklist differences 0, stubs 0, declined items 0; compile errors and logic "not measured" with the reason. | | n/a | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-33 · Array and Data forms Telegram uses (remaining-issues 33)

Start from the launcher: **ri-33 · Array and Data forms Telegram uses**, then **Run the forms** (F1). Do the same in the Android demo app (ri-33, **Run the forms**: F2) and record both phones. iOS to Android: on the iPhone, a class written for this run that calls the five Foundation forms ticket 33 fixed (`Features/Ri33ArrayForms/Original/Ri33Forms.swift`, OneNative's test fixture `Forms` renamed `Ri33Forms`); on Android, the Kotlin OneNative wrote for it (`android/.../ri33/Ri33Forms.kt`, OneNative 90e7d83, untouched).

What this checks: Telegram-iOS uses `insert(contentsOf:at:)`, `sort(by:)`, `removeSubrange`, `Data(count:)` and `Array(xs[a..<b])` hundreds of times, and OneNative's UIKit mode wrote them with their Swift labels (`insert(contentsOf = ys, at = 0)`), which does not compile on Android. The new Kotlin compiled on the PC and gave the expected values there; the expected values themselves were written by hand (the PC has no Swift compiler), so F1 checks them against real Swift, and F2 checks OneNative's Kotlin on a phone.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions build of the IPA (and `./gradlew :app:assembleDebug --offline` for Android). | Both build. | | | |
| F1 | iPhone: open "Run the forms" and tap Run. | "17 of 17 give the expected value"; every row "same" in green. A red row: note its id (the expected value is not what Swift gives). | | n/a | |
| F2 | Android: open ri-33, "Run the forms", and tap Run. | The same 17 of 17, every row "same". A red row is a conversion that changes the value. | n/a | | |
| F3 | On each phone tap "Copy results" and paste both into the chat with Claude. | Each starts with "ri-33 array and data forms", the platform, the count, then one line per call. | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-45 · Auto Layout runtime: stacks and wrapping text (remaining-issues 45)

Start from the launcher: **ri-45 · Auto Layout runtime: stacks and wrapping text**. iOS to Android: the iPhone builds real `UIStackView`s (and a view whose content wraps like a label: `Ri45WrappingView`) with iOS's own Auto Layout and compares every frame with the table OneNative's solver gives (`Ri45Cases.swift`, generated by OneNative's `tools/autolayout-runtime/generate-ri45-cases.sh` from `StackCases.kt`; change them there, not here). The Android app lays the same cases out with OneNative's `AutoLayoutContainer` (A1), and shows OneNative's Compose for `Original/Ri45FormViewController.xib` (a form written for this run) with real `Text` and `Button` children (A2).

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds of the IPA and the APK. | Both build. | | | |
| T1 | iPhone: Start the stack check. Read the line at the top. | "15 of 15 cases match the solver" in green, and PASS on every card. A FAIL card: screenshot it and name the case. | | n/a | |
| T2 | iPhone: read "Fill proportionally", "Equal spacing" and "Equal centering"; open "Show the layout". | Proportionally: a 96.7 wide, b 193.3. Equal spacing: b at x 130, c at x 270. Equal centering: b at x 125. | | n/a | |
| T3 | iPhone: read the two "A text that wraps" cards. | Pinned: 280 x 40 (two lines), the view below at y 68. In the stack: 60 high (three lines), the button at y 88. | | n/a | |
| A1 | Android: ri-45, "Start the stack check". | "15 of 15 cases match the solver", PASS on every card (the same table, laid out by the Compose container). | n/a | | |
| T4 | iPhone "Show the original form" beside Android "Show the converted form". | The same arrangement: the bold title, the text over two or three lines, the three steps spread across with "2 Code" centred, Resend and Continue side by side of equal width, and below them "Total due" and the large "12.00" sitting on one baseline. Fonts and button styles differ by platform. | | | |
| T5 | iPhone: rotate the phone on the stack check. | The numbers do not change (a fixed 320 x 480 container). | | n/a | |
| T6 | iPhone: read "Fill, equal hugging" and "A text baseline". | Equal hugging: a 190 wide, b 80 (the first view takes the extra width; if b is the wider one, iOS stretches the last view: say so). Baseline: b's top at y 48. | | n/a | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw.

## ri-50 · A storyboard of scenes, and a view's own XIB (remaining-issues 50)

Start from the launcher: **ri-50 · A storyboard of scenes, and a view's own XIB**. iOS to Android: `Original/` is the iOS original, written for the run and not touched by OneNative. `Ri50Library.storyboard` names no initial view controller, so it is a library of scenes the app instantiates by storyboard identifier (as Wikipedia's `LibrariesUsed` and `WMFReferencePanels` are): `Ri50ListViewController` opens `Ri50DetailViewController` by a show segue, and `Ri50AboutViewController` is joined to no scene. `Ri50BadgeView.xib` is a view class's own XIB in the `instantiate(withOwner: nil)` shape (its top-level view names the class). On Android the entries are OneNative's Compose for the same files, untouched (report: `shots/ri-50/conversion-report.md`): the flow as a NavHost, About as a screen of its own, the XIB as `Ri50BadgeViewScreen`. The same sample ran on an iPhone 17 Pro simulator and the Android emulator on 2026-12-19 (branch `ri-50`, `capture/samples/storyboard-scene-library`): same x and sizes, the segue works on both.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds of the IPA and the APK. | Both build. | | | |
| L1 | Open "Open the list". | "Libraries" at the top left, 20 in from the left edge and 20 below the status bar area, and an "Open detail" button 20 below it, at the same left edge. | | | |
| S1 | Tap "Open detail". | The Detail screen comes in: "Detail" and, 20 below it, "Opened by a show segue", both 40 in from the left edge and starting 40 below the status bar area. | | | |
| A1 | Back to the launcher; open "Open About". | "About" at the top left and "A scene no segue joins" at the bottom left, 20 above the home indicator area. Nothing opens anything else. | | | |
| B1 | Open "Show the badge view". | A white box with a grey outline, 240 wide and 80 high, centred: "New" in its top left corner and "3 items" in its bottom right corner, each 12 in from the side. | | | |
| C1 | Put the iPhone and Android screens side by side. | The same arrangement. The iPhone's views sit lower by its taller status bar area; the Android button is 48 high instead of 44 (known, ticket 81). | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw.

## ri-53 · Compose animations against the originals (remaining-issues 53)

Start from the launcher: **ri-53 · Compose animations against the originals**. Android to iOS: the Android app's ri-53 runs the Compose original (`android/app/src/main/java/com/onenative/ri53/Animations.kt`, written for the run from four animation shapes of Google's compose-samples); the iPhone runs OneNative's SwiftUI for it, untouched (`Sources/Ri53Animations/Generated/`, report: `shots/ri-53/conversion-report.md`), in a framework of its own. Each shape has a colour of its own: red, a Transition handed to a child (JetLagged's sleep bar); green, an Animatable (Jetchat's focus scale); blue, keyframes in an infinite transition (Jetcaster TV's loading indicator); magenta, infinite values per item of a loop (JetLagged's bubbles). Everything starts 1.5 s after the screen opens. The same sample ran on an iPhone 17 Pro simulator on 2026-12-19 (branch `ri-53`, `capture/samples/compose-animations`), measured frame by frame against the Kotlin's values: within 4 points or 4 degrees everywhere.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds of the IPA and the APK. | Both build. | | | |
| R1 | Open "Start the converted animations" and watch the red bar at the top left. | A short red bar (20 high) for about a second and a half, then it grows downwards at an even speed to 140 high in one second and stays. | | | |
| G1 | Watch the green square beside it, from the start. | At the same moment as the red bar, the small green square (40) grows evenly from its centre to three times its size (120) in one second and stays. | | | |
| B1 | Watch the blue bar below, for a few turns. | It appears flat when the others start, turns a quarter turn quickly (half a second), then slowly to 135 degrees (one more second), then to a half turn (half a second), and starts again from flat, without stopping. | | | |
| M1 | Watch the three magenta squares at the bottom right. | They appear at the top together and move down and up again without stopping: the left one takes 1 s each way, the middle one 1.5 s, the right one 2 s. | | | |
| C1 | Put the iPhone and Android screens side by side (open both at the same moment). | The same movements at the same speeds. | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw.
## ri-26 · A real SwiftUI app: Countries (remaining-issues 26)

Start from the launcher: **ri-26 · A real SwiftUI app: Countries**, then **Countries**. `Sources/Ri26Countries/Original/` is nalexn/clean-architecture-swiftui (MIT), unchanged except that the `@main` attribute of `Core/App.swift` is left out and that one line; it is the SwiftUI app OneNative converts to Android in remaining-issues 26 (0 compile errors, 0 stubs, 0 declined on the scoreboard). This run records how iOS really behaves; the Android demo app's ri-26 (OneNative's Kotlin and Compose for the same source) is compared with it. **The data is bundled**: restcountries.com, the original's backend, is gone (v2 and v3 answer "deprecated"; v5 needs an API key), so its list and details come from `Sources/Ri26Countries/Fixtures/` (250 countries, from mledoze/countries and the World Bank; `tools/ri26-fixtures.js`), served in the session the original builds (one line of `AppEnvironment.swift`). The flags still come from flagcdn.com, so they need the network. The app now needs **iOS 18** (the original's `@Entry` environment values), so the demo app's deployment target is 18. The original's app delegate is not wired here: "Allow Push" asks for the permission only.

| # | What to do | What you should see | Result | Notes |
|---|---|---|---|---|
| B | The Codemagic / GitHub Actions build. | The app builds (the framework Ri26Countries compiles in Swift 5 mode with the EnvironmentOverrides package). | | |
| L1 | Open "Countries" (network on, for the flags). | A "Countries" title with a search field, an "Allow Push" button in the bar, a spinner, then the countries in alphabetical order (Afghanistan, Åland Islands, Albania, …). | | |
| L2 | Type "uni" in the search field, then "zzz". | "uni" narrows the list to names containing it (United Kingdom, United States of America, Tanzania, …). "zzz" shows "No matches found". Clearing brings everything back. | | |
| D1 | Clear the search, tap Afghanistan. | The flag at the top, "Basic Info" (AFG, the population, the capital Kabul), "Currencies" (the Afghan afghani), "Neighboring countries". | | |
| D2 | Tap the flag. | A sheet with the larger flag, the country's name as its title and a "Close" button. | | |
| D3 | Tap "Close" (or swipe the sheet down). | The sheet is gone; the details are as they were. | | |
| D4 | Tap the first neighbour (China?), then its first neighbour, then go back twice. | Each tap pushes that country's details; each back pops one, back to Afghanistan. | | |
| P1 | Back to the list, tap "Allow Push". | iOS asks whether OneNative Demo may send notifications; afterwards the "Allow Push" button is gone. | | |
| K1 | Close the app completely, airplane mode on, open the app and "Countries", open Afghanistan. | The list is there at once (SwiftData). Afghanistan's details open (bundled data); only the flag cannot load without the network. Airplane mode off afterwards. | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-270 · Pictures decoded off the main thread (remaining-issues 270)

Start from the launcher: **ri-270 · Pictures decoded off the main thread**, then **Posters** on the iPhone, and **Posters, before the fix** and **Posters** in the Android demo app. iOS to Android: on the iPhone, a page of 24 large pictures written for this run in MovieSwiftUI's shape (`Features/Ri270PicturesOffMain/Original/`: `dataTaskPublisher` and `tryMap` in the service, `receive(on: DispatchQueue.main)` in the loader, a cache that makes the loaders); on Android, the Kotlin that `OneNative convert` wrote for it, untouched: `android/.../ri270posters` with ticket 270's fix (OneNative PR 139, `.flowOn(Dispatchers.Default)`) and `android/.../ri270before` from OneNative master without it. The two Kotlin folders differ only in that line and its imports.

What this checks: ticket 270 found that the converted app decoded every picture on the main thread, so MovieSwiftUI's movie page stayed white for minutes on the emulator. "Ticks" counts ten times a second on the main thread, so it stops whenever the main thread is busy. The pictures come from picsum.photos: the network must be on.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds (IPA and Android debug APK). | Both build. | | | |
| P1 | iPhone: open "Posters", watch Ticks while the pictures come in, then scroll down and up. | Ticks counts up about ten a second and does not stop while the 24 pictures appear. Scrolling is smooth. | | n/a | |
| P2 | Android: open "Posters, before the fix", watch Ticks, then scroll down and up. | The bug: Ticks stops or jumps while pictures are decoded, scrolling stutters. Note about how long it stopped; if it never stops, the phone hides the bug. | n/a | | |
| P3 | Android: close the app (swipe it away), open it again, open "Posters", watch Ticks, then scroll down and up. | Ticks counts up about ten a second without stopping while the pictures appear, as on the iPhone. Scrolling is smooth. | n/a | | |
| P4 | Compare the pictures of "Posters" on the two phones. | The same 24 pictures in the same places, three to a row, none missing. | | | |

## ri-242 · Plain Codable numbers are read as Swift reads them (remaining-issues 242)

Start from the launcher: **ri-242 · Plain Codable numbers are read as Swift reads them**, then **Read the JSON texts**. iOS to Android: on the iPhone, `Features/Ri242PlainNumbers/Ri242Models.swift` (a plain `Codable` struct, a type with its own `init(from:)` that reads one, and three readers: `JSONDecoder()`, one with `convertFromSnakeCase`, and the own type); on Android, what OneNative wrote for that file (`android/.../ri242`: `Ri242Models.kt` and the runtime files, untouched apart from their package; OneNative branch `claude/ticket-242`, PR #142).

What this checks: Swift's `JSONDecoder` takes `"1"` for no `Int`, `1.0` for one, `1.5` for none, and `"true"` for no `Bool`. kotlinx.serialization took `"1"` for an `Int`; OneNative's runtime now reads a plain type's members as Swift does, as it already did for a type with its own coding code (ADR 0032). The last 12 lines check item 3 (OneNative PR #147, branch `claude/ticket-242-more`): a type with its own `init(from:)` catches and throws the cases of `DecodingError`, reads its `codingPath` (an array's value is `Index 0`), and a generic enum codes itself. The PC has no Swift and no serialization plugin: the expected lines come from the converted Kotlin on the JVM, with the models' serializers written by hand as the plugin writes them. **N1** is the first time Swift reads these texts; **B** and **N2** the first time the converted Kotlin is built with the plugin and kotlinx.serialization 1.7.3.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds of the IPA and of the Android app. | Both build. | | | |
| N1 | iPhone: open "Read the JSON texts", tap Run. | "45 of 45 agree with Kotlin". A red line is a text Swift reads another way than OneNative's runtime: a finding for ticket 242. | | | |
| N2 | Android: open ri-242, "Read the JSON texts", tap Run. | "45 of 45 agree with the PC". | | | |
| N3 | Tap "Copy results" on each phone and paste them to Claude. | Starts with "ri-242 plain numbers", the system version and how many lines agree, then each difference. | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-245 · Formatting: what 230 left (remaining-issues 245)

Start from the launcher: **ri-245 · Formatting: what 230 left**, then **Formatting** on both phones. iOS to Android: on the iPhone, a screen written for this run (`Features/Ri245Formatting/Original/`: a `TextField(value:format:)` and 37 texts made with `NumberFormatter`, `RelativeDateTimeFormatter`, `DateFormatter`, `MeasurementFormatter`, `ByteCountFormatter`, `DateComponentsFormatter` and the format styles, each for English, Khmer and German); on Android, the Kotlin that `OneNative convert` wrote for it, untouched (`android/.../ri245formatting/screens`, OneNative branch `remaining-issues-245-formatting-what-230-left`). Only the Copy texts button above the screen is written by hand on each side.

What this checks: ticket 230 measured these texts on Linux (Swift's Foundation) and on the JVM (Android 15's ICU classes), never on a phone. Items 1 and 2 of ticket 245 are the texts on real devices: the number field sets its value only when it is left, a number in words, an ordinal and a time in a zone given by its seconds (whose runtime code changed in ticket 234), the natural units of `MeasurementFormatter` in Khmer, the short and narrow relative styles, `zeroFormattingBehavior`, and byte counts in Khmer and German. The rows 5a to 5c are ticket 245's new rules (lists, intervals, a verbatim date). Each row's grey code is the same on both phones.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds (IPA and Android debug APK). | Both build. | | | |
| F1 | Open "Formatting". Tap the Amount field, delete it, type 5678.9 without leaving the field and look at Value; then tap Return. | While typing, Value stays 1,234.50 (1.234,50 in German). After Return it is 5,678.90 and the field shows 5,678.9. | | | |
| F2 | Compare the Texts row by row on the two phones (the grey code above each text). | The same text on both phones in each row. Note every row that differs, with both texts. | | | |
| F3 | Tap "Copy texts" on each phone and paste both into the chat with Claude, saying which is which. | Starts with "ri-245 texts" and the system version, then one line per row. | | | |
| F4 | Set each phone's language to German, open "Formatting" again, Copy texts, paste to Claude; set the language back. | German separators in the field and Value; the first half of the "2d" rows (`ByteCountFormatter`, which follows the phone's language) in German. | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-241 · Structs that change (remaining-issues 241)

Start from the launcher: **ri-241 · Structs that change**, then **Struct changes** on both phones. iOS to Android: on the iPhone, a screen written for this run (`Features/Ri241StructChanges/Original/`: five small structs and a view whose buttons change them); on Android, the Kotlin that OneNative converted it to, untouched apart from its package (`android/.../ri241/screens`, OneNative branch `remaining-issues-241-structs-that-change`).

What this checks: a Swift struct is copied when it is assigned, and OneNative's Kotlin gives each change a new value (ADR 0031). Ticket 241 adds a `mutating` method that also returns a value (Pop, Push 9: Kotlin returns the changed value with it), a protocol's `mutating` method (Bump), `didSet` (Level up counts its changes; Clamp 30 is cut to 10 by its own `didSet`), a `subscript` with a `set` (Cell), the changes of a list and a set (Tidy: `removeAll`, `swapAt`, `sort`, `insert`, `remove`), and `for var` / `if var` (S6, which changes only local copies). The PC compiled the models with Kotlin 2.0.21 and ran these taps on the JVM; **B** is the first Gradle build of the converted screen, and **C1** to **C3** the first run of both on phones.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds (IPA and Android debug APK). | Both build. | | | |
| C1 | Open "Struct changes" before tapping anything. | S1 stack 3 items, last popped 0, size 0 · S2 counter 0 · S3 level 0, changes 0, clamped 0 · S4 cells 0 0 0 · S5 list 4 first 5, tags a · S6 copies 137, list 3. | | | |
| C2 | Tap Pop, Push 9, Bump, Level up, Clamp 30, Cell and Tidy, once each, in that order. | S1 stack 3 items, last popped 3, size 3 · S2 counter 1 · S3 level 1, changes 1, clamped 10 · S4 cells 0 5 0 · S5 list 3 first 1, tags b · S6 copies 137, list 3. | | | |
| C3 | Tap Pop twice, Level up twice and Clamp 30 once more. | S1 stack 1 items, last popped 2, size 3 · S3 level 3, changes 3, clamped 10; the other rows as in C2. | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-253 · A speech service a screen holds (remaining-issues 253)

Start from the launcher: **ri-253 · A speech service a screen holds**, then the entries below. iOS to Android, with the sound on: on the iPhone, a screen written for this run (`Features/Ri253HeldService/Original/`: `Ri253SpeechService` owns an `AVSpeechSynthesizer`, and `Ri253SpeakerView` holds one in `private let service = Ri253SpeechService()`); on Android, the Kotlin that OneNative converted it to, untouched apart from its package, twice: **Speaker** (`android/.../ri253/screens`, OneNative branch `remaining-issues-253-device-objects-held-by-a-screen`: `val service = remember { Ri253SpeechService() }`) and **Speaker, before the change** (`android/.../ri253before/screens`, OneNative master: `val service = Ri253SpeechService()`).

What this checks: a SwiftUI view that holds an object of a class of the app keeps that object while it is drawn again. Redraw changes the view's state; in Compose that runs the screen's function again, and before ticket 253 that made a new service, so Stop reached a new, idle service and the voice went on. Check shows which service the screen has ("Service N of M": N is the screen's service, M how many have been made since the app started) and whether it is speaking. **B** is the first build of the converted screens, and **S1** to **S3** the first run on phones.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds (IPA and Android debug APK). | Both build. | | | |
| S1 · iPhone | Open "Speaker". Tap Say. While it counts to twenty, tap Redraw three times, then Check, then Stop, then Check again. | Redraws: 3. The first Check reads "Service N of M, speaking: yes". Stop ends the voice at once. The second Check reads "speaking: no" with the same N. | | | |
| S2 · Android before the change | Open "Speaker, before the change" and do the same: Say, Redraw three times, Check, Stop, Check. | This is the bug: each Check shows a higher service number, the first Check reads "speaking: no" although the voice is speaking, and Stop does not stop the voice. | | | |
| S3 · Android with the change | Open "Speaker" and do the same: Say, Redraw three times, Check, Stop, Check. | As on the iPhone: Redraws: 3, the first Check reads "speaking: yes", Stop ends the voice at once, and the second Check reads "speaking: no" with the same service number. | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-249 · Contacts, calendar and mail on a phone (remaining-issues 249)

Start from the launcher: **ri-249 · Contacts, calendar and mail on a phone**, then **Devices**. iOS to Android: on the iPhone, a screen written for this run (`Features/Ri249DeviceServices/Original/`); on Android, the Kotlin that OneNative converted it to, untouched apart from its package (`android/.../ri249/screens`, OneNative branch `remaining-issues-249-device-apis-what-234-left`). Use a phone you can add a test contact to: D4 deletes it at the end.

What this checks: the permission dialogs of the contacts and the calendar seen by hand (ticket 234 gave the permissions with `adb install -g`, so nobody saw them), a contact saved, changed and deleted (`CNMutableContact`, `CNSaveRequest`), the contact picker for a contact and for one number, and a mail with an attachment. **B** is the build.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds (IPA and Android debug APK). | Both build. | | | |
| D1 · Contacts dialog, refuse | Open "Devices". Tap "Ask for the contacts" and refuse in the dialog. | The system's contacts dialog. After refusing, the top text reads "Access: no". On Android a second tap may show the dialog once more; after a second refusal Android shows none. | | | |
| D2 · Contacts dialog, allow | Allow the contacts in the phone's settings for the demo app (or reinstall it), open "Devices" again and tap "Ask for the contacts"; allow. | "Access: yes". | | | |
| D3 · Turn the phone with a dialog open | With the contacts not yet allowed (or with the calendar in D5), tap the ask button and turn the phone while the dialog is open, then answer it. | The dialog stays or comes back once; the answer is shown in the text above the button. The app does not crash. | | | |
| D4 · Save, count, rename, delete | Tap "Save a test contact", then "Count the test contacts", then "Rename the test contact", then "Count" again, then "Delete the test contacts" and "Count" once more. | "Saved, identifier set: true"; Count reads "Ri249 Tester 1 numbers"; after Rename, Count reads "Ri249 Renamed 1 numbers" (the number is kept); "Deleted 1"; the last Count reads an empty text. On Android the first Save asks to write the contacts. | | | |
| D5 · Calendar dialog | Tap "Ask for the calendar": refuse once, then allow (in the settings if no dialog shows), then tap "Count today's events". | "Calendar access: no", then "Calendar access: yes", then "Events in the next day: N" with the number your calendar shows for the next 24 hours. | | | |
| D6 · Pick a contact | Tap "Pick a contact" and choose a contact with a phone number. Then open it again and go back without choosing. | The phone's contact picker; then "Given Family, N numbers" for the contact; going back gives "Cancelled". | | | |
| D7 · Pick a number | Tap "Pick a number" and choose one phone number. | The picker shows phone numbers (on Android the list of numbers), and the text reads "Given: the number" you chose. | | | |
| D8 · Mail a report | Tap "Mail a report" (it is grey without a mail account). Look at the mail, then cancel it. | The mail app opens with ri249@example.com, the subject "ri-249 report", the text, and ri249-report.csv attached (two lines). On Android only mail apps are offered. | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-247 · Web socket, network and web login on a phone (remaining-issues 247)

Start from the launcher: **ri-247 · Web socket, network and web login on a phone**, then **Services**. iOS to Android: on the iPhone, a screen written for this run (`Features/Ri247ConnectedServices/Original/`); on Android, the Kotlin that OneNative converted it to, untouched apart from its package (`android/.../ri247/screens`, OneNative branch `remaining-issues-247-connected-services`). The phone needs the internet, and on Android a browser such as Chrome.

What this checks: a web socket's `sendPing` and `state` against the public echo server `wss://echo.websocket.org`, the network status read with `for await path in monitor`, SwiftUI's `@Environment(\.webAuthenticationSession)` login in the phone's real browser (ticket 235's emulator had only a WebView shell, so a Custom Tab of a real browser was never seen), and an array of closures given to a call in a view. **B** is the build: on Android it also compiles what OneNative wrote for the converted App's delegate (the notification center's delegate) and its `.backgroundTask(.appRefresh)` closure, which the demo app does not start.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds (IPA and Android debug APK). | Both build. | | | |
| W1 · Open the socket | Open "Services". Tap "Open the socket" and wait a few seconds. | The top text ends as "Received: ri-247 hello" (the echo server may first send a line of its own, "Request served by …"). | | | |
| W2 · Ping and state | Tap "Ping", then "Read the state". | "Ping: open" and "State: running". | | | |
| W3 · Close | Tap "Close the socket", then "Read the state" and "Ping". | The top text reads "Closed", "State: completed" (on the iPhone it can read "State: other" for a moment: tap again) and "Ping: failed". | | | |
| W4 · Network | Look at the text under "Close the socket". Turn airplane mode on, wait, then off. | "Online" at first, "Offline" with airplane mode on, "Online" again after it. | | | |
| W5 · Web login | Tap "Sign in". On the iPhone allow the sign-in dialog. | The phone's browser opens over the app for a moment (on Android a Custom Tab of Chrome or the default browser, not a page inside the app), closes by itself, and the text under "Sign in" reads "code=SECRET42". | | | |
| W6 · Web login closed | Turn airplane mode on, tap "Sign in", and close the browser page (the X, or back) without waiting. Turn airplane mode off. | The text under "Sign in" reads "Cancelled". | | | |
| W7 · A list of closures | Tap "Run two jobs". | "Jobs: 12" (each job adds 1, the end adds 10); "Jobs: 24" after a second tap. | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-326 · A web socket's and an upload's delegate on a phone (remaining-issues 326)

Start from the launcher: **ri-326 · A web socket's and an upload's delegate on a phone**, then **Delegates**. iOS to Android: on the iPhone, a screen written for this run (`Features/Ri326Delegates/Original/`); on Android, the Kotlin that OneNative converted it to, untouched apart from its package (`android/.../ri326/screens`, OneNative branch `remaining-issues-326-session-delegates`). The phone needs the internet.

What this checks: what a session's delegate (`URLSession(configuration:delegate:delegateQueue:)`, on `OperationQueue.main`) is told when a web socket opens, closes and fails, a web socket's own delegate (`task.delegate`), and an upload without a completion, whose delegate is told the bytes sent and the end. The sockets use the public echo server `wss://echo.websocket.org`, the upload httpbin.org. The delegates write down what they are told; **Show what the delegates were told** reads it. On the cloud computer this ran against a fake network only, so the real OkHttp, and what iOS itself tells, are seen here for the first time. The iPhone is the reference: Android should read the same.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds (IPA and Android debug APK). | Both build. | | | |
| D1 · Open | Open "Delegates". Tap "Open the socket", wait a few seconds, then tap "Show what the delegates were told". | "Socket: open". | | | |
| D2 · Close | Tap "Close the socket", wait a few seconds, then tap "Show what the delegates were told". | "Socket: open, closed 1001, ended" (1001 is "going away"). Write down what the iPhone shows if it differs: it is the reference. | | | |
| D3 · A socket that fails | Tap "Open a socket that fails", wait a few seconds, then tap "Show what the delegates were told". | "Failing socket: ended with an error", with no "open" or "closed" before it. | | | |
| D4 · The task's own delegate | Tap "Open with the task's delegate", wait a few seconds, then tap "Show what the delegates were told". | "Task's delegate: open". | | | |
| D5 · Upload | Tap "Upload 300 KB", wait until it has had time to go (a few seconds), then tap "Show what the delegates were told". | "Upload: Sent, 100%, told more than once". Right after the tap it can read "Sending" with a lower number: tap Show again. | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-325 · Device features in a UIKit app (remaining-issues 325)

Start from the launcher: **ri-325 · Device features in a UIKit app**, then **UIKit screens**. iOS to Android: on the iPhone, a small UIKit app written for this run (`Features/Ri325UIKitDevices/Original/`); on Android, OneNative's whole converted app, untouched, as an APK of its own: install `ri325-debug.apk` from the **ri-325 Android APK** build (artifact `ri325-android-apk`, `ri325/android`, OneNative branch `remaining-issues-325-uikit-device-features`). It opens on the same home screen. Bluetooth is needed for U9; delete "ri-325 weekly" from your calendar at the end.

What this checks: UIKit view controllers that use the phone's mail, messages, contact picker, calendar, contacts and Bluetooth (before ticket 325 every such method was a `TODO` stub in a converted UIKit app); a repeating event saved with its rule and a change of its later weeks (`.futureEvents`, which threw before); and the calendar's and the contacts' own screens (`EKEventEditViewController`, `CNContactViewController`), which open the other app on Android. **B** is the builds: the Android one is also the compiler check the conversion could not run.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds (IPA, and the ri-325 Android APK). | Both build. | | | |
| U1 · Mail | Open "UIKit screens", then "Mail, messages and contacts". Tap "Send mail", look at the mail, then cancel it or go back. | The mail app opens with ri325@example.com, the subject "ri-325" and the text "Sent from a UIKit screen". Back in the app the top text reads "Mail finished: 0" on the iPhone and "Mail finished: -1" on Android (Android does not say what the user did). Without a mail app: "No mail app". | | | |
| U2 · Message | Tap "Send message", look at the message, then cancel it or go back. | The messages app opens to 5550325 with "Hello from ri-325". Back in the app: "Message finished: 0" on the iPhone, "Message finished: -1" on Android. | | | |
| U3 · Pick a contact | Tap "Pick a contact" and choose one. Then tap it again and go back without choosing. | The phone's contact picker; then "Picked Given Family" for the contact (on Android the app asks for the contacts after the choice); going back gives "Picker cancelled". | | | |
| U4 · Calendar | Go back and open "Calendar and contacts". Tap "Count this week's events" and allow the calendar. | The calendar dialog, then "N events this week, M repeating" with the numbers your calendar shows for the next seven days. | | | |
| U5 · A weekly event | Tap "Save a weekly event". Open the phone's calendar app and look at the next weeks, then come back and tap "Count this week's events" again. | "Saved, repeats: true". In the calendar app "ri-325 weekly" starts in an hour, lasts half an hour and repeats every week, four times in all. The count has one more event, and it is counted as repeating. | | | |
| U6 · Change the later weeks | Tap "Move it and the later ones an hour". Look at the four weeks in the calendar app. | "Moved from the second week on". The first week stays at its time; the second, third and fourth are an hour later. Still four in all. | | | |
| U7 · The calendar's own screen | Tap "New event in the calendar app". Look at the new event, then cancel it. | The calendar's new event screen with "ri-325 from the edit screen", in two hours, an hour long. After cancelling: "Calendar app closed: 0" on the iPhone, "Calendar app closed: -1" on Android. | | | |
| U8 · The contacts' own screens | Tap "Count the contacts" (allow the contacts). Tap "New contact in the contacts app", look, cancel. Then tap "Show a contact in the contacts app" and go back. | "N contacts". The contacts app's new contact with Ri Threetwofive and the mobile number 5550325; after cancelling, "Contacts app closed" and the Calendar screen again. Then the first contact's own page ("Showing Name"); back gives the Calendar screen. | | | |
| U9 · Bluetooth | Go back and open "Bluetooth" with Bluetooth on, and allow it. Wait a few seconds. Then turn Bluetooth off. | "Scanning", then "N found, last Name at -NN dBm" as devices near the phone are found. With Bluetooth off: "Bluetooth is off". The app does not crash. | | | |

## ri-327 · Web socket, upload, network and web login in a UIKit app (remaining-issues 327)

Start from the launcher: **ri-327 · Web socket, upload, network and web login in a UIKit app**, then **UIKit services**. iOS to Android: on the iPhone, plain classes as a UIKit app writes them, with completion handlers (`Features/Ri327UiKitServices/Original/`, written for this run); on Android, OneNative's Kotlin for those classes, converted in UIKit app mode and untouched, with the support library and runtimes the conversion wrote (`android/.../ri327`, OneNative branch `remaining-issues-327-connected-services-in-uikit`). The screen on both sides is written for the run and only calls those classes. The phone needs the internet, and on Android a browser such as Chrome.

What this checks: ticket 235's runtimes in a UIKit app, where the calls keep Swift's labels and the support library has its own `URLSession`: a web socket made by that session, its messages read with `switch result` and `switch message`, `sendPing`, `state` and `cancel(with:reason:)`, an upload with a completion (new in the support library), the network status, and a web login with a callback scheme. **B** is the build: on Android it also compiles the converted refresh request (`BGTaskScheduler`), which the demo app does not start. Nothing of this was compiled on the cloud computer, which has no Android SDK.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds (IPA and Android debug APK). | Both build. | | | |
| U1 · Open the socket | Open "UIKit services". Tap "Open the socket" and wait a few seconds. | The top text ends as "Received: ri-327 hello" (the echo server may first send a line of its own, "Request served by …"). | | | |
| U2 · Ping and state | Tap "Ping", then "Read the state". | "Ping: open" and "State: running". | | | |
| U3 · Close | Tap "Close the socket", wait a second, then tap "Read the state" and "Ping". | The top text reads "Closed", "State: completed" (on the iPhone it can read "State: other" for a moment: tap again) and "Ping: failed". | | | |
| U4 · Network | Look at the text under "Close the socket". Turn airplane mode on, wait, then off (with Wi-Fi on). | "Online, Wi-Fi" ("Online" on mobile data) at first, "Offline" with airplane mode on, and the first text again after it. | | | |
| U5 · Upload | Tap "Upload" and wait a few seconds. | "Upload: 200, echoed". | | | |
| U6 · Web login | Tap "Sign in". On the iPhone allow the sign-in dialog. | The phone's browser opens over the app for a moment (on Android a Custom Tab of Chrome or the default browser, not a page inside the app), closes by itself, and the text under "Sign in" reads "code=SECRET327". | | | |
| U7 · Web login closed | Turn airplane mode on, tap "Sign in", and close the browser page (the X, or back) without waiting. Turn airplane mode off. | The text under "Sign in" reads "Cancelled". | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-261 · Table view controllers in an app built in code (remaining-issues 261)

Start from the launcher: **ri-261 · Table view controllers in an app built in code**, then **UIKit probe**. iOS to Android: on the iPhone, OneNative's UIKit probe (`Features/Ri261TableControllers/Original/`, its classes named `Ri261…`); on Android, OneNative's whole converted app, untouched, as an APK of its own: install `ri261-debug.apk` from the **ri-261 Android APK** build (artifact `ri261-android-apk`, `ri261/android`, OneNative branch `remaining-issues-261-table-view-controllers-in-code`). It opens on the same menu. The photo step needs a photo on the phone.

What this checks: an app built in code whose controllers run as they are written (ADR 0035), now with `UITableViewController` and `UIPageViewController` as base classes (before ticket 261 they were lost, and the app did not compile), constraints made with anchors, a segmented control, swipe actions, a refresh control, the photo picker, and the search bar of a navigation item. **B** is the builds: the Android one is also the compiler check the conversion could not run.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds (IPA, and the ri-261 Android APK). | Both build. | | | |
| M1 · Menu | Open "UIKit probe". | A screen titled "Menu" with six rows: Counter, Fruit, Form, Pages, Welcome, Grid. | | | |
| M2 · Counter | Tap "Counter". Tap "Tap" twice, then go back. | "Hello" in the middle of the screen with "Tap" under it; the text becomes "Tapped 1", then "Tapped 2". | | | |
| M3 · Search | Tap "Fruit". Type "an" in the search bar under the title, then clear it. | The rows Apple and Banana; with "an" only Banana; both again when the search is empty. | | | |
| M4 · Detail | Tap "Banana". Move the slider, tap "B", put the app in the background and open it again. | A column with "Banana", a slider, the segments A and B (A chosen), and "Delete". The text shows the slider's value as "NN%". B becomes the chosen segment. Back in the app a spinner turns above "Delete". | | | |
| M5 · Delete | Tap "Delete", then "No"; tap it again, then "Yes". | An alert "Delete?" with Yes and No. No closes it; Yes closes it and goes back to the fruit list. | | | |
| M6 · Form | Go back to the menu and tap "Form". Tap the camera button at the top right and pick a photo. | A screen titled "Form" with two rows. The phone's photo picker opens; after the choice the photo is in the second row. On Android the first row's text field is not drawn (a known gap of the runtime). | | | |
| M7 · Swipe | Swipe the first row of the form to the left, then tap "Clear". | A red "Clear" button at the right end of the row; tapping it closes the row. | | | |
| M8 · Pull to refresh | Pull the form down at its top and let go. | A spinner at the top of the table. It keeps turning on both phones: the probe asks example.com for a list, which it does not get, and then never stops the spinner. | | | |
| M9 · Pages | Go back to the menu and tap "Pages". Swipe to the left, then to the right. | A detail screen with "1"; the swipe to the left shows "2", the swipe to the right "1" again. On Android the page changes at once, without the scroll animation. | | | |
| M10 · Welcome and Grid | Go back and tap "Welcome", then go back and tap "Grid". | "Welcome" in the middle of the screen. The grid shows two cells, "a" and "b", side by side on the iPhone; on Android it is empty: its diffable data source is not translated (the conversion report names it). | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-320 · A UIKit app at night (remaining-issues 320)

Android only: install `ri320-android-debug.apk` (app **Ri320**) and `ri320-android-light-debug.apk` (app **Ri320Light**) from the **ri-320 Android APKs** build (artifacts `ri320-android-apk` and `ri320-android-light-apk`; `ri320/android` and `ri320/android-light`, OneNative branch `remaining-issues-320-uikit-dark-mode`). Both are OneNative's converted output of the same small UIKit app (`ri320/source/`), untouched; Ri320Light's Info.plist says `UIUserInterfaceStyle` = Light. Switch the phone between light and dark mode in its settings (or quick settings) for the steps. Take a screenshot of H1 and H2 (by day and at night) and put them in `shots/ri-320/`.

What this checks: before ticket 320 a UIKit app at night had a white page with black text under a dark bar. Now the page and the bar are iOS's `systemBackground` (white by day, black at night) with the text in the opposite colour; a page and a text colour that the storyboard names (white, dark text) stay as they are, as on iOS; and an app whose Info.plist fixes light mode stays light. **B** is the build: it is also the compiler check the conversion could not run.

| # | What to do | What you should see | Android | Notes |
|---|---|---|---|---|
| B | The GitHub Actions build "ri-320 Android APKs". | Both APKs build. | pass | run 52129408792, 2026-12-27 (both jobs) |
| H1 · By day | Phone in light mode. Open Ri320. | "Home" at the top, a white page, "Count: 1" in black, and the buttons Add, Buy, Help and Fixed colours. The status bar icons are dark. | | |
| H2 · At night | Switch the phone to dark mode and go back to Ri320 (or open it again). | The page and the top bar are black, "Count: 1" is white, the status bar icons are light. No white area is left behind the screen. | | |
| H3 · Switch while open | With Ri320 open, switch between light and dark mode twice. | The page, the bar and the text change each time, without closing the app. | | |
| H4 · Other screens at night | In dark mode, tap Buy, then go back; tap Help, then Close. | Detail ("Bought 1") and "How to buy" are black pages with white text, like Home. | | |
| F1 · Fixed colours | In dark mode, tap "Fixed colours". | A white page with "Dark text on white" and "Black text" in black, as on iOS, where a storyboard's own white and black do not change at night. The top bar above it is black. "Back" goes back to Home. | | |
| L1 · Fixed light mode | Phone still in dark mode. Open Ri320Light. | It looks as Ri320 does by day (H1): white page and bar, black text, dark status bar icons. | | |
| L2 · Light mode by day | Switch to light mode and open Ri320Light again. | The same as L1. | | |
## ri-225 · Lists, pages and search of UIKit screens in code (remaining-issues 225)

Start from the launcher: **ri-225 · Lists, pages and search of UIKit screens in code**, then **UIKit screens**. iOS to Android: on the iPhone, a small UIKit app written for this run (`Features/Ri225UIKitLists/Original/`, five controllers that build their views in code); on Android, the Compose screens OneNative converted them to, untouched (`android/.../ri225`, OneNative branch `remaining-issues-225-code-built-lists`).

What this checks: before ticket 225 these controllers converted with `TODO` stubs (the search's rows, the observer of the app becoming active, the whole page view controller and the grid's diffable data source). Now each is a screen with none: a search field over the list, a lifecycle observer of the activity, a `HorizontalPager` of the pages' screens, and a two-column grid. **B** is the builds: the Android one is also the compiler check the conversion could not run.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds (IPA and Android debug APK). | Both build. | | | |
| S1 · Search | Open "UIKit screens", then "Fruit". Look at the list, then type "an" in the search field, then clear it. | Apple, Banana, Cherry and Grape. With "an" only Banana is left (on the iPhone pull the list down a little if the search field is hidden). Cleared, all four again. | | | |
| S2 · Controls | Tap Cherry. Drag the slider to the middle. Tap the segment B, then A. | A screen with "Cherry" at the top. The text follows the slider as a percent, about "50%" in the middle. B gives "B", A gives "A". | | | |
| S3 · Active again | On the same screen, go to the phone's home screen, then open the demo app again. | The text reads "Active again" and the spinner turns. Opening the screen itself does not do this: only coming back to the app. | | | |
| S4 · The alert | Tap Delete, then No. Tap Delete again, then Yes. | An alert "Delete?" with Yes and No. No closes it and stays; Yes closes it and goes back to the list of fruit. | | | |
| S5 · Pages | Go back to the menu and open "Pages". Swipe to the left twice, then to the right once. | "Page 1", then "Page 2", then "Page 3" (a fourth swipe does nothing), then "Page 2" again. Each page has the same controls as S2. Delete then Yes on a page goes back to the menu. | | | |
| S6 · Grid | Go back to the menu and open "Grid". | Two columns of rows about 80 points high: One and Two, Three and Four, then Five alone on the left. Each text is at the left of its cell with a small margin. | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-319 · Pictures drawn in code in a UIKit screen (remaining-issues 319)

Android only: install `ri319-debug.apk` (app **Ri319**) from the **ri-319 Android APK** build (artifact `ri319-android-apk`; `ri319/android`, OneNative branch `remaining-issues-319-pictures-drawn-in-code`). It is OneNative's converted output of a small UIKit app (`ri319/source/`), untouched. Take one screenshot of P1 and put it in `shots/ri-319/`.

What this checks: before ticket 319 an image view whose picture the app draws in code (`UIColor.blue.image`) was an empty box on Android. Now it shows the picture, laid out by the view's content mode. A button's background picture is still not shown (the report names it). **B** is the build: it is also the compiler check the conversion could not run.

| # | What to do | What you should see | Android | Notes |
|---|---|---|---|---|
| B | The GitHub Actions build "ri-319 Android APK". | The APK builds. | | |
| P1 · The pictures | Open Ri319. | "Pictures" at the top. Under "A1: blue, fills the box", a blue rectangle 200 wide and 60 high (the whole box). Under "A2 centre, A3 fit, A4 top left", three grey squares in a row: A2 has a small orange circle in its middle (about half the square's width); A3 has a teal circle that fills the square from edge to edge; A4 has a small red circle in its top left corner (about a quarter of the square's width). The circles are round, with grey around them, not square. | | |
| P2 · A new picture | Tap "Make A1 green". | The blue rectangle turns green, same size. | | |
| P3 · No picture | Tap "Clear A1". | The rectangle is gone (nothing in its place). Tap "Make A1 green" again: the green rectangle is back. | | |
| P4 · Button background | Look at "Red background". | A normal app button with the title "Red background" (not red): its background picture is not shown on Android yet, as the report says. | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-256 · Code outside a screen reaches the app's main controllers (remaining-issues 256)

Android only. Install `ri256-debug.apk` from the **ri-256 Android APK** build (artifact `ri256-android-apk`, `ri256/android`, OneNative branch `remaining-issues-256-delegate-controllers`). It is OneNative's whole converted app of `ri256/Ri256/`, a small storyboard app in odysee-ios's shape, untouched. It opens on the list of its screens: tap **Ri256MainViewController**.

What this checks: code outside a screen (`Ri256Router`, like Odysee's `Helper` and `showErrorIfPresent`) that shows a message through the app's main controller or pushes and pops through the delegate's navigation controller. Before ticket 256 each of these was a `TODO` stub; now the messages show in the app's own bar at the bottom (the shell's snackbar: grey for a message, red for an error) and the pushes and the pop use the app's navigation. **B** is the build: it is also the compiler check the conversion could not run (the shell's bar and its navigation were not compiled on the cloud computer).

| # | What to do | What you should see | Android | Notes |
|---|---|---|---|---|
| B | The ri-256 Android APK build. | It builds. | | |
| M1 · A message | Tap "Show a message from a helper". | A grey bar at the bottom reads "ri-256: saved, from a helper" for a few seconds. | | |
| M2 · An error | Tap "Show an error from a helper". | A red bar at the bottom reads "ri-256: refused, from a helper". | | |
| M3 · A failure | Tap "Show a failure from a helper". | A red bar reads "The operation couldn’t be completed. (Ri256Failure.offline)". | | |
| N1 · Open from a helper | Tap "Open Help from a helper". | The Help screen opens, with "Go back from a helper". | | |
| N2 · Back from a helper | Tap "Go back from a helper". | The main screen again. Android's Back from Help does the same. | | |
| N3 · A screen given a value | Tap "Open Help with a topic". | Nothing opens, and a short message reads "Not translated yet: openTopic" (this one gives the screen a value first, which is ticket 331). The app goes on. | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-329 · A web socket's delegate in a UIKit app (remaining-issues 329)

Start from the launcher: **ri-329 · A web socket's delegate in a UIKit app**, then **Socket delegates**. iOS to Android: on the iPhone, two classes as a UIKit app writes them (`Features/Ri329SocketDelegates/Original/`, written for this run): one is the delegate of its session (`URLSession(configuration:delegate:delegateQueue: .main)`), one sets a socket's own `delegate` on the shared session. On Android, OneNative's Kotlin for those classes, converted in UIKit app mode and untouched apart from their package, with the socket and session runtimes the conversion wrote (`android/.../ri329`, OneNative branch `remaining-issues-329-uikit-socket-delegate`; the support library is ri-327's, which is the same). The screen on both sides is written for the run and only calls those classes. The phone needs the internet.

What this checks: that a UIKit app's socket tells its delegate what iOS tells it, with real OkHttp: when it opens, when the closing handshake is over (with its code) and when it ends, a refused socket's end with an error, and a socket's own delegate. **B** is the build: nothing of this was compiled on the cloud computer, which has no Android SDK, so the Android build is the first compile of this Kotlin. The order of what is told was checked on the cloud computer against a stand-in network (OneNative `SessionDelegatesTests`), not against a real server.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds (IPA and Android debug APK). | Both build. | | | |
| D1 · The session's delegate | Open "Socket delegates". Tap "Open with the session's delegate" and wait a few seconds. | The text at the top reads "Opened". | | | |
| D2 · Close | Tap "Close" and wait a few seconds. | Two more lines: "Closed 1001", then "Ended". The iPhone is the reference: if it shows another code or "Ended with an error", Android should show the same. | | | |
| D3 · Refused | Tap "Clear", then "Open a socket that is refused" and wait a few seconds. | One line, "Ended with an error", and no "Opened". | | | |
| D4 · Its own delegate | Tap "Clear", then "Open with its own delegate" and wait a few seconds. Then tap "Cancel it". | "Own delegate: opened", then after the cancel "Own delegate: ended with an error". | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.
## ri-323 · Handlers that hide views and format a number (remaining-issues 323)

Start from the launcher: **ri-323 · Handlers that hide views and format a number**, then **Tip screen**. iOS to Android: on the iPhone, `Features/Ri323HandlerValues/Original/` (a storyboard and its controller, written for the run, in the shapes of Odysee's Support, Wallet and Channel editor handlers); on Android, OneNative's Compose for the same storyboard (`android/.../com/onenative/ri323/`), untouched apart from its package, converted with OneNative branch `remaining-issues-323-handler-values`.

What this checks: a view shown and hidden by a handler (`isHidden`), one of them an arranged view of a stack; a Boolean local, a `switch` over the segment and the controller's own `Decimal` (`tipCreditAmount`); the button's title written with the project's number formatter (`Ri323Helper.currencyFormatter`, en_US) in `String(format:)`, with a ternary format; `if let` over the field's text and `Decimal(string:)`; and `viewDidLoad` running the segment's action, so both phones open on the same title. Before ticket 323 the four handlers were `TODO` stubs.

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds (IPA, Android APK). | Both build. | | | |
| T1 · At the start | Open "Tip screen" and look at it before touching anything. | The segment shows 5; the button reads "Tip 5.00 credits"; there is no amount field; under "Breakdown" the text "more"; the stack shows only "After the optional fields". | | | |
| T2 · The amounts | Tap 25, then 1000, then 5. | The button reads "Tip 25.00 credits", then "Tip 1,000.00 credits", then "Tip 5.00 credits". No field appears. | | | |
| T3 · Other | Tap Other. | The amount field appears under the segment and takes the keyboard (the cursor is in it); the button reads "Tip credits". | | | |
| T4 · Typing an amount | Type 1, then make it 12.5, then 12.5x. | "Tip 1.00 credit" (one credit, no s), then "Tip 12.50 credits"; with the x the title stays "Tip 12.50 credits". | | | |
| T5 · Back to an amount | Tap 25. | The field disappears and is emptied (tap Other again: it is empty); the button reads "Tip 25.00 credits". | | | |
| T6 · Breakdown | Tap "Breakdown" twice. | The first tap shows "Breakdown: 70% to the creator, 30% to the network" and "more" becomes "less"; the second hides it again and shows "more". Nothing else moves. | | | |
| T7 · Optional fields | Tap "Show optional fields" twice. | The first tap shows "Optional field: a note to the creator" above "After the optional fields", which moves down, and the button reads "Hide optional fields"; the second takes it away, the line moves back up, and the button reads "Show optional fields". | | | |

## ri-346 · Bar buttons with a title in an app built in code (remaining-issues 346)

Android only: install `ri346-debug.apk` (app **Ri346**) from the **ri-346 Android APK** build (artifact `ri346-android-apk`; `ri346/android`, OneNative branch `remaining-issues-346-text-bar-button`). It is OneNative's converted output of a small UIKit app built in code (`ri346/source/`), untouched but for `NotTranslated.kt`, added by hand until OneNative's ticket 348 is done (see `ri346/README.md`). Take one screenshot of T1 and one of T3 and put them in `shots/ri-346/`.

What this checks: before ticket 346 a bar button with a title was a 48 dp round icon button, so "Table" wrapped to "Tabl" and "e" with its corners cut off. Now a title (and a system item without a picture, such as Cancel) is a text button on one line, as wide as its title; a system item with a picture (the plus) stays an icon button. **B** is the build: it is also the compiler check the conversion could not run.

| # | What to do | What you should see | Android | Notes |
|---|---|---|---|---|
| B | The GitHub Actions build "ri-346 Android APK". | The APK builds. | pass | run 53111229141, 2027-01-01 (demo commit 76ebf95) |
| T1 · One line | Open Ri346. | A top bar titled "Bar" with "Cancel" at the left, and "Table" and a plus icon at the right. "Cancel" and "Table" are each on one line, whole, with no cut corners, in the same colour as the plus. "No taps yet" in the middle. | | |
| T2 · Taps | Tap the plus twice, then tap "Cancel". | The text reads "Add tapped 1", then "Add tapped 2", then "Cancel tapped". | | |
| T3 · A longer title | Tap "Table". | A screen titled "Table" with the back arrow at the left and "Select all" and "Edit" at the right, each on one line. "Edit" is grey. "Nothing selected" in the middle. | | |
| T4 · Enabled and disabled | Tap "Edit", then "Select all". Then tap the back arrow. | "Edit" does nothing; "Select all" makes the text "All selected". Back returns to "Bar". | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.

## ri-315 · Coroutines in actions, back to Swift (remaining-issues 315)

Start from the launcher: **ri-315 · Coroutines in actions, back to Swift**, then **Coroutine actions**. Android to iOS: the Android app's ri-315 runs the Compose original (`android/app/src/main/java/com/onenative/ri315/Ri315.kt`, written for the run); the iPhone runs OneNative's SwiftUI for it, untouched (`Sources/Ri315CoroutineActions/Generated/`, report: `shots/ri-315/conversion-report.md`), in a framework of its own. What was converted is `shots/ri-315/source/Ri315.kt`: the same file with the view model from Hilt (`hiltViewModel()`), which the Android demo app does not have; the iPhone's `AppDependencies.swift` gives the view model the same fake repository. The screen's buttons launch coroutines: `scope.launch { … }` of a `rememberCoroutineScope()`, `tryOrNull { … }`, `runCatching { … }`, `delay(1500)` and the view model's suspending functions, which OneNative writes as `Task { … }`, `try? await`, `try?`, `Task.sleep` and `await`. The view model's repository answers 42 after 0.3 s (a fake, on both sides).

| # | What to do | What you should see | iPhone | Android | Notes |
|---|---|---|---|---|---|
| B | The GitHub Actions builds of the IPA and the APK. | Both build. | pass (run 53114312989) | pass (run 53114313031) | f34936d |
| S1 | Open "Coroutine actions" and watch the three lines at the top. | "total 0", "n 0" and "status ready"; after about a third of a second "total 42" (the screen refreshes when it opens). | | | |
| S2 | Tap Load, then Try load. | total goes 42, 43, 44, one up per tap. | | | |
| S3 | Tap Count. | n shows the same number as total (44 after S2). | | | |
| S4 | Tap Start. | total goes up by 10 at once (54 after S2). | | | |
| S5 | Tap Wait and watch status. | status shows "waiting" at once and "done" about a second and a half later. The other buttons still work meanwhile. | | | |
| S6 | Tap Refresh. | After about a third of a second, total is 42 again. | | | |
| S7 | Tap Size. | After about a third of a second, n is 43. | | | |
| C1 | Do the same in the Android demo app's ri-315 (the Compose original). | The same numbers and the same waits. | | | |

Anything that looks wrong: screenshot it, name the step in Notes and say what you saw. A build error: copy it from the build log into Notes.
