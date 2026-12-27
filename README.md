# OneNative Demo

One iOS app that holds every **iPhone run** of the OneNative tracker: the iOS acceptance of a ticket, done by hand on a real iPhone instead of on a Mac or a simulator. The launcher lists one feature per ticket; a feature shows *What to do* and *What you should see* for each step, then opens its screens as the app's root.

## Build and install

1. Push to `main`. Codemagic (`codemagic.yaml`) generates the Xcode project with XcodeGen, builds an unsigned device build and attaches `OneNativeDemo.ipa`.
2. Sign and install the IPA on the iPhone with your usual tool. The bundle identifier is the placeholder `com.onenative.demo`; no signing team is set.
3. Open the app, pick the feature, follow its steps, and record each one in `TESTS.md`.

The Xcode project and `Info.plist` are generated (`project.yml`), not committed.

## Two kinds of feature

- **iOS → Android** (a storyboard, UIKit or SwiftUI screen converted to Compose): the feature is the **original iOS code**, unchanged, under the feature's `Original/` folder. The run records how iOS really behaves; the generated Compose is compared with it.
- **Android → iOS** (an Android screen converted to SwiftUI): the feature is **OneNative's generated SwiftUI**. The run checks it behaves like the Android original.

Code written only for the run (a lab screen for cases the original does not exercise) sits beside `Original/` and says so in its doc comment.

## Adding a feature

1. A folder `Sources/OneNativeDemo/Features/<Name>/` with the code, and a `Feature` value (id = the ticket's short id, for example `fcd-10`) listing its steps and entries.
2. Add it to `Feature.all`.
3. Add its section to `TESTS.md`, with the same steps.
4. Its row in `Sources/OneNativeDemo/App/Feature+RunInfo.swift` (direction and run status), then `node tools/sync-features.js` (the Android app's feature list), and its Android entries in `android/app/src/main/java/com/onenative/demo/Entries.kt`.
5. One commit for the feature, then push: Codemagic builds it.

Type names are shared by the whole app: if an original file declares a name another feature already uses, rename it in the new feature and say so in its doc comment.

## The Android demo app (`android/`)

The same launcher and features on Android, to put beside the iPhone: the same ids, steps and run status (generated from the iOS feature files by `tools/sync-features.js` into `FeatureData.kt`), each feature's Start buttons running its Android side. For an iOS → Android feature that is OneNative's converted Compose (fcd-10's Navigation demo, ri-09 and ri-10 with the Auto Layout runtime, ri-11's Wikipedia screens); for an Android → iOS feature it is the Android original (ri-12's Google layouts, ri-13's custom Views and taps, ri-14's Compose screen, ri-15's Navigation 3 app with the real androidx.navigation3, ri-16's JetNews). Step results are kept on the device, and "Copy results for TESTS.md" copies them as table rows.

Build and install on an emulator (the build is offline; the converted code's dependencies are the ones a generated project caches):

```
cd android
./gradlew :app:assembleDebug --offline
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

`android/local.properties` (not committed) gives `sdk.dir`. The build is Android Gradle plugin 8.9.1 on Gradle 8.11.1, compileSdk 36 and Java 17 (upgraded 2026-11-29 for Navigation 3 1.0.1, which brings Compose 1.9.5 and Lifecycle 2.10; every feature was started again on the emulator after it). Not on Android yet: fcd-10's Mail demo (it needs `material3-adaptive`, which the offline cache does not have) and fcd-10's Cover lab and ri-13's Bark labs (iPhone-only labs).

The design of both launchers, the logo and the app icon: `design/prototype.html`, `design/app-icon.svg`.

## Features

| Feature | Ticket | Kind |
|---|---|---|
| fcd-10 · Full-screen cover | fullscreen-cover-destination 10 | iOS → Android (the Navigation demo, SwiftUI) |
| ri-09 · Auto Layout runtime | remaining-issues 09 | iOS → Android (twelve UIKit Auto Layout cases against OneNative's solver) |
| ri-10 · Real constraint-heavy screens | remaining-issues 10 | iOS → Android (constraints of real Wikipedia screens against OneNative's solver) |
| ri-11 · Real screens, converted | remaining-issues 10 | iOS → Android (six real Wikipedia XIB screens against OneNative's converted Compose screens on an emulator) |
| ri-12 · Android layouts, converted to iOS | remaining-issues 10 | Android → iOS (two of Google's ConstraintLayout examples converted to UIKit Auto Layout against real Android ConstraintLayout frames from an emulator) |
| ri-13 · Drawing, gestures and animation | remaining-issues 12 | both (Android custom views and Compose taps converted to SwiftUI, against Android screenshots at animation checkpoints; Bark's original group header and expansion spring, against OneNative's Compose translation) |
| ri-14 · Compose animations, converted | remaining-issues 28 | Android → iOS (a Compose screen of compose-samples animation shapes converted to SwiftUI, against the Android original's recording) |
| ri-15 · Navigation 3 state, converted | remaining-issues 28 | Android → iOS (a Compose app with JetNews's Navigation 3 multiple back stacks converted to SwiftUI: pushes, Back buttons, the system back) |
| ri-16 · JetNews, converted | remaining-issues 28 / 53 | Android → iOS (Google's JetNews Compose sample converted to SwiftUI, untouched, in its own framework target: feed, article, drawer, Interests, snackbars, pull to refresh; on Android the original, built offline) |
| ri-17 · MotionLayout release and observable fields | remaining-issues 13 | Android → iOS (three MotionLayout swipes released by decelerate, decelerate-and-complete and a spring, and a data-binding screen whose ObservableField and LiveData change in place, converted to UIKit and SwiftUI; the Android originals run in the Android app: real MotionLayout and data binding) |
| ri-18 · RecyclerView lists and Fragment navigation | remaining-issues 14 | Android → iOS (RecyclerView screens with a nullable text, two view types with row clicks and a horizontal list, and a two-Fragment navigation graph, converted to SwiftUI; the Android originals run in the Android app: real RecyclerView and a NavHostFragment) |
| ri-19 · Handler logic: typed vars, Toast queue | remaining-issues 15 | Android → iOS (one Activity whose handlers keep a nullable text, a Long and a Double in local vars, with a ViewModel from ViewModelProvider and three queued Toasts, converted to SwiftUI; the Android original runs in the Android app) |
| ri-20 · A guarded segue and a character filter | remaining-issues 16 | iOS → Android (a storyboard whose Continue segue is guarded by shouldPerformSegue and whose field takes only letters and digits; the iOS original runs on the iPhone, OneNative's converted Compose in the Android app) |
| ri-21 · A table of custom cells and a XIB view | remaining-issues 17 | iOS → Android (a storyboard whose table has a custom prototype cell with a segue passing the tapped row to Detail, and a reusable view drawn in its own XIB; the iOS original runs on the iPhone, OneNative's converted Compose in the Android app) |
| ri-30 · Behaviour checklist on both platforms | remaining-issues 30 | iOS → Android (the checklist `OneNative checklist` writes for the notes and tabs samples, done by hand: the original Swift on the iPhone, OneNative's converted Compose in the Android app, the same steps on both) |
| ri-32 · One command on a project outside the set | remaining-issues 32 | iOS → Android (`OneNative convert --verify` on a recipes list outside the acceptance set: the original Swift on the iPhone, the converted Compose in the Android app, and the table the command printed, to check it is true) |
| ri-33 · Array and Data forms Telegram uses | remaining-issues 33 | iOS → Android (seventeen calls of `insert(contentsOf:at:)`, `sort(by:)`, `removeSubrange`, `Data(count:)` and `Array(xs[a..<b])`: the original Swift on the iPhone, OneNative's converted Kotlin in the Android app, both against the same expected values) |
| ri-45 · Auto Layout runtime: stacks and wrapping text | remaining-issues 45 | iOS → Android (fifteen UIStackView, baseline and wrapping-text layouts built with UIKit against OneNative's solver; on Android the same table in OneNative's AutoLayoutContainer, and a form XIB converted to Compose with real Text and Button children) |
| ri-26 · A real SwiftUI app: Countries | remaining-issues 26 | iOS → Android (nalexn/clean-architecture-swiftui, as the original, with its dead restcountries.com backend replaced by bundled data: 250 countries saved in SwiftData, search, details with a flag sheet, neighbours, push permission; the Android app is its OneNative Kotlin) |
| ri-325 · Device features in a UIKit app | remaining-issues 325 | iOS → Android (a UIKit app's composers, contact picker, calendar, contacts and Bluetooth, a weekly event and its later weeks, and the calendar's and contacts' own screens; on Android the whole converted app, an APK of its own built by `ri325-android-build.yml`) |
| ri-327 · Web socket, upload, network and web login in a UIKit app | remaining-issues 327 | iOS → Android (a UIKit app's service classes, converted in UIKit app mode, under a screen written for the run) |
| ri-261 · Table view controllers in an app built in code | remaining-issues 261 | iOS → Android (OneNative's UIKit probe: table view controllers, swipe actions, pull to refresh, the photo picker, a page view controller, a search and a segmented control; on Android the whole converted app, an APK of its own built by `ri261-android-build.yml`) |
| ri-329 · A web socket's delegate in a UIKit app | remaining-issues 329 | iOS → Android (a UIKit app's socket delegates, the session's and the socket's own, converted in UIKit app mode, under a screen written for the run) |

## ri-22 · Bark round trip

`Sources/Ri22Bark/Generated/` is OneNative's Swift for Bark (Bark iOS -> Android -> iOS, OneNative c7babd5e, see `shots/ri-22/conversion-report.md`), untouched, in the framework target `Ri22Bark`. It compiled on 2026-12-05 (build #43) and is now an app dependency: the feature ri-22 (`Features/Ri22Bark/`) opens `Ri22BarkRoot`, a host that lists the eight whole screens. A compiler error in the framework fails the app build itself (there is no separate probe step any more).
