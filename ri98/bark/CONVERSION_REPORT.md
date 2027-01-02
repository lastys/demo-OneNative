# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **111**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** Resource folders not converted — These Android resource folders are of a kind no converter reads (`drawable`, `font`, `layout`, `mipmap`, `navigation`, `values` are), so nothing was generated from them: res/xml: onenative_file_paths.xml.
- **[Medium]** Info.plist NSCameraUsageDescription placeholder — `NSCameraUsageDescription` was added to Info.plist because the manifest declares `android.permission.CAMERA`. Its usage string is a PLACEHOLDER: "Bark uses the camera to ... (placeholder: reword this)". iOS shows it in the permission prompt and App Store review reads it, so reword it to say why the app needs the camera.
- **[Low]** Runtime permission request is not translated — The source requests a runtime permission (`rememberLauncherForActivityResult(RequestPermission())` / `ActivityCompat.requestPermissions`). The call is not translated; write the iOS request by hand: camera: `AVCaptureDevice.requestAccess(for: .video)`; location: `CLLocationManager.requestWhenInUseAuthorization()`; photo library: `PHPhotoLibrary.requestAuthorization`; microphone: `AVCaptureDevice.requestAccess(for: .audio)`; contacts: `CNContactStore().requestAccess(for: .contacts)`.
- **[Low]** Code scanning not translated — Google code scanner / ML Kit barcode use outside the recipe that becomes a `CodeScanner.scan` call was found in 1 file(s) and was NOT translated: `CodeScanner.kt`: `GmsBarcodeScannerOptions`, `GmsBarcodeScanning`, `FORMAT_QR_CODE`, `FORMAT_AZTEC`, `FORMAT_CODE_128`, `FORMAT_CODE_39`, `FORMAT_CODE_93`, `FORMAT_CODABAR`, `FORMAT_DATA_MATRIX`, `FORMAT_EAN_13`, `FORMAT_EAN_8`, `FORMAT_UPC_E`, `FORMAT_PDF417`, `setBarcodeFormats`, `startScan`. What the iOS project needs for scanning one code: `CodeScanner.scan(...)` (add it by hand for a scan outside the recipe), which presents `DataScannerViewController` (iOS 16+) and needs `NSCameraUsageDescription` in Info.plist: the iOS scanner needs camera access although Google's did not. A format outside the table (UPC-A, ITF, all formats) has no unambiguous Vision symbology, and a failure listener that reads the exception has no counterpart. Report only; a successful decode has not been verified on a device.
- **[Low]** Declined: biometry-bound secret — 2 use(s) of biometry-bound secret, a non-goal (docs/known-non-goals.md), were NOT translated: `app/src/main/java/com/onenative/bark/support/KeychainStore.kt:5`, `app/src/main/java/com/onenative/bark/support/KeychainStore.kt:41`.
- **[Low]** Declined: SDK Barcode — 12 use(s) of the third-party SDK `Barcode` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:13`, `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:44`, `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:45`, `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:46`, `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:47`, `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:48`, `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:49`, `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:50`, `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:51`, `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:52`, `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:53`, `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:54`.
- **[Low]** Declined: SDK CmBlockQuote — 2 use(s) of the third-party SDK `CmBlockQuote` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:20`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:110`.
- **[Low]** Declined: SDK CmBulletList — 2 use(s) of the third-party SDK `CmBulletList` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:21`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:112`.
- **[Low]** Declined: SDK CmCode — 4 use(s) of the third-party SDK `CmCode` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:22`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:63`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:78`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:107`.
- **[Low]** Declined: SDK CmDocument — 2 use(s) of the third-party SDK `CmDocument` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:23`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:100`.
- **[Low]** Declined: SDK CmEmphasis — 2 use(s) of the third-party SDK `CmEmphasis` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:24`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:104`.
- **[Low]** Declined: SDK CmFencedCodeBlock — 3 use(s) of the third-party SDK `CmFencedCodeBlock` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:25`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:80`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:108`.
- **[Low]** Declined: SDK CmHardLineBreak — 3 use(s) of the third-party SDK `CmHardLineBreak` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:26`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:64`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:116`.
- **[Low]** Declined: SDK CmHeading — 3 use(s) of the third-party SDK `CmHeading` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:27`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:82`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:109`.
- **[Low]** Declined: SDK CmHtmlBlock — 2 use(s) of the third-party SDK `CmHtmlBlock` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:28`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:118`.
- **[Low]** Declined: SDK CmHtmlInline — 2 use(s) of the third-party SDK `CmHtmlInline` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:29`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:119`.
- **[Low]** Declined: SDK CmImage — 3 use(s) of the third-party SDK `CmImage` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:30`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:92`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:114`.
- **[Low]** Declined: SDK CmIndentedCodeBlock — 3 use(s) of the third-party SDK `CmIndentedCodeBlock` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:31`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:80`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:108`.
- **[Low]** Declined: SDK CmLink — 3 use(s) of the third-party SDK `CmLink` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:32`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:77`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:106`.
- **[Low]** Declined: SDK CmListItem — 2 use(s) of the third-party SDK `CmListItem` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:33`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:113`.
- **[Low]** Declined: SDK CmOrderedList — 3 use(s) of the third-party SDK `CmOrderedList` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:34`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:84`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:111`.
- **[Low]** Declined: SDK CmParagraph — 2 use(s) of the third-party SDK `CmParagraph` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:35`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:101`.
- **[Low]** Declined: SDK CmSoftLineBreak — 3 use(s) of the third-party SDK `CmSoftLineBreak` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:36`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:64`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:115`.
- **[Low]** Declined: SDK CmStrikethrough — 2 use(s) of the third-party SDK `CmStrikethrough` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:19`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:105`.
- **[Low]** Declined: SDK CmStrongEmphasis — 2 use(s) of the third-party SDK `CmStrongEmphasis` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:37`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:103`.
- **[Low]** Declined: SDK CmText — 4 use(s) of the third-party SDK `CmText` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:38`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:62`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:73`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:102`.
- **[Low]** Declined: SDK CmThematicBreak — 2 use(s) of the third-party SDK `CmThematicBreak` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:39`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:117`.
- **[Low]** Declined: SDK GmsBarcodeScannerOptions — 2 use(s) of the third-party SDK `GmsBarcodeScannerOptions` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:14`, `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:61`.
- **[Low]** Declined: SDK GmsBarcodeScanning — 2 use(s) of the third-party SDK `GmsBarcodeScanning` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:15`, `app/src/main/java/com/onenative/bark/screens/CodeScanner.kt:63`.
- **[Low]** Declined: SDK Node — 24 use(s) of the third-party SDK `Node` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:17`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:51`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:61`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:68`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:72`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:73`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:74`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:75`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:76`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:77`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:78`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:79`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:82`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:83`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:84`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:85`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:86`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:92`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:93`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:94`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:95`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:96`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:97`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:99`.
- **[Low]** Declined: SDK Parser — 2 use(s) of the third-party SDK `Parser` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:18`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:46`.
- **[Low]** Declined: SDK StrikethroughExtension — 2 use(s) of the third-party SDK `StrikethroughExtension` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:14`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:47`.
- **[Low]** Declined: SDK TaskListItemMarker — 3 use(s) of the third-party SDK `TaskListItemMarker` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:15`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:55`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:90`.
- **[Low]** Declined: SDK TaskListItemsExtension — 2 use(s) of the third-party SDK `TaskListItemsExtension` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/screens/Markdown.kt:16`, `app/src/main/java/com/onenative/bark/screens/Markdown.kt:47`.
- **[Low]** Declined: SDK XmlPullParser — 8 use(s) of the third-party SDK `XmlPullParser` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/support/XMLParser.kt:5`, `app/src/main/java/com/onenative/bark/support/XMLParser.kt:69`, `app/src/main/java/com/onenative/bark/support/XMLParser.kt:79`, `app/src/main/java/com/onenative/bark/support/XMLParser.kt:86`, `app/src/main/java/com/onenative/bark/support/XMLParser.kt:90`, `app/src/main/java/com/onenative/bark/support/XMLParser.kt:91`, `app/src/main/java/com/onenative/bark/support/XMLParser.kt:92`, `app/src/main/java/com/onenative/bark/support/XMLParser.kt:93`.
- **[Low]** Declined: SDK XmlPullParserException — 2 use(s) of the third-party SDK `XmlPullParserException` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/bark/support/XMLParser.kt:6`, `app/src/main/java/com/onenative/bark/support/XMLParser.kt:52`.

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- The source declares `minSdk = 31`, which maps to iOS 15 by release year; `IPHONEOS_DEPLOYMENT_TARGET` stays at the 16.0 default.
- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## CryptoSettingControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/CryptoSettingControllerScreen.kt`)_

Generated: `CryptoSettingControllerScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: CryptoSettingViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `CryptoSettingViewModel` (CryptoSettingViewModel.swift), built by `CryptoSettingViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those). It needs `dependencies: Dependencies` — the view takes them as init parameters.
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Low]** keyTextFieldFocus property — Local value `val keyTextFieldFocus = remember { FocusRequester() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `keyTextFieldFocus` are at least declared; replace its type and add the real logic manually.
- **[Medium]** ScrollView view — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Low]** DropDownField view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Low]** DropDownField view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Low]** DropDownField view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** OutlinedTextField -> TextField — Compose's OutlinedTextField(value:, onValueChange:, label:) was translated to SwiftUI's TextField(_:text:) — verify the binding writes back correctly and the label text matches (onValueChange's body wasn't re-parsed; only a plain `= it` assignment is assumed).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .focusRequester modifier declined — Declined (no iOS form): `focusRequester` (`.focusRequester(keyTextFieldFocus)`) is a Compose modifier with no SwiftUI form: it is a comment where it stood in the modifier chain, and the view is drawn without it.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's TextButton (a chromeless tappable area, what a SwiftUI navigation row becomes on Android) was mapped to SwiftUI's Button(action:), plain when its label has the text's colour; its Material colours and shape have no SwiftUI spelling and are left off, its content padding is padding on the button.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Low]** Parser note — `Modifier.verticalScroll(...)` on `VStack` was written as a ScrollView(.vertical) holding it.
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.
- **[Medium]** RxSwift package — The Swift imports CryptoSwift, Kingfisher, Markdown, RealmSwift, RxCocoa, RxDataSources, RxRelay, RxSwift, SwiftyJSON (the iOS originals of the Rx types that the Android support library emulates), so the Xcode project depends on the RxSwift package (https://github.com/ReactiveX/RxSwift.git, from 6.0.0) and the CryptoSwift package (https://github.com/krzyzanowskim/CryptoSwift.git, from 1.8.0, for `AES`) and the RxDataSources package (https://github.com/RxSwiftCommunity/RxDataSources.git, from 5.0.0, for `SectionModel`). Xcode resolves it when the project is opened, which needs network access then. The package reference was written from Xcode 15's project format and has not been opened in Xcode.

## GlassView  _(from `app/src/main/java/com/onenative/bark/screens/GlassView.kt`)_

Generated: `GlassViewView.swift`

- **[Medium]** content parameter — Compose's trailing-content-lambda parameter `content: @Composable BoxScope.() -> Unit` was recognized as this composable's own child-content builder — the struct was made generic (`<Content: View>`) with `content` declared `@ViewBuilder`; verify every call site now supplies a trailing closure (`GlassViewView { ... }`) instead of passing a value positionally.
- **[Medium]** Surface wrapper — Compose's Surface has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color/elevation/shape with environment modifiers (.background(), .shadow(), .clipShape()) manually.
- **[Low]** content view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** .overlay modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.

## HomeDocumentsCard  _(from `app/src/main/java/com/onenative/bark/screens/HomeDocumentsCard.kt`)_

Generated: `HomeDocumentsCardView.swift`

- **[Medium]** GlassView -> GlassViewView call — `GlassView(...)` calls another composable in this project that itself got generated as `GlassViewView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `GlassViewView`'s own parameters were generated).
- **[Medium]** Column(header Text) -> Section — Compose's Column with a MaterialTheme.typography.titleSmall-styled header Text (this tool's own forward-direction shape for a standalone Section) was rewritten back to SwiftUI's Section("title") { ... } — verify styling, and that any trailing content that was originally a footer: closure (now indistinguishable from an ordinary row once flattened) still reads correctly.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height(6.dp) was translated to SwiftUI's .frame(height: 6) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyMedium was mapped to .font(.callout) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height(14.dp) was translated to SwiftUI's .frame(height: 14) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** HomeFlatButton -> HomeFlatButtonView call — `HomeFlatButton(...)` calls another composable in this project that itself got generated as `HomeFlatButtonView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeFlatButtonView`'s own parameters were generated).
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** HomeFlatButton -> HomeFlatButtonView call — `HomeFlatButton(...)` calls another composable in this project that itself got generated as `HomeFlatButtonView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeFlatButtonView`'s own parameters were generated).
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .height modifier — Compose's Modifier.height(44.dp) was translated to SwiftUI's .frame(height: 44, alignment: .top) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.

## HomeExampleCard  _(from `app/src/main/java/com/onenative/bark/screens/HomeExampleCard.kt`)_

Generated: `HomeExampleCardView.swift`

- **[Medium]** GlassView -> GlassViewView call — `GlassView(...)` calls another composable in this project that itself got generated as `GlassViewView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `GlassViewView`'s own parameters were generated).
- **[Medium]** Column(header Text) -> Section — Compose's Column with a MaterialTheme.typography.titleSmall-styled header Text (this tool's own forward-direction shape for a standalone Section) was rewritten back to SwiftUI's Section("title") { ... } — verify styling, and that any trailing content that was originally a footer: closure (now indistinguishable from an ordinary row once flattened) still reads correctly.
- **[Medium]** Text argument fontFamily — Not converted: the Compose argument `fontFamily` of `Text` has no SwiftUI spelling (SwiftUI's Text takes only its content as an argument; styling is a modifier), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fontWeight modifier — Weight token spelling differs (.bold vs FontWeight.Bold) — verify the value translated to a valid token on the target platform.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Low]** .align modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** HomeExampleSegmentedControl -> HomeExampleSegmentedControlView call — `HomeExampleSegmentedControl(...)` calls another composable in this project that itself got generated as `HomeExampleSegmentedControlView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeExampleSegmentedControlView`'s own parameters were generated).
- **[Low]** .align modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height(6.dp) was translated to SwiftUI's .frame(height: 6) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** Text argument fontFamily — Not converted: the Compose argument `fontFamily` of `Text` has no SwiftUI spelling (SwiftUI's Text takes only its content as an argument; styling is a modifier), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .cornerRadius modifier — Compose's clip(RoundedCornerShape(14.dp)) was translated to .cornerRadius(14) — verify the radius value/unit round-tripped correctly.
- **[Medium]** HomeSplitButton -> HomeSplitButtonView call — `HomeSplitButton(...)` calls another composable in this project that itself got generated as `HomeSplitButtonView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeSplitButtonView`'s own parameters were generated).
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** HomeFlatButton -> HomeFlatButtonView call — `HomeFlatButton(...)` calls another composable in this project that itself got generated as `HomeFlatButtonView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeFlatButtonView`'s own parameters were generated).
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .height modifier — Compose's Modifier.height(44.dp) was translated to SwiftUI's .frame(height: 44, alignment: .top) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.

## HomeExampleSegmentedControl  _(from `app/src/main/java/com/onenative/bark/screens/HomeExampleSegmentedControl.kt`)_

Generated: `HomeExampleSegmentedControlView.swift`

- **[Low]** titleColor property — Local delegate `val titleColor by androidx.compose.animation.animateColorAsState(targetValue = if (index == selectedIndex) MaterialTheme.colorScheme.onSurface else MaterialTheme.colorScheme.onSurface.copy(alpha = 0.3f), animationSpec = androidx.compose.animation.core.tween(180), label = "title")` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `titleColor` are at least declared; replace its type and add the real delegate logic manually.
- **[Medium]** HStack argument _0 — Not converted: the Compose argument `_0` of `HStack` has no SwiftUI spelling (SwiftUI's stacks take only an alignment and a spacing), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** ForEach item identity — Compose's `items(..., key = { it.offset })` key selector was translated to `ForEach(..., id: \.offset)` — verify `offset` is Hashable and uniquely identifies each item.
- **[Medium]** Text argument fontFamily — Not converted: the Compose argument `fontFamily` of `Text` has no SwiftUI spelling (SwiftUI's Text takes only its content as an argument; styling is a modifier), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fontWeight modifier — Weight token spelling differs (.bold vs FontWeight.Bold) — verify the value translated to a valid token on the target platform.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Low]** Parser note — `titles.forEachIndexed { ... }` was written as a ForEach — verify the iteration.

## HomeFlatButton  _(from `app/src/main/java/com/onenative/bark/screens/HomeFlatButton.kt`)_

Generated: `HomeFlatButtonView.swift`

- **[Low]** interaction property — Local value `val interaction = remember { MutableInteractionSource() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `interaction` are at least declared; replace its type and add the real logic manually.
- **[Low]** pressed property — Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyMedium was mapped to .font(.callout) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Icon -> Image — `Icon(icon)` is `Image(systemName: icon)`: the parameter holds the SF Symbol name.
- **[Medium]** Icon tint — `tint = tintColor` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(20.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .onTapGesture modifier — Compose's clickable(interactionSource = `interaction`) was dropped: SwiftUI's tap gesture has no interaction source, so a pressed look read from `interaction` (collectIsPressedAsState) does not change on iOS; the tap itself works.
- **[Medium]** .border modifier — Compose's Modifier.border(width, color) was translated to SwiftUI's .border(color, width:) — note the two platforms take these in the OPPOSITE argument order. Its shape argument (`shape`) isn't a plain single-value RoundedCornerShape — OneNative only resolves that form to a rounded-rectangle overlay — dropped; only a plain rectangular border was translated.
- **[Medium]** .clip modifier declined — Declined (no iOS form): `clip` (`.clip(shape)`) is a Compose modifier with no SwiftUI form: it is a comment where it stood in the modifier chain, and the view is drawn without it.
- **[Medium]** Parser note — Conditional composable (`if (!title.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.

## HomeGlassButton  _(from `app/src/main/java/com/onenative/bark/screens/HomeGlassButton.kt`)_

Generated: `HomeGlassButtonView.swift`

- **[Low]** interaction property — Local value `val interaction = remember { MutableInteractionSource() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `interaction` are at least declared; replace its type and add the real logic manually.
- **[Low]** pressed property — Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
- **[Medium]** GlassView -> GlassViewView call — `GlassView(...)` calls another composable in this project that itself got generated as `GlassViewView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `GlassViewView`'s own parameters were generated).
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyMedium was mapped to .font(.callout) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Icon -> Image — `Icon(icon)` is `Image(systemName: icon)`: the parameter holds the SF Symbol name.
- **[Medium]** Icon tint — `tint = tintColor` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(20.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .onTapGesture modifier — Compose's clickable(interactionSource = `interaction`) was dropped: SwiftUI's tap gesture has no interaction source, so a pressed look read from `interaction` (collectIsPressedAsState) does not change on iOS; the tap itself works.
- **[Medium]** Parser note — Conditional composable (`if (!title.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.

## HomePermissionCard  _(from `app/src/main/java/com/onenative/bark/screens/HomePermissionCard.kt`)_

Generated: `HomePermissionCardView.swift`

- **[Medium]** GlassView -> GlassViewView call — `GlassView(...)` calls another composable in this project that itself got generated as `GlassViewView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `GlassViewView`'s own parameters were generated).
- **[Medium]** GlassView -> GlassViewView call — `GlassView(...)` calls another composable in this project that itself got generated as `GlassViewView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `GlassViewView`'s own parameters were generated).
- **[Medium]** Icon tint — `tint = Color(type.tintColor.argb)` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(44.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .width modifier — Compose's Modifier.width(12.dp) was translated to SwiftUI's .frame(width: 12) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** Column(header Text) -> Section — Compose's Column with a MaterialTheme.typography.titleSmall-styled header Text (this tool's own forward-direction shape for a standalone Section) was rewritten back to SwiftUI's Section("title") { ... } — verify styling, and that any trailing content that was originally a footer: closure (now indistinguishable from an ordinary row once flattened) still reads correctly.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height(2.dp) was translated to SwiftUI's .frame(height: 2) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodySmall was mapped to .font(.footnote) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .width modifier — Compose's Modifier.width(6.dp) was translated to SwiftUI's .frame(width: 6) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** HomeGlassButton -> HomeGlassButtonView call — `HomeGlassButton(...)` calls another composable in this project that itself got generated as `HomeGlassButtonView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeGlassButtonView`'s own parameters were generated).
- **[Medium]** .height modifier — Compose's Modifier.height(36.dp) was translated to SwiftUI's .frame(height: 36) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Parser note — Conditional composable (`if (type.showsButton)`) was preserved structurally — verify the condition and branches compile as translated.

## HomeSettingRow  _(from `app/src/main/java/com/onenative/bark/screens/HomeSettingRow.kt`)_

Generated: `HomeSettingRowView.swift`

- **[Low]** interaction property — Local value `val interaction = remember { MutableInteractionSource() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `interaction` are at least declared; replace its type and add the real logic manually.
- **[Low]** pressed property — Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
- **[Medium]** GlassView -> GlassViewView call — `GlassView(...)` calls another composable in this project that itself got generated as `GlassViewView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `GlassViewView`'s own parameters were generated).
- **[Medium]** Icon -> Image — `Icon(icon)` is `Image(systemName: icon)`: the parameter holds the SF Symbol name.
- **[Medium]** Icon tint — `tint = tintColor` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(18.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(32.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .width modifier — Compose's Modifier.width(12.dp) was translated to SwiftUI's .frame(width: 12) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyLarge was mapped to .font(.body) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Icon tint — `tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.6f)` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(16.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .onTapGesture modifier — Compose's clickable(interactionSource = `interaction`) was dropped: SwiftUI's tap gesture has no interaction source, so a pressed look read from `interaction` (collectIsPressedAsState) does not change on iOS; the tap itself works.
- **[Medium]** modifier argument — Swift has no `if`-as-expression (in the subset this tool targets) — rewrote Kotlin's `if (cond) a else b` to `cond ? a : b`; verify both branches still read correctly.

## HomeSettingsCard  _(from `app/src/main/java/com/onenative/bark/screens/HomeSettingsCard.kt`)_

Generated: `HomeSettingsCardView.swift`

- **[Medium]** GlassView -> GlassViewView call — `GlassView(...)` calls another composable in this project that itself got generated as `GlassViewView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `GlassViewView`'s own parameters were generated).
- **[Medium]** HomeSettingRow -> HomeSettingRowView call — `HomeSettingRow(...)` calls another composable in this project that itself got generated as `HomeSettingRowView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeSettingRowView`'s own parameters were generated).
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** HomeSettingRow -> HomeSettingRowView call — `HomeSettingRow(...)` calls another composable in this project that itself got generated as `HomeSettingRowView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeSettingRowView`'s own parameters were generated).
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** HomeSettingRow -> HomeSettingRowView call — `HomeSettingRow(...)` calls another composable in this project that itself got generated as `HomeSettingRowView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeSettingRowView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.

## HomeSplitButton  _(from `app/src/main/java/com/onenative/bark/screens/HomeSplitButton.kt`)_

Generated: `HomeSplitButtonView.swift`

- **[Low]** interaction property — Local value `val interaction = remember { MutableInteractionSource() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `interaction` are at least declared; replace its type and add the real logic manually.
- **[Low]** pressed property — Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyMedium was mapped to .font(.callout) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** modifier argument — Swift has no `if`-as-expression (in the subset this tool targets) — rewrote Kotlin's `if (cond) a else b` to `cond ? a : b`; verify both branches still read correctly.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .onTapGesture modifier — Compose's clickable(interactionSource = `interaction`) was dropped: SwiftUI's tap gesture has no interaction source, so a pressed look read from `interaction` (collectIsPressedAsState) does not change on iOS; the tap itself works.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity, alignment: .top) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .width modifier — Compose's Modifier.width(1.dp) was translated to SwiftUI's .frame(width: 1) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** Icon tint — `tint = tintColor` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(18.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** DropdownMenu composable — Not converted: `DropdownMenu` has no entry in OneNative's component catalog, so it was replaced by `EmptyView()` (its arguments and content are not carried over) instead of being written in the source spelling, which does not compile. Rebuild this part by hand.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .width modifier — Compose's Modifier.width(42.dp) was translated to SwiftUI's .frame(width: 42) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Low]** .fixedSize modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .border modifier — Compose's Modifier.border(width, color) was translated to SwiftUI's .border(color, width:) — note the two platforms take these in the OPPOSITE argument order. Its shape argument (`shape`) isn't a plain single-value RoundedCornerShape — OneNative only resolves that form to a rounded-rectangle overlay — dropped; only a plain rectangular border was translated.
- **[Medium]** .clip modifier declined — Declined (no iOS form): `clip` (`.clip(shape)`) is a Compose modifier with no SwiftUI form: it is a comment where it stood in the modifier chain, and the view is drawn without it.
- **[Medium]** modifier argument — Swift has no `if`-as-expression (in the subset this tool targets) — rewrote Kotlin's `if (cond) a else b` to `cond ? a : b`; verify both branches still read correctly.
- **[Low]** Parser note — Parsing stopped partway through a composable body — the remainder was copied verbatim for manual review.

## HomeViewControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/HomeViewControllerScreen.kt`)_

Generated: `HomeViewControllerScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: HomeViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `HomeViewModel` (HomeViewModel.swift), built by `HomeViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Medium]** exampleCardCopyMenu initial value — Swift has no `listOf(...)`/`arrayOf(...)` collection syntax — rewrote Kotlin's factory call to a bracket array literal `[e1, e2, ...]`; verify the element type is inferred correctly.
- **[Low]** screenScroll property — Local value `val screenScroll = rememberScrollState()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `screenScroll` are at least declared; replace its type and add the real logic manually.
- **[Low]** screenScrollToTop property — Local value `val screenScrollToTop: () -> Unit = { scope.launch { screenScroll.animateScrollTo(0) } }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `screenScrollToTop` are at least declared; replace its type and add the real logic manually.
- **[Low]** hasNotificationPermission property — Local value `val hasNotificationPermission: (UNAuthorizationStatus) -> Boolean = hasNotificationPermission@{ status ->
        status == UNAuthorizationStatus.authorized || status == UNAuthorizationStatus.provisional || status == UNAuthorizationStatus.ephemeral
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `hasNotificationPermission` are at least declared; replace its type and add the real logic manually.
- **[Low]** permissionCardType property — Local value `val permissionCardType: (UNNotificationSettings) -> PermissionCardType = permissionCardType@{ settings ->
        if (!hasNotificationPermission(settings.authorizationStatus)) {
            return@permissionCardType PermissionCardType.notification
        }
        if (settings.criticalAlertSetting == UNNotificationSetting.disabled) {
            return@permissionCardType PermissionCardType.criticalAlert
        }
        return@permissionCardType PermissionCardType.granted
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `permissionCardType` are at least declared; replace its type and add the real logic manually.
- **[Low]** refreshNotificationPermission property — Local value `val refreshNotificationPermission: () -> Unit = refreshNotificationPermission@{
        scope.launch {
            val settings = UNUserNotificationCenter.current().notificationSettings()
            permissionCardTypeState = permissionCardType(settings)
            // a view with state is shown once its state is set
        }
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `refreshNotificationPermission` are at least declared; replace its type and add the real logic manually.
- **[Low]** enableNotifications property — Local value `val enableNotifications: () -> Unit = enableNotifications@{
        scope.launch {
            val settings = UNUserNotificationCenter.current().notificationSettings()
            if (settings.authorizationStatus == UNAuthorizationStatus.denied || settings.criticalAlertSetting == UNNotificationSetting.disabled) {
                run {
                    val url = urlOrNull(UIApplication.openSettingsURLString)
                    if (url != null) {
                        UIApplication.shared.open(url)
                    }
                }
                return@launch
            }
            val granted = (runCatching { UNUserNotificationCenter.current().requestAuthorization(options = listOf(UNAuthorizationOptions.alert, UNAuthorizationOptions.sound, UNAuthorizationOptions.badge, UNAuthorizationOptions.criticalAlert)) }.getOrNull()) ?: false
            if (granted) {
                UIApplication.shared.registerForRemoteNotifications()
            }
            refreshNotificationPermission()
        }
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `enableNotifications` are at least declared; replace its type and add the real logic manually.
- **[Low]** updateExample property — Local value `val updateExample: () -> Unit = updateExample@{
        val type = HomeViewModel.ExampleType.values().firstOrNull { rawCase -> rawCase.rawValue == exampleCardSelectedIndex }
        if (type == null) {
            return@updateExample
        }
        exampleTypeRelay.accept(type)
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `updateExample` are at least declared; replace its type and add the real logic manually.
- **[Low]** copyToClipboard property — Local value `val copyToClipboard: (String) -> Unit = copyToClipboard@{ text ->
        Clipboard.text = text
        scope.launch { snackbar.showSnackbar("Copy".localized) }
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyToClipboard` are at least declared; replace its type and add the real logic manually.
- **[Low]** copyExample property — Local value `val copyExample: () -> Unit = copyExample@{
        copyToClipboard(exampleCardCodeText)
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyExample` are at least declared; replace its type and add the real logic manually.
- **[Low]** presentPermissionAlert property — Local value `val presentPermissionAlert: () -> Unit = presentPermissionAlert@{
        val alert = UIAlertController(title = "notificationPermissionOff".localized, message = "notificationPermissionAlertMessage".localized, preferredStyle = UIAlertControllerStyle.Alert)
        alert.addAction(UIAlertAction(title = "goToSettings".localized, style = UIAlertActionStyle.Default, handler = { enableNotifications() }))
        alert.addAction(UIAlertAction(title = "Cancel".localized, style = UIAlertActionStyle.Cancel))
        UiAlerts.present(alert)
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `presentPermissionAlert` are at least declared; replace its type and add the real logic manually.
- **[Low]** testExample property — Local value `val testExample: () -> Unit = testExample@{
        scope.launch {
            val settings = UNUserNotificationCenter.current().notificationSettings()
            if (!(hasNotificationPermission(settings.authorizationStatus))) {
                presentPermissionAlert()
                return@launch
            }
            val type = HomeViewModel.ExampleType.values().firstOrNull { rawCase -> rawCase.rawValue == exampleCardSelectedIndex }
            if (type == null) {
                return@launch
            }
            testExampleRelay.accept(type)
        }
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `testExample` are at least declared; replace its type and add the real logic manually.
- **[Low]** openServerList property — Local value `val openServerList: () -> Unit = openServerList@{
        navigate("ServerListViewController")
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openServerList` are at least declared; replace its type and add the real logic manually.
- **[Low]** openEncryptionSettings property — Local value `val openEncryptionSettings: () -> Unit = openEncryptionSettings@{
        navigate("CryptoSettingController")
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openEncryptionSettings` are at least declared; replace its type and add the real logic manually.
- **[Low]** openSounds property — Local value `val openSounds: () -> Unit = openSounds@{
        navigate("SoundsViewController")
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openSounds` are at least declared; replace its type and add the real logic manually.
- **[Low]** openDocumentation property — Local value `val openDocumentation: () -> Unit = openDocumentation@{
        uriHandler.openSafe("paramsUrl".localized)
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openDocumentation` are at least declared; replace its type and add the real logic manually.
- **[Low]** openFAQ property — Local value `val openFAQ: () -> Unit = openFAQ@{
        uriHandler.openSafe("faqUrl".localized)
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `openFAQ` are at least declared; replace its type and add the real logic manually.
- **[Low]** addServer property — Local value `val addServer: () -> Unit = addServer@{
        navigate("NewServerViewController")
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `addServer` are at least declared; replace its type and add the real logic manually.
- **[Low]** copyAddressAndKey property — Local value `val copyAddressAndKey: () -> Unit = copyAddressAndKey@{
        copyToClipboard(ServerManager.shared.currentServer.addressAndKey)
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyAddressAndKey` are at least declared; replace its type and add the real logic manually.
- **[Low]** copyKey property — Local value `val copyKey: () -> Unit = copyKey@{
        copyToClipboard(ServerManager.shared.currentServer.key)
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyKey` are at least declared; replace its type and add the real logic manually.
- **[Low]** showQRCode property — Local value `val showQRCode: () -> Unit = showQRCode@{
        navigate("PushQRCodeViewController")
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `showQRCode` are at least declared; replace its type and add the real logic manually.
- **[Low]** refreshCopyMenu property — Local value `val refreshCopyMenu: () -> Unit = refreshCopyMenu@{
        val server = ServerManager.shared.currentServer
        val hasKey = !server.key.isEmpty()
        data class MenuItemsItem(val title: String, val icon: String, val action: () -> Unit)
        val menuItems: List<MenuItemsItem> = listOf(MenuItemsItem("copyAddressAndKey".localized, "link", { copyAddressAndKey() }), MenuItemsItem("copyKey".localized, "key", { copyKey() }), MenuItemsItem("showQRCode".localized, "qrcode", { showQRCode() }))
        exampleCardCopyMenu = if (hasKey) menuItems.map { item -> item.title to { item.action() } } else emptyList()
        // the dropdown's items are announced by the dropdown
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `refreshCopyMenu` are at least declared; replace its type and add the real logic manually.
- **[Low]** resumeOwner property — Local value `val resumeOwner = androidx.lifecycle.compose.LocalLifecycleOwner.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `resumeOwner` are at least declared; replace its type and add the real logic manually.
- **[Low]** NotificationAuthorizationHost view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** ScrollView view — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** HomePermissionCard -> HomePermissionCardView call — `HomePermissionCard(...)` calls another composable in this project that itself got generated as `HomePermissionCardView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomePermissionCardView`'s own parameters were generated).
- **[Medium]** HomeExampleCard -> HomeExampleCardView call — `HomeExampleCard(...)` calls another composable in this project that itself got generated as `HomeExampleCardView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeExampleCardView`'s own parameters were generated).
- **[Medium]** HomeSettingsCard -> HomeSettingsCardView call — `HomeSettingsCard(...)` calls another composable in this project that itself got generated as `HomeSettingsCardView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeSettingsCardView`'s own parameters were generated).
- **[Medium]** HomeDocumentsCard -> HomeDocumentsCardView call — `HomeDocumentsCard(...)` calls another composable in this project that itself got generated as `HomeDocumentsCardView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeDocumentsCardView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Medium]** Root view wrapping — Multiple top-level views were wrapped in a VStack since SwiftUI requires a single root view — verify this is the intended layout.
- **[Low]** Parser note — `DisposableEffect(resumeOwner) {
        val observer = androidx.lifecycle.Lifecy…` was not translated — DisposableEffect's body isn't a single bare `onDispose { ... }` block (the only shape OneNative translates, to SwiftUI's .onDisappear) — port the logic manually.
- **[Low]** Parser note — `Modifier.verticalScroll(...)` on `VStack` was written as a ScrollView(.vertical) holding it; the scroll state `screenScroll` is not connected (SwiftUI's ScrollView keeps its own position — use a ScrollViewReader to move it).
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## MessageListViewControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/MessageListViewControllerScreen.kt`)_

Generated: `MessageListViewControllerScreenView.swift`

- **[Low]** viewModel property — Local value `val viewModel: MessageListViewModel = viewModel(key = if (filtered) "group:${group.orEmpty()}" else null)` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `viewModel` are at least declared; replace its type and add the real logic manually.
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Low]** listState property — Local value `val listState = androidx.compose.foundation.lazy.rememberLazyListState()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `listState` are at least declared; replace its type and add the real logic manually.
- **[Low]** screenScrollToTop property — Local value `val screenScrollToTop: () -> Unit = { scope.launch { listState.animateScrollToItem(0) } }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `screenScrollToTop` are at least declared; replace its type and add the real logic manually.
- **[Low]** finishInitialLoadingTransition property — Local value `val finishInitialLoadingTransition: () -> Unit = { if (!hasFinishedInitialLoadingTransition) hasFinishedInitialLoadingTransition = true }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `finishInitialLoadingTransition` are at least declared; replace its type and add the real logic manually.
- **[Low]** foregroundOwner property — Local value `val foregroundOwner = androidx.lifecycle.compose.LocalLifecycleOwner.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `foregroundOwner` are at least declared; replace its type and add the real logic manually.
- **[Low]** messageActions property — Local value `val messageActions: (MessageItemModel, () -> Unit) -> Unit = { message, remove ->
        val sheet = UIAlertController(null, null, UIAlertControllerStyle.ActionSheet)
        sheet.addAction(UIAlertAction("Copy2".localized) { Clipboard.text = message.attributedText?.string ?: ""; scope.launch { snackbar.showSnackbar("Copy".localized) } })
        sheet.addAction(UIAlertAction("removeMessage".localized, UIAlertActionStyle.Destructive) { remove() })
        sheet.addAction(UIAlertAction("Cancel".localized, UIAlertActionStyle.Cancel))
        UiAlerts.present(sheet)
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `messageActions` are at least declared; replace its type and add the real logic manually.
- **[Low]** clearAlert property — Local value `val clearAlert: (MessageDeleteTimeRange) -> Unit = { range ->
        val alert = UIAlertController(null, "${"clearFrom".localized}\n${range.string}", UIAlertControllerStyle.Alert)
        alert.addAction(UIAlertAction("clear".localized, UIAlertActionStyle.Destructive) { clearRelay.accept(range) })
        alert.addAction(UIAlertAction("Cancel".localized, UIAlertActionStyle.Cancel))
        UiAlerts.present(alert)
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `clearAlert` are at least declared; replace its type and add the real logic manually.
- **[Medium]** tableViewSections initial value — Swift has no `listOf(...)`/`arrayOf(...)` collection syntax — rewrote Kotlin's factory call to a bracket array literal `[e1, e2, ...]`; verify the element type is inferred correctly.
- **[Medium]** OutlinedTextField -> TextField — Compose's OutlinedTextField(value:, onValueChange:, label:) was translated to SwiftUI's TextField(_:text:) — verify the binding writes back correctly and the label text matches (onValueChange's body wasn't re-parsed; only a plain `= it` assignment is assumed). Also carried: its icons stand beside it in a row, without Material's outline.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Low]** tableViewSections view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity, alignment: .top) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .refreshable modifier — Compose's PullToRefreshBox(isRefreshing:, onRefresh:) wrapping this view was rewritten to SwiftUI's .refreshable { ... } — verify the refresh body's async/suspend behavior; the synthesized isRefreshing/coroutine-scope state from the original Compose source may be left behind as an unused @State property or a stale "not translated" note elsewhere in this file — harmless to compilation, safe to delete.
- **[Medium]** LaunchedEffect uses snapshotFlow — Not converted: `LaunchedEffect(listState)` is a `snapshotFlow` pipeline, which has no SwiftUI counterpart, so the effect was left off the output instead of being written in Kotlin, which does not parse as Swift. Port what it does by hand (for "load more at the end of the list": load when the last row appears).
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** DropdownMenu composable — Not converted: `DropdownMenu` has no entry in OneNative's component catalog, so it was replaced by `EmptyView()` (its arguments and content are not carried over) instead of being written in the source spelling, which does not compile. Rebuild this part by hand.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** Icon composable — Not converted: `androidx.compose.ui.res.painterResource(id = if (groupButtonSelected.value) R.drawable.group_collapse else R.drawable.group_expand)` has no SF Symbol in OneNative's icon catalog, so a placeholder symbol (`questionmark.circle`) was used instead of the Compose call, which does not compile in Swift; find an equivalent at developer.apple.com/sf-symbols.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** MessageListViewControllerScreen -> MessageListViewControllerScreenView call — `MessageListViewControllerScreen(...)` calls another composable in this project that itself got generated as `MessageListViewControllerScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `MessageListViewControllerScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** LaunchedEffect calls snapshotFlow — `LaunchedEffect(Unit)` calls `snapshotFlow`, which has no SwiftUI counterpart. The effect was kept because it does more than that, and the call stays as written, so it does not resolve: replace it by hand.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Medium]** Root view wrapping — Multiple top-level views were wrapped in a VStack since SwiftUI requires a single root view — verify this is the intended layout.
- **[Low]** Parser note — `DisposableEffect(foregroundOwner) {
        val observer = androidx.lifecycle.Li…` was not translated — DisposableEffect's body isn't a single bare `onDispose { ... }` block (the only shape OneNative translates, to SwiftUI's .onDisappear) — port the logic manually.
- **[Low]** Parser note — Parsing stopped partway through a composable body — the remainder was copied verbatim for manual review.
- **[Medium]** Parser note — Conditional composable (`if (viewAllOpen)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Low]** Parser note — `PullToRefreshBox` is its content with `.refreshable` (SwiftUI's pull to refresh, with its own indicator); `isRefreshing`, `state` and `indicator` are left out.
- **[Low]** Parser note — `deleteButtonMenuOpen` in the `actions` of `TopAppBar` was not kept: a state of its own
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.
- **[Low]** tableViewRow: composable not written — The composable `tableViewRow` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `tableViewRow`. Write it by hand if the app should show it.
- **[Low]** tableViewSwipe: composable not written — The composable `tableViewSwipe` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `tableViewSwipe`. Write it by hand if the app should show it.
- **[Low]** MessageItemViewRow: composable not written — The composable `MessageItemViewRow` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `MessageItemViewRow`. Write it by hand if the app should show it.
- **[Low]** MessageGroupTableViewCellRow: composable not written — The composable `MessageGroupTableViewCellRow` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `MessageGroupTableViewCellRow`. Write it by hand if the app should show it.

## MessageSettingsViewControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/MessageSettingsViewControllerScreen.kt`)_

Generated: `MessageSettingsViewControllerScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: MessageSettingsViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `MessageSettingsViewModel` (MessageSettingsViewModel.swift), built by `MessageSettingsViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Medium]** headers initial value — Swift has no `listOf(...)`/`arrayOf(...)` collection syntax — rewrote Kotlin's factory call to a bracket array literal `[e1, e2, ...]`; verify the element type is inferred correctly.
- **[Medium]** footers initial value — Swift has no `listOf(...)`/`arrayOf(...)` collection syntax — rewrote Kotlin's factory call to a bracket array literal `[e1, e2, ...]`; verify the element type is inferred correctly.
- **[Medium]** tableViewSections initial value — Swift has no `listOf(...)`/`arrayOf(...)` collection syntax — rewrote Kotlin's factory call to a bracket array literal `[e1, e2, ...]`; verify the element type is inferred correctly.
- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** tableViewSectionHeader view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** tableViewRow view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** tableViewSectionFooter view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** tableViewFooter view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** ContentResolver.openInputStream — A read of a picked file (`contentResolver.openInputStream(...)?.use { ... }`) in an effect was not translated: only `contentResolver.openInputStream(uri)?.use { it.readBytes() }` (Data) and `...use { BitmapFactory.decodeStream(it) }?.asImageBitmap()` (Image) read back as PhotosPickerItem.loadTransferable. It is `nil` in the Swift, and the rest of the effect is translated; read the file by hand.
- **[Low]** Effect statements left out — A statement of this effect that still holds a Kotlin form the Swift translation does not write (a `Pair`, `filterIsInstance` of a case, an `is` test of an enum case, a label written `name = value`) is left out of the Swift, each with a comment at its place.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Low]** Parser note — `tableViewSections.value.forEach { ... }` was written as a ForEach — verify the iteration.
- **[Medium]** Parser note — Conditional composable (`if (!header.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `items(section.items, ...)` was preserved structurally as ForEach — verify SwiftUI ForEach iteration semantics.
- **[Medium]** Parser note — Conditional composable (`if (!footer.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.
- **[Low]** MessageSettingsViewController: class not written — The class `MessageSettingsViewController` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).
- **[Medium]** coroutines in actions -> Task / try? await — The Kotlin coroutine forms of the actions were written as Swift concurrency: a `rememberCoroutineScope()`'s `launch { … }` is `Task { … }`, `tryOrNull { x }` is `try? await x`, `runCatching { x }` is `try? x`, `delay(ms)` is `Task.sleep(nanoseconds:)`, and a view model's suspending function is called with `await`. A `Task` started from a view is not cancelled when the view goes away, as the Compose scope's coroutines were.

## NewServerViewControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/NewServerViewControllerScreen.kt`)_

Generated: `NewServerViewControllerScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: NewServerViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `NewServerViewModel` (NewServerViewModel.swift), built by `NewServerViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Low]** addressTextFieldFocus property — Local value `val addressTextFieldFocus = remember { FocusRequester() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `addressTextFieldFocus` are at least declared; replace its type and add the real logic manually.
- **[Medium]** ScrollView view — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Medium]** OutlinedTextField -> TextField — Compose's OutlinedTextField(value:, onValueChange:, label:) was translated to SwiftUI's TextField(_:text:) — verify the binding writes back correctly and the label text matches (onValueChange's body wasn't re-parsed; only a plain `= it` assignment is assumed). Also carried: its icons stand beside it in a row, without Material's outline.
- **[Low]** TextField argument — Of the text field over `addressTextFieldText.value`, `supportingText` has no counterpart in a SwiftUI field and is left out.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** Icon composable — Not converted: `QrCodeScanner` has no SF Symbol in OneNative's icon catalog, so a placeholder symbol (`questionmark.circle`) was used instead of the Compose call, which does not compile in Swift; find an equivalent at developer.apple.com/sf-symbols.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .focusRequester modifier declined — Declined (no iOS form): `focusRequester` (`.focusRequester(addressTextFieldFocus)`) is a Compose modifier with no SwiftUI form: it is a comment where it stood in the modifier chain, and the view is drawn without it.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Low]** Parser note — `Modifier.verticalScroll(...)` on `VStack` was written as a ScrollView(.vertical) holding it.
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## PushQRCodeViewControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/PushQRCodeViewControllerScreen.kt`)_

Generated: `PushQRCodeViewControllerScreenView.swift`

- **[Medium]** SingleChoiceSegmentedButtonRow -> Picker — Compose's SingleChoiceSegmentedButtonRow/SegmentedButton pattern was rewritten back to SwiftUI's segmented Picker(selection:) { Text(...).tag(...) }.pickerStyle(.segmented) — verify each option's tag/selected-state binding still updates correctly.
- **[Medium]** .pointerInput modifier declined — Declined (no iOS form): `pointerInput` (`.pointerInput(Unit, { })`) is a Compose modifier with no SwiftUI form: it is a comment where it stood in the modifier chain, and the view is drawn without it.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## SectionViewController_iPadScreen  _(from `app/src/main/java/com/onenative/bark/screens/SectionViewController_iPadScreen.kt`)_

Generated: `SectionViewControlleriPadScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: SectionViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `SectionViewModel` (SectionViewModel.swift), built by `SectionViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Medium]** tableViewSections initial value — Swift has no `listOf(...)`/`arrayOf(...)` collection syntax — rewrote Kotlin's factory call to a bracket array literal `[e1, e2, ...]`; verify the element type is inferred correctly.
- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.labelLarge was mapped to .font(.subheadline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Low]** tableViewRow view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Low]** Parser note — `tableViewSections.value.forEach { ... }` was written as a ForEach — verify the iteration.
- **[Medium]** Parser note — Conditional composable (`if (!header.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `items(section.items, ...)` was preserved structurally as ForEach — verify SwiftUI ForEach iteration semantics.
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## ServerListViewControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/ServerListViewControllerScreen.kt`)_

Generated: `ServerListViewControllerScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: ServerListViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `ServerListViewModel` (ServerListViewModel.swift), built by `ServerListViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Medium]** tableViewSections initial value — Swift has no `listOf(...)`/`arrayOf(...)` collection syntax — rewrote Kotlin's factory call to a bracket array literal `[e1, e2, ...]`; verify the element type is inferred correctly.
- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.labelLarge was mapped to .font(.subheadline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Low]** tableViewRow view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Low]** Parser note — `tableViewSections.value.forEach { ... }` was written as a ForEach — verify the iteration.
- **[Medium]** Parser note — Conditional composable (`if (!header.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `items(section.items, ...)` was preserved structurally as ForEach — verify SwiftUI ForEach iteration semantics.
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## SoundsViewControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/SoundsViewControllerScreen.kt`)_

Generated: `SoundsViewControllerScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: SoundsViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `SoundsViewModel` (SoundsViewModel.swift), built by `SoundsViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those). It needs `dependencies: Dependencies` — the view takes them as init parameters.
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Medium]** tableViewSections initial value — Swift has no `listOf(...)`/`arrayOf(...)` collection syntax — rewrote Kotlin's factory call to a bracket array literal `[e1, e2, ...]`; verify the element type is inferred correctly.
- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** ForEach item identity — Compose's `items(..., key = { it.offset })` key selector was translated to `ForEach(..., id: \.offset)` — verify `offset` is Hashable and uniquely identifies each item.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.labelLarge was mapped to .font(.subheadline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Low]** tableViewRow view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** tableViewSectionFooter view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Low]** Parser note — `tableViewSections.value.forEachIndexed { ... }` was written as a ForEach — verify the iteration.
- **[Medium]** Parser note — Conditional composable (`if (!header.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `items(section.items, ...)` was preserved structurally as ForEach — verify SwiftUI ForEach iteration semantics.
- **[Medium]** Parser note — Conditional composable (`if (sectionIndex == 0)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## BarkTheme  _(from `app/src/main/java/com/onenative/bark/ui/theme/Theme.kt`)_

Generated: `BarkThemeView.swift`

- **[Medium]** content parameter — Compose's trailing-content-lambda parameter `content: @Composable () -> Unit` was recognized as this composable's own child-content builder — the struct was made generic (`<Content: View>`) with `content` declared `@ViewBuilder`; verify every call site now supplies a trailing closure (`BarkThemeView { ... }`) instead of passing a value positionally.
- **[Low]** colorScheme property — Local value `val colorScheme = when {
        dynamicColor && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S -> {
            val context = LocalContext.current
            if (darkTheme) dynamicDarkColorScheme(context) else dynamicLightColorScheme(context)
        }
        darkTheme -> DarkColorScheme
        else -> LightColorScheme
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `colorScheme` are at least declared; replace its type and add the real logic manually.
- **[Medium]** MaterialTheme wrapper — Compose's MaterialTheme has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color scheme/typography with environment modifiers (.tint(), custom Font) manually.
- **[Low]** content view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** WindowColors: composable not written — The composable `WindowColors` was not written as a view: no view the conversion wrote calls it (its callers are @Preview functions, which are not converted, or code the conversion left as a review comment, or there are none), so the iOS app has no `WindowColors`. Write it by hand if the app should show it.

## ArchiveSettingCellViewModel  _(from `app/src/main/java/com/onenative/bark/screens/ArchiveSettingCellViewModel.kt`)_

Generated: `ArchiveSettingCellViewModel.swift`

- **[Medium]** ArchiveSettingCellViewModel: ViewModel → ObservableObject — `ArchiveSettingCellViewModel` (from app/src/main/java/com/onenative/bark/screens/ArchiveSettingCellViewModel.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## CryptoSettingViewModel  _(from `app/src/main/java/com/onenative/bark/screens/CryptoSettingViewModel.kt`)_

Generated: `CryptoSettingViewModel.swift`

- **[Medium]** CryptoSettingViewModel: ViewModel → ObservableObject — `CryptoSettingViewModel` (from app/src/main/java/com/onenative/bark/screens/CryptoSettingViewModel.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## HomeViewModel  _(from `app/src/main/java/com/onenative/bark/screens/HomeViewModel.kt`)_

Generated: `HomeViewModel.swift`

- **[Low]** HomeViewModel: ViewModel → ObservableObject — `HomeViewModel` (from app/src/main/java/com/onenative/bark/screens/HomeViewModel.kt) was translated except: `sendTestPush()` (the call `callbackFlow(…)` isn't a function of this ViewModel, a dependency method, a project type or a supported stdlib function); `makeTestRequest()` (an assignment to a property of another object). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## MessageListViewModel  _(from `app/src/main/java/com/onenative/bark/screens/MessageListViewModel.kt`)_

Generated: `MessageListViewModel.swift`

- **[Low]** MessageListViewModel: ViewModel → ObservableObject — `MessageListViewModel` (from app/src/main/java/com/onenative/bark/screens/MessageListViewModel.kt) was translated except: `type (initial value)` (the block that computed its initial value (``return@run``) was not translated: it starts as `MessageListType.list`). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## MessageSettingsViewModel  _(from `app/src/main/java/com/onenative/bark/screens/MessageSettingsViewModel.kt`)_

Generated: `MessageSettingsViewModel.swift`

- **[Medium]** MessageSettingsViewModel: ViewModel → ObservableObject — `MessageSettingsViewModel` (from app/src/main/java/com/onenative/bark/screens/MessageSettingsViewModel.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## MutableTextCellViewModel  _(from `app/src/main/java/com/onenative/bark/screens/MutableTextCellViewModel.kt`)_

Generated: `MutableTextCellViewModel.swift`

- **[Medium]** MutableTextCellViewModel: ViewModel → ObservableObject — `MutableTextCellViewModel` (from app/src/main/java/com/onenative/bark/screens/MutableTextCellViewModel.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## NewServerViewModel  _(from `app/src/main/java/com/onenative/bark/screens/NewServerViewModel.kt`)_

Generated: `NewServerViewModel.swift`

- **[Medium]** NewServerViewModel: ViewModel → ObservableObject — `NewServerViewModel` (from app/src/main/java/com/onenative/bark/screens/NewServerViewModel.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## SectionViewModel  _(from `app/src/main/java/com/onenative/bark/screens/SectionViewModeliPad.kt`)_

Generated: `SectionViewModel.swift`

- **[Medium]** SectionViewModel: ViewModel → ObservableObject — `SectionViewModel` (from app/src/main/java/com/onenative/bark/screens/SectionViewModeliPad.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## ServerListTableViewCellViewModel  _(from `app/src/main/java/com/onenative/bark/screens/ServerListTableViewCellViewModel.kt`)_

Generated: `ServerListTableViewCellViewModel.swift`

- **[Medium]** ServerListTableViewCellViewModel: ViewModel → ObservableObject — `ServerListTableViewCellViewModel` (from app/src/main/java/com/onenative/bark/screens/ServerListTableViewCellViewModel.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## ServerListViewModel  _(from `app/src/main/java/com/onenative/bark/screens/ServerListViewModel.kt`)_

Generated: `ServerListViewModel.swift`

- **[Medium]** ServerListViewModel: ViewModel → ObservableObject — `ServerListViewModel` (from app/src/main/java/com/onenative/bark/screens/ServerListViewModel.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## SoundCellViewModel  _(from `app/src/main/java/com/onenative/bark/screens/SoundCellViewModel.kt`)_

Generated: `SoundCellViewModel.swift`

- **[Medium]** SoundCellViewModel: ViewModel → ObservableObject — `SoundCellViewModel` (from app/src/main/java/com/onenative/bark/screens/SoundCellViewModel.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## SoundsViewModel  _(from `app/src/main/java/com/onenative/bark/screens/SoundsViewModel.kt`)_

Generated: `SoundsViewModel.swift`

- **[Medium]** SoundsViewModel: ViewModel → ObservableObject — `SoundsViewModel` (from app/src/main/java/com/onenative/bark/screens/SoundsViewModel.kt) was translated statement by statement: state → `@Published`, `viewModelScope.launch` → a tracked `Task`, `suspend` → `async`. Verify behavior, and implement the dependency protocols and `AppDependencies` (Hilt/Koin wiring isn't translated). The class needs Xcode 14.3+ (Swift 5.8: implicit self after `guard let self`).

## ViewModelTypes  _(from ``)_

Generated: `ViewModelTypes.swift`

- **[Medium]** CryptoSettingFields: data class → struct — `CryptoSettingFields` (from app/src/main/java/com/onenative/bark/screens/Algorithm.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** SectionItem: data class → struct — `SectionItem` (from app/src/main/java/com/onenative/bark/screens/SectionViewModeliPad.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** SectionModel: data class → struct — `SectionModel` (from app/src/main/java/com/onenative/bark/support/Rx.kt) was declared as a Swift struct with its stored properties.

## Algorithm  _(from `app/src/main/java/com/onenative/bark/screens/Algorithm.kt`)_

Generated: `Algorithm.swift`

- **[Medium]** Algorithm: enum class → enum — `Algorithm` (from app/src/main/java/com/onenative/bark/screens/Algorithm.kt) was declared as a Swift enum with its cases and the raw type String.
- **[Medium]** AESCryptoModel: data class → struct — `AESCryptoModel` (from app/src/main/java/com/onenative/bark/screens/Algorithm.kt) was declared as a Swift struct; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## BarkNavigationController  _(from `app/src/main/java/com/onenative/bark/screens/BarkNavigationController.kt`)_

Generated: `BarkNavigationController.swift`

- **[Medium]** TabPage: enum class → enum — `TabPage` (from app/src/main/java/com/onenative/bark/screens/BarkNavigationController.kt) was declared as a Swift enum with its cases and the raw type Int.
- **[Low]** BarkNavigationController: class not written — The class `BarkNavigationController` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).

## BarkSettings  _(from `app/src/main/java/com/onenative/bark/screens/BarkSettings.kt`)_

Generated: `BarkSettings.swift`

- **[Medium]** BarkSettingKey: enum class → enum — `BarkSettingKey` (from app/src/main/java/com/onenative/bark/screens/BarkSettings.kt) was declared as a Swift enum with its cases and the raw type String.

## BKColor  _(from `app/src/main/java/com/onenative/bark/screens/BKColor.kt`)_

Generated: `BKColor.swift`

- **[Medium]** grey: enum class → enum — `grey` (from app/src/main/java/com/onenative/bark/screens/BKColor.kt) was declared as a Swift enum with its cases.
- **[Medium]** blue: enum class → enum — `blue` (from app/src/main/java/com/onenative/bark/screens/BKColor.kt) was declared as a Swift enum with its cases.
- **[Medium]** lightBlue: enum class → enum — `lightBlue` (from app/src/main/java/com/onenative/bark/screens/BKColor.kt) was declared as a Swift enum with its cases.
- **[Medium]** background: enum class → enum — `background` (from app/src/main/java/com/onenative/bark/screens/BKColor.kt) was declared as a Swift enum with its cases.
- **[Medium]** home: enum class → enum — `home` (from app/src/main/java/com/onenative/bark/screens/BKColor.kt) was declared as a Swift enum with its cases.

## CryptoSettingViewModel  _(from `app/src/main/java/com/onenative/bark/screens/CryptoSettingViewModel.kt`)_

Generated: `CryptoSettingViewModelModels.swift`

- **[Medium]** InitialTuple: data class → struct — `InitialTuple` (from app/src/main/java/com/onenative/bark/screens/CryptoSettingViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Input: data class → struct — `Input` (from app/src/main/java/com/onenative/bark/screens/CryptoSettingViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app/src/main/java/com/onenative/bark/screens/CryptoSettingViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Dependencies: data class → struct — `Dependencies` (from app/src/main/java/com/onenative/bark/screens/CryptoSettingViewModel.kt) was declared as a Swift struct with its stored properties.

## HomePermissionCard  _(from `app/src/main/java/com/onenative/bark/screens/HomePermissionCard.kt`)_

Generated: `HomePermissionCard.swift`

- **[Medium]** PermissionCardType: enum class → enum — `PermissionCardType` (from app/src/main/java/com/onenative/bark/screens/HomePermissionCard.kt) was declared as a Swift enum with its cases.

## HomeViewControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/HomeViewControllerScreen.kt`)_

Generated: `HomeViewControllerScreen.swift`

- **[Medium]** MenuItemsItem: data class → struct — `MenuItemsItem` (from app/src/main/java/com/onenative/bark/screens/HomeViewControllerScreen.kt) was declared as a Swift struct with its stored properties.

## HomeViewModel  _(from `app/src/main/java/com/onenative/bark/screens/HomeViewModel.kt`)_

Generated: `HomeViewModelModels.swift`

- **[Medium]** Input: data class → struct — `Input` (from app/src/main/java/com/onenative/bark/screens/HomeViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app/src/main/java/com/onenative/bark/screens/HomeViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** ExampleType: enum class → enum — `ExampleType` (from app/src/main/java/com/onenative/bark/screens/HomeViewModel.kt) was declared as a Swift enum with its cases and the raw type Int.
- **[Medium]** ExampleParams: enum class → enum — `ExampleParams` (from app/src/main/java/com/onenative/bark/screens/HomeViewModel.kt) was declared as a Swift enum with its cases.

## MarkdownParser  _(from `app/src/main/java/com/onenative/bark/screens/MarkdownParser.kt`)_

Generated: `MarkdownParser.swift`

- **[Medium]** AttributedStringWalker: data class → struct — `AttributedStringWalker` (from app/src/main/java/com/onenative/bark/screens/MarkdownParser.kt) was declared as a Swift struct; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to MarkupWalker weren't carried over — reverse interface translation isn't attempted by this pass; `type` wasn't carried over — a stored property declared outside the primary constructor isn't attempted by this pass; a companion object, init block, or nested type wasn't carried over.
- **[Medium]** Configuration: data class → struct — `Configuration` (from app/src/main/java/com/onenative/bark/screens/MarkdownParser.kt) was declared as a Swift struct with its stored properties. Also: `clear` wasn't carried over — a member with no type annotation isn't a recognized shape.
- **[Medium]** ListStackTuple: data class → struct — `ListStackTuple` (from app/src/main/java/com/onenative/bark/screens/MarkdownParser.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** ListType: enum class → enum — `ListType` (from app/src/main/java/com/onenative/bark/screens/MarkdownParser.kt) was declared as a Swift enum with its cases.

## Message  _(from `app/src/main/java/com/onenative/bark/screens/Message.kt`)_

Generated: `Message.swift`

- **[Medium]** BodyType: enum class → enum — `BodyType` (from app/src/main/java/com/onenative/bark/screens/Message.kt) was declared as a Swift enum with its cases and the raw type String.

## MessageDeleteTimeRange  _(from `app/src/main/java/com/onenative/bark/screens/MessageDeleteTimeRange.kt`)_

Generated: `MessageDeleteTimeRange.swift`

- **[Medium]** MessageDeleteTimeRange: enum class → enum — `MessageDeleteTimeRange` (from app/src/main/java/com/onenative/bark/screens/MessageDeleteTimeRange.kt) was declared as a Swift enum with its cases.

## MessageDeletionCoordinator  _(from `app/src/main/java/com/onenative/bark/screens/MessageDeletionCoordinator.kt`)_

Generated: `MessageDeletionCoordinator.swift`

- **[Medium]** MessageDeletionCoordinator: enum class → enum — `MessageDeletionCoordinator` (from app/src/main/java/com/onenative/bark/screens/MessageDeletionCoordinator.kt) was declared as a Swift enum with its cases.

## MessageItemModel  _(from `app/src/main/java/com/onenative/bark/screens/MessageItemModel.kt`)_

Generated: `MessageItemModel.swift`

- **[Medium]** MessageListCellDateStyle: enum class → enum — `MessageListCellDateStyle` (from app/src/main/java/com/onenative/bark/screens/MessageItemModel.kt) was declared as a Swift enum with its cases.

## MessageListViewModel  _(from `app/src/main/java/com/onenative/bark/screens/MessageListViewModel.kt`)_

Generated: `MessageListViewModelModels.swift`

- **[Medium]** Input: data class → struct — `Input` (from app/src/main/java/com/onenative/bark/screens/MessageListViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app/src/main/java/com/onenative/bark/screens/MessageListViewModel.kt) was declared as a Swift struct with its stored properties.

## MessageSection  _(from `app/src/main/java/com/onenative/bark/screens/MessageSection.kt`)_

Generated: `MessageSection.swift`

- **[Medium]** MessageSection: data class → struct — `MessageSection` (from app/src/main/java/com/onenative/bark/screens/MessageSection.kt) was declared as a Swift struct with its stored properties.

## MessageSettingsViewModel  _(from `app/src/main/java/com/onenative/bark/screens/MessageSettingsViewModel.kt`)_

Generated: `MessageSettingsViewModelModels.swift`

- **[Medium]** MessageSettingSection: data class → struct — `MessageSettingSection` (from app/src/main/java/com/onenative/bark/screens/MessageSettingsViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Input: data class → struct — `Input` (from app/src/main/java/com/onenative/bark/screens/MessageSettingsViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app/src/main/java/com/onenative/bark/screens/MessageSettingsViewModel.kt) was declared as a Swift struct with its stored properties.

## MJRefreshRx  _(from `app/src/main/java/com/onenative/bark/screens/MJRefreshRx.kt`)_

Generated: `MJRefreshRx.swift`

- **[Medium]** MJRefreshAction: enum class → enum — `MJRefreshAction` (from app/src/main/java/com/onenative/bark/screens/MJRefreshRx.kt) was declared as a Swift enum with its cases.

## NewServerViewModel  _(from `app/src/main/java/com/onenative/bark/screens/NewServerViewModel.kt`)_

Generated: `NewServerViewModelModels.swift`

- **[Medium]** Input: data class → struct — `Input` (from app/src/main/java/com/onenative/bark/screens/NewServerViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app/src/main/java/com/onenative/bark/screens/NewServerViewModel.kt) was declared as a Swift struct with its stored properties.

## PushQRCodeViewControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/PushQRCodeViewControllerScreen.kt`)_

Generated: `PushQRCodeViewControllerScreen.swift`

- **[Medium]** Content: enum class → enum — `Content` (from app/src/main/java/com/onenative/bark/screens/PushQRCodeViewControllerScreen.kt) was declared as a Swift enum with its cases and the raw type Int.

## PushResponse  _(from `app/src/main/java/com/onenative/bark/screens/PushResponse.kt`)_

Generated: `PushResponse.swift`

- **[Medium]** PushResponse: data class → struct — `PushResponse` (from app/src/main/java/com/onenative/bark/screens/PushResponse.kt) was declared as a Swift struct with its stored properties.

## QRCodeGenerator  _(from `app/src/main/java/com/onenative/bark/screens/QRCodeGenerator.kt`)_

Generated: `QRCodeGenerator.swift`

- **[Medium]** QRCodeGenerator: enum class → enum — `QRCodeGenerator` (from app/src/main/java/com/onenative/bark/screens/QRCodeGenerator.kt) was declared as a Swift enum with its cases.

## SectionViewModeliPad  _(from `app/src/main/java/com/onenative/bark/screens/SectionViewModeliPad.kt`)_

Generated: `SectionViewModeliPad.swift`

- **[Medium]** Input: data class → struct — `Input` (from app/src/main/java/com/onenative/bark/screens/SectionViewModeliPad.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app/src/main/java/com/onenative/bark/screens/SectionViewModeliPad.kt) was declared as a Swift struct with its stored properties.

## ServerListViewModel  _(from `app/src/main/java/com/onenative/bark/screens/ServerListViewModel.kt`)_

Generated: `ServerListViewModelModels.swift`

- **[Medium]** Input: data class → struct — `Input` (from app/src/main/java/com/onenative/bark/screens/ServerListViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app/src/main/java/com/onenative/bark/screens/ServerListViewModel.kt) was declared as a Swift struct with its stored properties.

## ServerManager  _(from `app/src/main/java/com/onenative/bark/screens/ServerManager.kt`)_

Generated: `ServerManager.swift`

- **[Medium]** CodingKeys: enum class → enum — `CodingKeys` (from app/src/main/java/com/onenative/bark/screens/ServerManager.kt) was declared as a Swift enum with its cases and the raw type String.

## SoundsViewModel  _(from `app/src/main/java/com/onenative/bark/screens/SoundsViewModel.kt`)_

Generated: `SoundsViewModelModels.swift`

- **[Medium]** Input: data class → struct — `Input` (from app/src/main/java/com/onenative/bark/screens/SoundsViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app/src/main/java/com/onenative/bark/screens/SoundsViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Dependencies: data class → struct — `Dependencies` (from app/src/main/java/com/onenative/bark/screens/SoundsViewModel.kt) was declared as a Swift struct with its stored properties.

## UINavigationItemExtension  _(from `app/src/main/java/com/onenative/bark/screens/UINavigationItemExtension.kt`)_

Generated: `UINavigationItemExtension.swift`

- **[Medium]** UINavigationItemPosition: enum class → enum — `UINavigationItemPosition` (from app/src/main/java/com/onenative/bark/screens/UINavigationItemExtension.kt) was declared as a Swift enum with its cases.

## WatchSyncProtocol  _(from `app/src/main/java/com/onenative/bark/screens/WatchSyncProtocol.kt`)_

Generated: `WatchSyncProtocol.swift`

- **[Medium]** WatchSyncRequest: enum class → enum — `WatchSyncRequest` (from app/src/main/java/com/onenative/bark/screens/WatchSyncProtocol.kt) was declared as a Swift enum with its cases and the raw type String.
- **[Medium]** WatchSyncAction: enum class → enum — `WatchSyncAction` (from app/src/main/java/com/onenative/bark/screens/WatchSyncProtocol.kt) was declared as a Swift enum with its cases and the raw type String.

## WidgetHistoryModels  _(from `app/src/main/java/com/onenative/bark/screens/WidgetHistoryModels.kt`)_

Generated: `WidgetHistoryModels.swift`

- **[Medium]** WidgetHistoryConstants: enum class → enum — `WidgetHistoryConstants` (from app/src/main/java/com/onenative/bark/screens/WidgetHistoryModels.kt) was declared as a Swift enum with its cases.
- **[Medium]** WidgetHistoryMessage: data class → struct — `WidgetHistoryMessage` (from app/src/main/java/com/onenative/bark/screens/WidgetHistoryModels.kt) was declared as a Swift struct; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** WidgetHistorySnapshot: data class → struct — `WidgetHistorySnapshot` (from app/src/main/java/com/onenative/bark/screens/WidgetHistoryModels.kt) was declared as a Swift struct; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## ArchiveSettingRelay  _(from `app/src/main/java/com/onenative/bark/screens/ArchiveSettingRelay.kt`)_

Generated: `ArchiveSettingRelayClasses.swift`

- **[Low]** ArchiveSettingRelay: class → class — `ArchiveSettingRelay` (from app/src/main/java/com/onenative/bark/screens/ArchiveSettingRelay.kt) was declared in Swift because the generated Swift refers to it. Also: a companion object, init block or nested type wasn't carried over.

## BKColor  _(from `app/src/main/java/com/onenative/bark/screens/BKColor.kt`)_

Generated: `BKColorClasses.swift`

- **[Low]** BKColor: class → class — `BKColor` (from app/src/main/java/com/onenative/bark/screens/BKColor.kt) was declared in Swift because the generated Swift refers to it. Also: `white` wasn't carried over — its type is neither written nor a literal; `black` wasn't carried over — its type is neither written nor a literal.

## MessageSettingsViewControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/MessageSettingsViewControllerScreen.kt`)_

Generated: `MessageSettingsViewControllerScreenClasses.swift`

- **[Medium]** BackupOrRestoreActionEnum: sealed class → enum — `BackupOrRestoreActionEnum` (from app/src/main/java/com/onenative/bark/screens/MessageSettingsViewControllerScreen.kt) was declared in Swift because the generated Swift refers to it.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** context property — Local value `val context = androidx.compose.ui.platform.LocalContext.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `context` are at least declared; replace its type and add the real logic manually.
- **[Low]** version property — Local value `val version = try { context.packageManager.getPackageInfo(context.packageName, 0).let { "${it.versionName} (${it.longVersionCode})" } } catch (e: Exception) { "" }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `version` are at least declared; replace its type and add the real logic manually.
- **[Medium]** VStack argument horizontalAlignment — Not converted: the Compose argument `horizontalAlignment` of `VStack` has no SwiftUI spelling (its value `androidx.compose.ui.Alignment.CenterHorizontally` is not one of the alignments with a SwiftUI counterpart), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Text argument textAlign — Not converted: the Compose argument `textAlign` of `Text` has no SwiftUI spelling (SwiftUI's Text takes only its content as an argument; styling is a modifier), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Text argument textDecoration — Not converted: the Compose argument `textDecoration` of `Text` has no SwiftUI spelling (SwiftUI's Text takes only its content as an argument; styling is a modifier), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Text argument textDecoration — Not converted: the Compose argument `textDecoration` of `Text` has no SwiftUI spelling (SwiftUI's Text takes only its content as an argument; styling is a modifier), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Low]** MutableTextCellRow view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Low]** ArchiveSettingCellRow view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Low]** MutableTextCellRow view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height((height).dp) was translated to SwiftUI's .frame(height: (height)) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Low]** Parser note — `when (item) { ... }` was written as an if / else if chain — verify each branch's condition.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Low]** checked property — Local delegate `val checked by item.on.asDriver().collectAsState(item.on.value)` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `checked` are at least declared; replace its type and add the real delegate logic manually.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Switch -> Toggle — Compose's Switch has no built-in label, so an empty placeholder title was used here — fill in real text. The binding was taken from the `checked` argument; verify `onCheckedChange` only flipped that same value (OneNative didn't re-parse its body).
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.

## BarkApi  _(from `app/src/main/java/com/onenative/bark/screens/BarkApi.kt`)_

Generated: `BarkApiClasses.swift`

- **[Medium]** BarkApi: sealed class → enum — `BarkApi` (from app/src/main/java/com/onenative/bark/screens/BarkApi.kt) was declared in Swift because the generated Swift refers to it.

## Client  _(from `app/src/main/java/com/onenative/bark/screens/Client.kt`)_

Generated: `ClientClasses.swift`

- **[Low]** Client: class → class — `Client` (from app/src/main/java/com/onenative/bark/screens/Client.kt) was declared in Swift because the generated Swift refers to it; these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: func openUrl(_ url: URL) (an `if` used as a value with no `else`). Also: a companion object, init block or nested type wasn't carried over.

## CodeHighlighter  _(from `app/src/main/java/com/onenative/bark/screens/CodeHighlighter.kt`)_

Generated: `CodeHighlighterClasses.swift`

- **[Medium]** CodeHighlighter: object → enum of static members — `CodeHighlighter` (from app/src/main/java/com/onenative/bark/screens/CodeHighlighter.kt) was declared in Swift because the generated Swift refers to it.

## CryptoSettingRelay  _(from `app/src/main/java/com/onenative/bark/screens/CryptoSettingRelay.kt`)_

Generated: `CryptoSettingRelayClasses.swift`

- **[Low]** CryptoSettingRelay: class → class — `CryptoSettingRelay` (from app/src/main/java/com/onenative/bark/screens/CryptoSettingRelay.kt) was declared in Swift because the generated Swift refers to it. Also: a companion object, init block or nested type wasn't carried over.

## MarkdownParser  _(from `app/src/main/java/com/onenative/bark/screens/MarkdownParser.kt`)_

Generated: `MarkdownParserClasses.swift`

- **[Medium]** MarkdownParser: class → class — `MarkdownParser` (from app/src/main/java/com/onenative/bark/screens/MarkdownParser.kt) was declared in Swift because the generated Swift refers to it.

## Message  _(from `app/src/main/java/com/onenative/bark/screens/Message.kt`)_

Generated: `MessageClasses.swift`

- **[Medium]** Message: class → class — `Message` (from app/src/main/java/com/onenative/bark/screens/Message.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** Message: top-level function → func — `Message` (from app/src/main/java/com/onenative/bark/screens/Message.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.

## MessageImageCleaner  _(from `app/src/main/java/com/onenative/bark/screens/MessageImageCleaner.kt`)_

Generated: `MessageImageCleanerClasses.swift`

- **[Medium]** MessageImageCleaner: class → class — `MessageImageCleaner` (from app/src/main/java/com/onenative/bark/screens/MessageImageCleaner.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** coroutines in actions -> Task / try? await — The Kotlin coroutine forms of the actions were written as Swift concurrency: a `rememberCoroutineScope()`'s `launch { … }` is `Task { … }`, `tryOrNull { x }` is `try? await x`, `runCatching { x }` is `try? x`, `delay(ms)` is `Task.sleep(nanoseconds:)`, and a view model's suspending function is called with `await`. A `Task` started from a view is not cancelled when the view goes away, as the Compose scope's coroutines were.

## MessageItemModel  _(from `app/src/main/java/com/onenative/bark/screens/MessageItemModel.kt`)_

Generated: `MessageItemModelClasses.swift`

- **[Low]** MessageItemModel: init { } — The Kotlin `init { }` block of `MessageItemModel` was not translated (the type `NSMutableAttributedString` isn't a primitive, collection or type declared in the project); the Swift `init` does not run it.
- **[Low]** MessageItemModel: class → class — `MessageItemModel` (from app/src/main/java/com/onenative/bark/screens/MessageItemModel.kt) was declared in Swift because the generated Swift refers to it. Also: a companion object, init block or nested type wasn't carried over.

## MessageSettingsViewModel  _(from `app/src/main/java/com/onenative/bark/screens/MessageSettingsViewModel.kt`)_

Generated: `MessageSettingsViewModelClasses.swift`

- **[Medium]** MessageSettingItem: sealed class → enum — `MessageSettingItem` (from app/src/main/java/com/onenative/bark/screens/MessageSettingsViewModel.kt) was declared in Swift because the generated Swift refers to it.

## PushQRCodeViewControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/PushQRCodeViewControllerScreen.kt`)_

Generated: `PushQRCodeViewControllerScreenClasses.swift`

- **[Medium]** PushQRCodeViewController: class → class — `PushQRCodeViewController` (from app/src/main/java/com/onenative/bark/screens/PushQRCodeViewControllerScreen.kt) was declared in Swift because the generated Swift refers to it.

## ServerManager  _(from `app/src/main/java/com/onenative/bark/screens/ServerManager.kt`)_

Generated: `ServerManagerClasses.swift`

- **[Medium]** Server: class → class — `Server` (from app/src/main/java/com/onenative/bark/screens/ServerManager.kt) was declared in Swift because the generated Swift refers to it.
- **[Low]** ServerManager: class → class — `ServerManager` (from app/src/main/java/com/onenative/bark/screens/ServerManager.kt) was declared in Swift because the generated Swift refers to it. Also: a companion object, init block or nested type wasn't carried over.
- **[Medium]** defaultServer: top-level val → let — `defaultServer` (from app/src/main/java/com/onenative/bark/screens/ServerManager.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** coroutines in actions -> Task / try? await — The Kotlin coroutine forms of the actions were written as Swift concurrency: a `rememberCoroutineScope()`'s `launch { … }` is `Task { … }`, `tryOrNull { x }` is `try? await x`, `runCatching { x }` is `try? x`, `delay(ms)` is `Task.sleep(nanoseconds:)`, and a view model's suspending function is called with `await`. A `Task` started from a view is not cancelled when the view goes away, as the Compose scope's coroutines were.

## ServerListViewController  _(from `app/src/main/java/com/onenative/bark/screens/ServerListViewController.kt`)_

Generated: `ServerListViewControllerClasses.swift`

- **[Medium]** ServerActionType: sealed class → enum — `ServerActionType` (from app/src/main/java/com/onenative/bark/screens/ServerListViewController.kt) was declared in Swift because the generated Swift refers to it.

## SoundsViewModel  _(from `app/src/main/java/com/onenative/bark/screens/SoundsViewModel.kt`)_

Generated: `SoundsViewModelClasses.swift`

- **[Medium]** SoundFileStorage: class → class — `SoundFileStorage` (from app/src/main/java/com/onenative/bark/screens/SoundsViewModel.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** SoundFileStorageProtocol: class → class — `SoundFileStorageProtocol` (from app/src/main/java/com/onenative/bark/screens/SoundsViewModel.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** coroutines in actions -> Task / try? await — The Kotlin coroutine forms of the actions were written as Swift concurrency: a `rememberCoroutineScope()`'s `launch { … }` is `Task { … }`, `tryOrNull { x }` is `try? await x`, `runCatching { x }` is `try? x`, `delay(ms)` is `Task.sleep(nanoseconds:)`, and a view model's suspending function is called with `await`. A `Task` started from a view is not cancelled when the view goes away, as the Compose scope's coroutines were.

## HUD  _(from `app/src/main/java/com/onenative/bark/screens/HUD.kt`)_

Generated: `HUDClasses.swift`

- **[Medium]** HUDError: top-level function → func — `HUDError` (from app/src/main/java/com/onenative/bark/screens/HUD.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.
- **[Medium]** HUDSuccess: top-level function → func — `HUDSuccess` (from app/src/main/java/com/onenative/bark/screens/HUD.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.
- **[Medium]** ProgressHUD: class → class — `ProgressHUD` (from app/src/main/java/com/onenative/bark/screens/HUD.kt) was declared in Swift because the generated Swift refers to it.
- **[Low]** BarkProgressHUD: class not written — The class `BarkProgressHUD` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).

## CryptoSettingViewModel  _(from `app/src/main/java/com/onenative/bark/screens/CryptoSettingViewModel.kt`)_

Generated: `CryptoSettingViewModelClasses.swift`

- **[Medium]** randomIv: top-level function → func — `randomIv` (from app/src/main/java/com/onenative/bark/screens/CryptoSettingViewModel.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.

## SectionViewController_iPadScreen  _(from `app/src/main/java/com/onenative/bark/screens/SectionViewController_iPadScreen.kt`)_

Generated: `SectionViewControlleriPadScreenClasses.swift`

- **[Low]** Parser note — `when (item) {
        else -> Text(item.toString(), modifier = Modifier.fillMaxW…` was not translated — pattern matching has no direct SwiftUI/Compose equivalent; rewrite manually (e.g. as an if/else chain).

## ServerListViewControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/ServerListViewControllerScreen.kt`)_

Generated: `ServerListViewControllerScreenClasses.swift`

- **[Low]** ServerListTableViewCellRow view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Low]** Parser note — `when (item) { ... }` was written as an if / else if chain — verify each branch's condition.
- **[Medium]** Image view — Asset references (systemName / painterResource) are not portable across platforms — verify the image resource manually.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(30.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyMedium was mapped to .font(.callout) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height(1.dp) was translated to SwiftUI's .frame(height: 1) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodySmall was mapped to .font(.footnote) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .border modifier — Compose's Modifier.border(width, color) was translated to SwiftUI's .border(color, width:) — note the two platforms take these in the OPPOSITE argument order. Its shape argument (`androidx.compose.foundation.shape.RoundedCornerShape(percent = 50)`) isn't a plain single-value RoundedCornerShape — OneNative only resolves that form to a rounded-rectangle overlay — dropped; only a plain rectangular border was translated.
- **[Medium]** .clip modifier declined — Declined (no iOS form): `clip` (`.clip(androidx.compose.foundation.shape.RoundedCornerShape(percent = 50))`) is a Compose modifier with no SwiftUI form: it is a comment where it stood in the modifier chain, and the view is drawn without it.
- **[Low]** Parser note — Local declaration `val (iconAlpha, iconImage) = when (state) {
            true -> 1f to R.drawable.online
            false -> 1f to R.drawable.offline
            else -> 0.3f to R.drawable.online
        }` was not translated — destructuring declarations aren't modeled.

## SoundsViewControllerScreen  _(from `app/src/main/java/com/onenative/bark/screens/SoundsViewControllerScreen.kt`)_

Generated: `SoundsViewControllerScreenClasses.swift`

- **[Medium]** HStack argument verticalAlignment — Not converted: the Compose argument `verticalAlignment` of `HStack` has no SwiftUI spelling (its value `androidx.compose.ui.Alignment.CenterVertically` is not one of the alignments with a SwiftUI counterpart), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Low]** SoundCellRow view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Low]** Parser note — `when (item) { ... }` was written as an if / else if chain — verify each branch's condition.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** text property — Local value `val text = androidx.compose.ui.text.buildAnnotatedString {
        append(full)
        if (start >= 0 && highlight.isNotEmpty()) addStyle(androidx.compose.ui.text.SpanStyle(color = MaterialTheme.colorScheme.primary), start, start + highlight.length)
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `text` are at least declared; replace its type and add the real logic manually.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** Parser note — `tableViewSectionFooter` builds Compose's rich text (AnnotatedString, SpanStyle, ParagraphStyle), which is not converted: it shows nothing.
- **[Medium]** HStack argument verticalAlignment — Not converted: the Compose argument `verticalAlignment` of `HStack` has no SwiftUI spelling (its value `androidx.compose.ui.Alignment.CenterVertically` is not one of the alignments with a SwiftUI counterpart), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyMedium was mapped to .font(.callout) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodySmall was mapped to .font(.footnote) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity, alignment: .leading) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.

## SharedDefines  _(from `app/src/main/java/com/onenative/bark/screens/SharedDefines.kt`)_

Generated: `SharedDefinesClasses.swift`

- **[Medium]** kBarkRemoteSoundPrefix: top-level val → let — `kBarkRemoteSoundPrefix` (from app/src/main/java/com/onenative/bark/screens/SharedDefines.kt) was declared in Swift because the generated Swift refers to it.
- **[Medium]** kBarkSoundPrefix: top-level val → let — `kBarkSoundPrefix` (from app/src/main/java/com/onenative/bark/screens/SharedDefines.kt) was declared in Swift because the generated Swift refers to it.

## ErrorExtension  _(from `app/src/main/java/com/onenative/bark/screens/ErrorExtension.kt`)_

Generated: `ErrorExtensionClasses.swift`

- **[Low]** ApiError: sealed class → enum — `ApiError` (from app/src/main/java/com/onenative/bark/screens/ErrorExtension.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Exception weren't carried over.

## ArchiveSettingManager  _(from `app/src/main/java/com/onenative/bark/screens/ArchiveSettingManager.kt`)_

Generated: `ArchiveSettingManagerClasses.swift`

- **[Low]** ArchiveSettingManager: class → class — `ArchiveSettingManager` (from app/src/main/java/com/onenative/bark/screens/ArchiveSettingManager.kt) was declared in Swift because the generated Swift refers to it. Also: a companion object, init block or nested type wasn't carried over.

## BarkNavigationController  _(from `app/src/main/java/com/onenative/bark/screens/BarkNavigationController.kt`)_

Generated: `BarkNavigationControllerClasses.swift`

- **[Medium]** BarkSnackbarController: class → class — `BarkSnackbarController` (from app/src/main/java/com/onenative/bark/screens/BarkNavigationController.kt) was declared in Swift because the generated Swift refers to it.
- **[Low]** StateRestoringTabBarContr: init { } — The Kotlin `init { }` block of `StateRestoringTabBarContr` was not translated (`launchIn` used as a value); the Swift `init` does not run it.
- **[Low]** StateRestoringTabBarContr: class → class — `StateRestoringTabBarContr` (from app/src/main/java/com/onenative/bark/screens/BarkNavigationController.kt) was declared in Swift because the generated Swift refers to it. Also: a companion object, init block or nested type wasn't carried over.

## CryptoSettingManager  _(from `app/src/main/java/com/onenative/bark/screens/CryptoSettingManager.kt`)_

Generated: `CryptoSettingManagerClasses.swift`

- **[Low]** CryptoSettingManager: class → class — `CryptoSettingManager` (from app/src/main/java/com/onenative/bark/screens/CryptoSettingManager.kt) was declared in Swift because the generated Swift refers to it. Also: a companion object, init block or nested type wasn't carried over.
- **[Medium]** coroutines in actions -> Task / try? await — The Kotlin coroutine forms of the actions were written as Swift concurrency: a `rememberCoroutineScope()`'s `launch { … }` is `Task { … }`, `tryOrNull { x }` is `try? await x`, `runCatching { x }` is `try? x`, `delay(ms)` is `Task.sleep(nanoseconds:)`, and a view model's suspending function is called with `await`. A `Task` started from a view is not cancelled when the view goes away, as the Compose scope's coroutines were.

## Defines  _(from `app/src/main/java/com/onenative/bark/screens/Defines.kt`)_

Generated: `DefinesClasses.swift`

- **[Medium]** dispatch_sync_safely_main_queue: top-level function → func — `dispatch_sync_safely_main_queue` (from app/src/main/java/com/onenative/bark/screens/Defines.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.

## BarkSettings  _(from `app/src/main/java/com/onenative/bark/screens/BarkSettings.kt`)_

Generated: `BarkSettingsClasses.swift`

- **[Medium]** Settings: top-level val → let — `Settings` (from app/src/main/java/com/onenative/bark/screens/BarkSettings.kt) was declared in Swift because the generated Swift refers to it.
- **[Low]** BarkSettings: class → class — `BarkSettings` (from app/src/main/java/com/onenative/bark/screens/BarkSettings.kt) was declared in Swift because the generated Swift refers to it; these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: func get(_ key: String) -> String? (a JVM/Android-platform-qualified reference (e.g. `java.util.X`, `android.Y`) with no Swift equivalent); func getAs<T>(_ key: String) -> T? (a JVM/Android-platform-qualified reference (e.g. `java.util.X`, `android.Y`) with no Swift equivalent); func set(_ key: String, _ newValue: String?) (an expression body whose type Kotlin infers); func set<T>(_ key: String, _ newValue: T?) (an expression body whose type Kotlin infers); func get(_ key: BarkSettingKey) -> String? (a JVM/Android-platform-qualified reference (e.g. `java.util.X`, `android.Y`) with no Swift equivalent); func getAs<T>(_ key: BarkSettingKey) -> T? (a JVM/Android-platform-qualified reference (e.g. `java.util.X`, `android.Y`) with no Swift equivalent); func set(_ key: BarkSettingKey, _ newValue: String?) (an expression body whose type Kotlin infers); func set<T>(_ key: BarkSettingKey, _ newValue: T?) (an expression body whose type Kotlin infers). Also: `set` has an expression body with no declared type: it is written as returning nothing, with a stub body; `set` has an expression body with no declared type: it is written as returning nothing, with a stub body; `set` has an expression body with no declared type: it is written as returning nothing, with a stub body; `set` has an expression body with no declared type: it is written as returning nothing, with a stub body.

## BarkSFSafariViewController  _(from `app/src/main/java/com/onenative/bark/screens/BarkSFSafariViewController.kt`)_

Generated: `BarkSFSafariViewControllerNotWritten.swift`

- **[Low]** BarkSFSafariViewController: class not written — The class `BarkSFSafariViewController` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).

## BarkTabBarController  _(from `app/src/main/java/com/onenative/bark/screens/BarkTabBarController.kt`)_

Generated: `BarkTabBarControllerNotWritten.swift`

- **[Low]** BarkTabBarController: class not written — The class `BarkTabBarController` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).

## BarkTargetType  _(from `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt`)_

Generated: `BarkTargetTypeNotWritten.swift`

- **[Low]** ProviderCache: class not written — The class `ProviderCache` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).
- **[Low]** LogPlugin: class not written — The class `LogPlugin` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).

## BKDropDownCell  _(from `app/src/main/java/com/onenative/bark/screens/BKDropDownCell.kt`)_

Generated: `BKDropDownCellNotWritten.swift`

- **[Low]** BKDropDownCell: class not written — The class `BKDropDownCell` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).

## GroupMuteSettingManager  _(from `app/src/main/java/com/onenative/bark/screens/GroupMuteSettingManager.kt`)_

Generated: `GroupMuteSettingManagerNotWritten.swift`

- **[Low]** GroupMuteSettingManager: class not written — The class `GroupMuteSettingManager` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).

## OptionsProvider  _(from `app/src/main/java/com/onenative/bark/screens/OptionsProvider.kt`)_

Generated: `OptionsProviderNotWritten.swift`

- **[Low]** ServerAddressOptionsProvider: class not written — The class `ServerAddressOptionsProvider` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).
- **[Low]** SoundOptionsProvider: class not written — The class `SoundOptionsProvider` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).
- **[Low]** VolumeOptionsProvider: class not written — The class `VolumeOptionsProvider` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).

## ViewModelType  _(from `app/src/main/java/com/onenative/bark/screens/ViewModelType.kt`)_

Generated: `ViewModelTypeNotWritten.swift`

- **[Low]** ViewModel: class not written — The class `ViewModel` was not written in Swift: nothing the conversion wrote refers to it (what uses it is not converted either, or nothing does).

## CodeScanner  _(from ``)_

Generated: `CodeScanner.swift`

- **[Medium]** Google code scanner -> DataScannerViewController — Google's code scanner (`GmsBarcodeScanning.getClient(...).startScan()` with its listener chain) became `CodeScanner.scan(formats)` (CodeScanner.swift: `DataScannerViewController`, iOS 16+, which is this project's default deployment target, so there is no `@available` guard and no deployment-target change; the `AVCaptureMetadataOutput` fallback for iOS below 16 is not generated). Info.plist needs `NSCameraUsageDescription`: the iOS scanner needs camera access although the Android one did not, so the key was added with a PLACEHOLDER text when the project had none (reword it); the runtime asks for camera access itself. The result is one `ScanResult`: `code`, `isCancelled` or `isUnavailable` (no `DataScannerViewController` support, or camera access refused or restricted); cancel and unavailable are distinct. Formats map by a table (`.qr`, `.aztec`, `.code128`, `.code39`, `.code93`, `.codabar`, `.dataMatrix`, `.ean13`, `.ean8`, `.upcE`, `.pdf417`); `.codabar`, `.code93` and the other Vision spellings are not verified against Apple's pages. The first recognised barcode ends the scan (a tap is not needed). A failure listener that reads the exception, an options builder call other than `setBarcodeFormats` (`enableAutoZoom`, `allowManualInput`), UPC-A, ITF, and ML Kit with CameraX `ImageAnalysis` are not translated and are reported where they occur. A successful decode is on the verify list. Not compiled or run on a device.

## OneNativeComposeState  _(from ``)_

Generated: `OneNativeComposeState.swift`

- **[Low]** Compose state holders -> OneNativeComposeState.swift — The app keeps Compose's state holders (LazyListState, DrawerState, TopAppBarState, a top app bar's scroll behavior); OneNativeComposeState.swift gives them in Swift so the code that holds, passes and reads them keeps its shape. They only hold values: SwiftUI's List does not scroll to `firstVisibleItemIndex`, a drawer is not opened by `drawerState.open()`, and the navigation bar collapses on its own. Connect each one to its SwiftUI counterpart (ScrollViewReader, a presented sidebar, the toolbar) where the app relies on it.

## OneNativeTextField  _(from ``)_

Generated: `OneNativeTextField.swift`

- **[Medium]** TextFieldState -> OneNativeTextField.swift — The app uses Compose's state-based text field: OneNativeTextField.swift gives `TextFieldState` (`text`, `clearText()`), `TextFieldLineLimits`, `KeyboardOptions` / `ImeAction` (the keyboard's action key), `Icon` and `StateTextField`, the view the field is written as. The field is drawn as an outlined box; Material's exact look is not copied. Not run on a device.

## OneNativeMaterial  _(from ``)_

Generated: `OneNativeMaterial.swift`

- **[Medium]** MaterialTheme -> OneNativeMaterial.swift — The app reads Material 3's theme in code (`MaterialTheme.colorScheme`, `.typography`, `.shapes`) or uses `FilledIconButton`; OneNativeMaterial.swift gives them in Swift with the baseline Material 3 light colours, type scale and shapes. The app's own theme colours (its Theme.kt) are not read: replace the values there to match. Not run on a device.

## OneNativeRichText  _(from ``)_

Generated: `OneNativeRichText.swift`

- **[Medium]** AnnotatedString -> OneNativeRichText.swift — The app builds Compose's styled text; OneNativeRichText.swift gives `AnnotatedString` (the text and its spans by offset), `SpanStyle`, `FontStyle`, `TextDecoration`, `FontFamily` and `Text(annotatedString)`, shown as an `AttributedString`: bold, italic, monospace, underline, strike-through, colour and background are carried; font size and family of a span, links (`LinkAnnotation`) and `ParagraphStyle` are not. Not run on a device.

## KotlinExtensions  _(from ``)_

Generated: `KotlinExtensions.swift`

- **[Medium]** Collection extensions -> KotlinExtensions.swift — The project's extension functions on Kotlin collections (getOrNull) are methods of extensions of the Swift collections.

## OneNativeKotlinValues  _(from ``)_

Generated: `OneNativeKotlinValues.swift`

No review items — every construct used was a direct, unambiguous mapping.

## OneNativeAutoLayout  _(from ``)_

Generated: `OneNativeAutoLayout.swift`

- **[Medium]** AutoLayoutContainer -> OneNativeAutoLayout.swift — The screen's constraints are rules of `AutoLayoutContainer`, a SwiftUI layout that gives its children the frames UIKit's Auto Layout finds for them; its stacks are real `UIStackView`s there.

## OneNativeFonts  _(from ``)_

Generated: `OneNativeFonts.swift`

- **[Medium]** UIFont.bold() and italic() -> OneNativeFonts.swift — The app's own `bold()` and `italic()` of a `UIFont`: the font of the same size with that trait added.

## ProjectExtensions  _(from ``)_

Generated: `ProjectExtensions.swift`

- **[Low]** Extensions of project types -> ProjectExtensions.swift — The Kotlin extension properties and functions of BarkApi, Date, Object, String are written as Swift extensions because the generated Swift calls them. A body that could not be translated is a `fatalError` stub with its Kotlin as a comment.

## OneNativeKotlinStdlib  _(from ``)_

Generated: `OneNativeKotlinStdlib.swift`

- **[Medium]** Kotlin standard library -> OneNativeKotlinStdlib.swift — `filterNot`, `indexOfFirst`, `indexOfLast`, `takeIf`, `takeUnless`, `also` and `takeLast` are written as Swift extensions because the generated Swift calls them by their Kotlin names.

## OneNativeSettings  _(from ``)_

Generated: `OneNativeSettings.swift`

- **[Medium]** Settings (the keyed store) -> OneNativeSettings.swift — The shared code reads and writes a keyed store (`Settings[key]`, `Settings.getAs<T>(key)`); it is written as functions of `Settings` over UserDefaults (the `group.bark` suite, else the standard one). A value that is not a String is kept as JSON, so its type has to be Codable.

## OneNativeDropDown  _(from ``)_

Generated: `OneNativeDropDown.swift`

- **[Medium]** Drop-down field state -> OneNativeDropDown.swift — `DropDownFieldState` (the state of the project's own drop-down field, as the Android runtime `DropDownField.kt` has it) is written as a Swift object because the generated Swift names it. The field itself is not drawn.

## OneNativeHttp  _(from ``)_

Generated: `OneNativeHttp.swift`

- **[Medium]** HTTP layer -> OneNativeHttp.swift — `HttpRequest`, `Http.send`, `filterHttpError` and `filterResponseError` (the Moya contract the Android runtime `Http.kt` has) are written on URLSession because the generated Swift calls them.

## OneNativeStrings  _(from `res/values`)_

Generated: `OneNativeStrings.swift`

- **[Medium]** strings.xml -> Localizable.xcstrings + OneNativeStrings.swift — The app's `stringResource(...)` calls read an Xcode String Catalog (Localizable.xcstrings, from res/values*/strings.xml; the default values are the `en` source language) through OneNativeStrings; format arguments (%s, %d, ...) become %@ / %ld, and an argument of a %s is written `String(describing:)`. Check an argument of a %d is an integer.


## Type-check (swiftc -typecheck)

Type-check: 5 error(s) in 1 file(s) (type-checked against OneNative's API interface, not built with Xcode). Nothing was changed.

This does not prove linking, resources, storyboards or signing, and it is only as right as the interface: an API the interface declares wrongly passes or fails here differently from Xcode. An API the output uses that the interface does not declare is reported as an error (`cannot find ... in scope`, `has no member`, `no such module`). The interface has no availability, so a call newer than the deployment target passes. Off the Mac, Foundation is the open-source one, which differs from Apple's in places. Only the Swift sources under `Sources/` are checked (not a UI-test target). Whether the parameters of an `@objc` method or the type of an `@IBOutlet` can be represented in Objective-C is not checked, nor is the conversion of `&x` to a pointer, nor the body of a `#Preview`.

### By cause

- **missing argument for parameter '…' in call** (3): `onClick` (3)
- **missing arguments for parameters '…', '…' in call** (1): `selectedIndex / onSelectedIndexChange`
- **missing arguments for parameters '…', '…', '…', '…', '…' in call** (1): `title / icon / tintColor / legacyBackgroundColor / onClick`

### By file

- `Sources/Bark/Screens/OneNativeCapture.swift` (5)
  - 13:91 missing arguments for parameters 'selectedIndex', 'onSelectedIndexChange' in call
  - 14:66 missing argument for parameter 'onClick' in call
  - 15:68 missing argument for parameter 'onClick' in call
  - 16:65 missing arguments for parameters 'title', 'icon', 'tintColor', 'legacyBackgroundColor', 'onClick' in call
  - 17:68 missing argument for parameter 'onClick' in call

## TODO stubs left

27 stub(s).

| Cause | Count | Example |
|---|---|---|
| a Compose local with no Swift form (a placeholder property) | 10 | `Sources/Bark/Screens/CryptoSettingControllerScreenView.swift:12` keyTextFieldFocus |
| a view left as EmptyView() (an effect with no host view, or unparsed source) | 4 | `Sources/Bark/Screens/HomeViewControllerScreenView.swift:180` view left empty |
| not translated — a JVM/Android-platform-qualified reference (e.g. `X`, `X`) with no Swift equivalent | 4 | `Sources/Bark/Screens/BarkSettingsClasses.swift:18` ? |
| not translated — an expression body whose type Kotlin infers | 4 | `Sources/Bark/Screens/BarkSettingsClasses.swift:32` ? |
| `X` was not translated — an assignment to a property of another object | 1 | `Sources/Bark/Screens/HomeViewModel.swift:107` makeTestRequest |
| `X` was not translated — the call `X` isn't a function of this ViewModel, a dependency method, a project type ... | 1 | `Sources/Bark/Screens/HomeViewModel.swift:61` sendTestPush |
| declined: the body uses a loop | 1 | `Sources/Bark/Screens/ProjectExtensions.swift:165` toDictionary |
| no cause written beside the stub | 1 | `Sources/Bark/Screens/Algorithm.swift:43` decrypt |
| not translated — an `X` used as a value with no `X` | 1 | `Sources/Bark/Screens/ClientClasses.swift:62` ? |

- `Sources/Bark/Screens/Algorithm.swift:43` decrypt: no cause written beside the stub
- `Sources/Bark/Screens/BarkSettingsClasses.swift:18` ?: not translated — a JVM/Android-platform-qualified reference (e.g. `X`, `X`) with no Swift equivalent
- `Sources/Bark/Screens/BarkSettingsClasses.swift:25` ?: not translated — a JVM/Android-platform-qualified reference (e.g. `X`, `X`) with no Swift equivalent
- `Sources/Bark/Screens/BarkSettingsClasses.swift:32` ?: not translated — an expression body whose type Kotlin infers
- `Sources/Bark/Screens/BarkSettingsClasses.swift:39` ?: not translated — an expression body whose type Kotlin infers
- `Sources/Bark/Screens/BarkSettingsClasses.swift:46` ?: not translated — a JVM/Android-platform-qualified reference (e.g. `X`, `X`) with no Swift equivalent
- `Sources/Bark/Screens/BarkSettingsClasses.swift:53` ?: not translated — a JVM/Android-platform-qualified reference (e.g. `X`, `X`) with no Swift equivalent
- `Sources/Bark/Screens/BarkSettingsClasses.swift:60` ?: not translated — an expression body whose type Kotlin infers
- `Sources/Bark/Screens/BarkSettingsClasses.swift:67` ?: not translated — an expression body whose type Kotlin infers
- `Sources/Bark/Screens/ClientClasses.swift:62` ?: not translated — an `X` used as a value with no `X`
- `Sources/Bark/Screens/CryptoSettingControllerScreenView.swift:12` keyTextFieldFocus: a Compose local with no Swift form (a placeholder property)
- `Sources/Bark/Screens/HomeExampleSegmentedControlView.swift:5` titleColor: a Compose local with no Swift form (a placeholder property)
- `Sources/Bark/Screens/HomeFlatButtonView.swift:5` pressed: a Compose local with no Swift form (a placeholder property)
- `Sources/Bark/Screens/HomeGlassButtonView.swift:5` pressed: a Compose local with no Swift form (a placeholder property)
- `Sources/Bark/Screens/HomeSettingRowView.swift:5` pressed: a Compose local with no Swift form (a placeholder property)
- `Sources/Bark/Screens/HomeSplitButtonView.swift:5` pressed: a Compose local with no Swift form (a placeholder property)
- `Sources/Bark/Screens/HomeViewControllerScreenView.swift:180` view left empty: a view left as EmptyView() (an effect with no host view, or unparsed source)
- `Sources/Bark/Screens/HomeViewModel.swift:61` sendTestPush: `X` was not translated — the call `X` isn't a function of this ViewModel, a dependency method, a project type ...
- `Sources/Bark/Screens/HomeViewModel.swift:107` makeTestRequest: `X` was not translated — an assignment to a property of another object
- `Sources/Bark/Screens/MessageListViewControllerScreenView.swift:8` viewModel: a Compose local with no Swift form (a placeholder property)
- `Sources/Bark/Screens/MessageListViewControllerScreenView.swift:52` view left empty: a view left as EmptyView() (an effect with no host view, or unparsed source)
- `Sources/Bark/Screens/MessageListViewControllerScreenView.swift:70` view left empty: a view left as EmptyView() (an effect with no host view, or unparsed source)
- `Sources/Bark/Screens/MessageSettingsViewControllerScreenClasses.swift:12` version: a Compose local with no Swift form (a placeholder property)
- `Sources/Bark/Screens/MessageSettingsViewControllerScreenClasses.swift:166` checked: a Compose local with no Swift form (a placeholder property)
- `Sources/Bark/Screens/NewServerViewControllerScreenView.swift:11` addressTextFieldFocus: a Compose local with no Swift form (a placeholder property)
- `Sources/Bark/Screens/ProjectExtensions.swift:165` toDictionary: declined: the body uses a loop
- `Sources/Bark/Screens/SectionViewControlleriPadScreenClasses.swift:13` view left empty: a view left as EmptyView() (an effect with no host view, or unparsed source)
