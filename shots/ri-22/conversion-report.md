# OneNative Conversion Report

Target platform: **IOS**
Screens converted: **107**

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** Launch screen -> UILaunchScreen — The app theme 'Theme.OneNative.Launch' gives the launch look: . Animation, branding and a splash icon's own background are not part of an iOS launch screen. Not translated: @drawable/launch_background: not an image or simple vector (launch_background: <layer-list> drawables (shape, selector, layer-list, ...) are not translated).
- **[Medium]** Resource folders not converted — These Android resource folders are of a kind no converter reads (`drawable`, `font`, `layout`, `mipmap`, `navigation`, `values` are), so nothing was generated from them: res/raw: alarm.m4a, anticipate.m4a, bell.m4a, birdsong.m4a, bloom.m4a, calypso.m4a, chime.m4a, choo.m4a, descent.m4a, electronic.m4a, fanfare.m4a, glass.m4a, gotosleep.m4a, healthnotification.m4a, horn.m4a, ladder.m4a, mailsent.m4a, minuet.m4a, multiwayinvitation.m4a, newmail.m4a, newsflash.m4a, noir.m4a, paymentsuccess.m4a, shake.m4a, sherwoodforest.m4a, silence.m4a, spell.m4a, suspense.m4a, telegraph.m4a, tiptoes.m4a, typewriters.m4a, update.m4a; res/xml: onenative_file_paths.xml.
- **[Medium]** Info.plist NSCameraUsageDescription placeholder — `NSCameraUsageDescription` was added to Info.plist because the manifest declares `android.permission.CAMERA`. Its usage string is a PLACEHOLDER: "Ri22Bark uses the camera to ... (placeholder: reword this)". iOS shows it in the permission prompt and App Store review reads it, so reword it to say why the app needs the camera.
- **[Low]** Runtime permission request is not translated — The source requests a runtime permission (`rememberLauncherForActivityResult(RequestPermission())` / `ActivityCompat.requestPermissions`). The call is not translated; write the iOS request by hand: camera: `AVCaptureDevice.requestAccess(for: .video)`; location: `CLLocationManager.requestWhenInUseAuthorization()`; photo library: `PHPhotoLibrary.requestAuthorization`; microphone: `AVCaptureDevice.requestAccess(for: .audio)`; contacts: `CNContactStore().requestAccess(for: .contacts)`.
- **[Low]** Code scanning not translated — Google code scanner / ML Kit barcode use outside the recipe that becomes a `CodeScanner.scan` call was found in 1 file(s) and was NOT translated: `CodeScanner.kt`: `GmsBarcodeScannerOptions`, `GmsBarcodeScanning`, `FORMAT_QR_CODE`, `FORMAT_AZTEC`, `FORMAT_CODE_128`, `FORMAT_CODE_39`, `FORMAT_CODE_93`, `FORMAT_CODABAR`, `FORMAT_DATA_MATRIX`, `FORMAT_EAN_13`, `FORMAT_EAN_8`, `FORMAT_UPC_E`, `FORMAT_PDF417`, `setBarcodeFormats`, `startScan`. What the iOS project needs for scanning one code: `CodeScanner.scan(...)` (add it by hand for a scan outside the recipe), which presents `DataScannerViewController` (iOS 16+) and needs `NSCameraUsageDescription` in Info.plist: the iOS scanner needs camera access although Google's did not. A format outside the table (UPC-A, ITF, all formats) has no unambiguous Vision symbology, and a failure listener that reads the exception has no counterpart. Report only; a successful decode has not been verified on a device.
- **[Low]** Declined: SDK Barcode — 12 use(s) of the third-party SDK `Barcode` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:13`, `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:44`, `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:45`, `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:46`, `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:47`, `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:48`, `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:49`, `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:50`, `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:51`, `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:52`, `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:53`, `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:54`.
- **[Low]** Declined: SDK CmBlockQuote — 2 use(s) of the third-party SDK `CmBlockQuote` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:19`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:109`.
- **[Low]** Declined: SDK CmBulletList — 2 use(s) of the third-party SDK `CmBulletList` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:20`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:111`.
- **[Low]** Declined: SDK CmCode — 4 use(s) of the third-party SDK `CmCode` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:21`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:62`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:77`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:106`.
- **[Low]** Declined: SDK CmDocument — 2 use(s) of the third-party SDK `CmDocument` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:22`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:99`.
- **[Low]** Declined: SDK CmEmphasis — 2 use(s) of the third-party SDK `CmEmphasis` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:23`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:103`.
- **[Low]** Declined: SDK CmFencedCodeBlock — 3 use(s) of the third-party SDK `CmFencedCodeBlock` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:24`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:79`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:107`.
- **[Low]** Declined: SDK CmHardLineBreak — 3 use(s) of the third-party SDK `CmHardLineBreak` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:25`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:63`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:115`.
- **[Low]** Declined: SDK CmHeading — 3 use(s) of the third-party SDK `CmHeading` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:26`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:81`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:108`.
- **[Low]** Declined: SDK CmHtmlBlock — 2 use(s) of the third-party SDK `CmHtmlBlock` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:27`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:117`.
- **[Low]** Declined: SDK CmHtmlInline — 2 use(s) of the third-party SDK `CmHtmlInline` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:28`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:118`.
- **[Low]** Declined: SDK CmImage — 3 use(s) of the third-party SDK `CmImage` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:29`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:91`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:113`.
- **[Low]** Declined: SDK CmIndentedCodeBlock — 3 use(s) of the third-party SDK `CmIndentedCodeBlock` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:30`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:79`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:107`.
- **[Low]** Declined: SDK CmLink — 3 use(s) of the third-party SDK `CmLink` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:31`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:76`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:105`.
- **[Low]** Declined: SDK CmListItem — 2 use(s) of the third-party SDK `CmListItem` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:32`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:112`.
- **[Low]** Declined: SDK CmOrderedList — 3 use(s) of the third-party SDK `CmOrderedList` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:33`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:83`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:110`.
- **[Low]** Declined: SDK CmParagraph — 2 use(s) of the third-party SDK `CmParagraph` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:34`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:100`.
- **[Low]** Declined: SDK CmSoftLineBreak — 3 use(s) of the third-party SDK `CmSoftLineBreak` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:35`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:63`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:114`.
- **[Low]** Declined: SDK CmStrikethrough — 2 use(s) of the third-party SDK `CmStrikethrough` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:18`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:104`.
- **[Low]** Declined: SDK CmStrongEmphasis — 2 use(s) of the third-party SDK `CmStrongEmphasis` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:36`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:102`.
- **[Low]** Declined: SDK CmText — 4 use(s) of the third-party SDK `CmText` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:37`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:61`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:72`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:101`.
- **[Low]** Declined: SDK CmThematicBreak — 2 use(s) of the third-party SDK `CmThematicBreak` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:38`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:116`.
- **[Low]** Declined: SDK GmsBarcodeScannerOptions — 2 use(s) of the third-party SDK `GmsBarcodeScannerOptions` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:14`, `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:61`.
- **[Low]** Declined: SDK GmsBarcodeScanning — 2 use(s) of the third-party SDK `GmsBarcodeScanning` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:15`, `app/src/main/java/com/onenative/barksrc/screens/CodeScanner.kt:63`.
- **[Low]** Declined: SDK Node — 24 use(s) of the third-party SDK `Node` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:16`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:50`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:60`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:67`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:71`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:72`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:73`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:74`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:75`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:76`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:77`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:78`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:81`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:82`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:83`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:84`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:85`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:91`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:92`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:93`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:94`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:95`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:96`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:98`.
- **[Low]** Declined: SDK Parser — 2 use(s) of the third-party SDK `Parser` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:17`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:45`.
- **[Low]** Declined: SDK StrikethroughExtension — 2 use(s) of the third-party SDK `StrikethroughExtension` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:13`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:46`.
- **[Low]** Declined: SDK TaskListItemMarker — 3 use(s) of the third-party SDK `TaskListItemMarker` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:14`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:54`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:89`.
- **[Low]** Declined: SDK TaskListItemsExtension — 2 use(s) of the third-party SDK `TaskListItemsExtension` were left to you (OneNative translates only the platform and the libraries it knows): `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:15`, `app/src/main/java/com/onenative/barksrc/screens/Markdown.kt:46`.

## Deployment target

`IPHONEOS_DEPLOYMENT_TARGET = 16.0`.

- The source declares `minSdk = 31`, which maps to iOS 15 by release year; `IPHONEOS_DEPLOYMENT_TARGET` stays at the 16.0 default.
- `DEVELOPMENT_TEAM` is not set because the source project declares none: choose a Team under Signing & Capabilities in Xcode before a device or CI build.

## AddServerViewScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\AddServerViewScreen.kt`)_

Generated: `AddServerViewScreenView.swift`

- **[Low]** TODO view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** RxSwift package — The Swift imports RxCocoa, RxDataSources, RxRelay, RxSwift (the iOS originals of the Rx types that the Android support library emulates), so the Xcode project depends on the RxSwift package (https://github.com/ReactiveX/RxSwift.git, from 6.0.0) and the RxDataSources package (https://github.com/RxSwiftCommunity/RxDataSources.git, from 5.0.0, for `SectionModel`). Xcode resolves it when the project is opened, which needs network access then. The package reference was written from Xcode 15's project format and has not been opened in Xcode.

## ClearRangeListViewScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\ClearRangeListViewScreen.kt`)_

Generated: `ClearRangeListViewScreenView.swift`

- **[Low]** TODO view — Not in OneNative's component catalog — copied through as-is.

## CryptoSettingControllerScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\CryptoSettingControllerScreen.kt`)_

Generated: `CryptoSettingControllerScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: CryptoSettingViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `CryptoSettingViewModel` (CryptoSettingViewModel.swift), built by `CryptoSettingViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those). It needs `dependencies: Dependencies` — the view takes them as init parameters.
- **[Low]** snackbar property — Local value `val snackbar = remember { SnackbarHostState() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `snackbar` are at least declared; replace its type and add the real logic manually.
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Low]** keyTextFieldFocus property — Local value `val keyTextFieldFocus = remember { FocusRequester() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `keyTextFieldFocus` are at least declared; replace its type and add the real logic manually.
- **[Low]** algorithmFeild property — Local value `val algorithmFeild = remember { DropDownFieldState(listOf("AES128", "AES192", "AES256")) }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `algorithmFeild` are at least declared; replace its type and add the real logic manually.
- **[Low]** modeFeild property — Local value `val modeFeild = remember { DropDownFieldState(listOf("CBC", "ECB", "GCM")) }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `modeFeild` are at least declared; replace its type and add the real logic manually.
- **[Low]** paddingField property — Local value `val paddingField = remember { DropDownFieldState(listOf("pkcs7")) }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `paddingField` are at least declared; replace its type and add the real logic manually.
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
- **[Low]** keyTextFieldField view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** OutlinedTextField -> TextField — Compose's OutlinedTextField(value:, onValueChange:, label:) was translated to SwiftUI's TextField(_:text:) — verify the binding writes back correctly and the label text matches (onValueChange's body wasn't re-parsed; only a plain `= it` assignment is assumed).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Low]** .focusRequester modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** Button argument shape — Not converted: the Compose argument `shape` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** Button argument colors — Not converted: the Compose argument `colors` of `Button` has no SwiftUI spelling (its Material styling has no SwiftUI spelling), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .contentShape modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Low]** Parser note — Parsing stopped partway through a composable body — the remainder was copied verbatim for manual review.
- **[Medium]** Parser note — Conditional composable (`if (keyTextFieldField.text != keyTextFieldText.value)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Low]** Parser note — `Modifier.verticalScroll(...)` on `VStack` was written as a ScrollView(.vertical) holding it.
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## EncryptionViewScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\EncryptionViewScreen.kt`)_

Generated: `EncryptionViewScreenView.swift`

- **[Low]** TODO view — Not in OneNative's component catalog — copied through as-is.

## GlassView  _(from `app\src\main\java\com\onenative\barksrc\screens\GlassView.kt`)_

Generated: `GlassViewView.swift`

- **[Medium]** Surface wrapper — Compose's Surface has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color/elevation/shape with environment modifiers (.background(), .shadow(), .clipShape()) manually.
- **[Medium]** ZStack argument content — Not converted: the Compose argument `content` of `ZStack` has no SwiftUI spelling (SwiftUI's stacks take only an alignment and a spacing), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.

## HistoryViewScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\HistoryViewScreen.kt`)_

Generated: `HistoryViewScreenView.swift`

- **[Low]** TODO view — Not in OneNative's component catalog — copied through as-is.

## HomeDocumentsCard  _(from `app\src\main\java\com\onenative\barksrc\screens\HomeDocumentsCard.kt`)_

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
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** HomeFlatButton -> HomeFlatButtonView call — `HomeFlatButton(...)` calls another composable in this project that itself got generated as `HomeFlatButtonView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeFlatButtonView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .height modifier — Compose's Modifier.height(44.dp) was translated to SwiftUI's .frame(height: 44) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.

## HomeExampleCard  _(from `app\src\main\java\com\onenative\barksrc\screens\HomeExampleCard.kt`)_

Generated: `HomeExampleCardView.swift`

- **[Medium]** GlassView -> GlassViewView call — `GlassView(...)` calls another composable in this project that itself got generated as `GlassViewView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `GlassViewView`'s own parameters were generated).
- **[Medium]** Column(header Text) -> Section — Compose's Column with a MaterialTheme.typography.titleSmall-styled header Text (this tool's own forward-direction shape for a standalone Section) was rewritten back to SwiftUI's Section("title") { ... } — verify styling, and that any trailing content that was originally a footer: closure (now indistinguishable from an ordinary row once flattened) still reads correctly.
- **[Medium]** Text argument fontFamily — Not converted: the Compose argument `fontFamily` of `Text` has no SwiftUI spelling (SwiftUI's Text takes only its content as an argument; styling is a modifier), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fontWeight modifier — Weight token spelling differs (.bold vs FontWeight.Bold) — verify the value translated to a valid token on the target platform.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Low]** .align modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** HomeExampleSegmentedControl -> HomeExampleSegmentedControlView call — `HomeExampleSegmentedControl(...)` calls another composable in this project that itself got generated as `HomeExampleSegmentedControlView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeExampleSegmentedControlView`'s own parameters were generated).
- **[Low]** .align modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .height modifier — Compose's Modifier.height(6.dp) was translated to SwiftUI's .frame(height: 6) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** Text argument fontFamily — Not converted: the Compose argument `fontFamily` of `Text` has no SwiftUI spelling (SwiftUI's Text takes only its content as an argument; styling is a modifier), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .cornerRadius modifier — Compose's clip(RoundedCornerShape(14.dp)) was translated to .cornerRadius(14) — verify the radius value/unit round-tripped correctly.
- **[Medium]** HomeSplitButton -> HomeSplitButtonView call — `HomeSplitButton(...)` calls another composable in this project that itself got generated as `HomeSplitButtonView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeSplitButtonView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** HomeFlatButton -> HomeFlatButtonView call — `HomeFlatButton(...)` calls another composable in this project that itself got generated as `HomeFlatButtonView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeFlatButtonView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .height modifier — Compose's Modifier.height(44.dp) was translated to SwiftUI's .frame(height: 44) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.

## HomeExampleSegmentedControl  _(from `app\src\main\java\com\onenative\barksrc\screens\HomeExampleSegmentedControl.kt`)_

Generated: `HomeExampleSegmentedControlView.swift`

- **[Low]** titles property — Local value `val titles = listOf("GET", "POST", "JSON")` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `titles` are at least declared; replace its type and add the real logic manually.
- **[Medium]** HStack argument _0 — Not converted: the Compose argument `_0` of `HStack` has no SwiftUI spelling (SwiftUI's stacks take only an alignment and a spacing), so it was left off the output instead of being written in Kotlin, which does not compile as Swift.
- **[Low]** titles view — Not in OneNative's component catalog — copied through as-is.
- **[Low]** Parser note — Parsing stopped partway through a composable body — the remainder was copied verbatim for manual review.

## HomeFlatButton  _(from `app\src\main\java\com\onenative\barksrc\screens\HomeFlatButton.kt`)_

Generated: `HomeFlatButtonView.swift`

- **[Low]** interaction property — Local value `val interaction = remember { MutableInteractionSource() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `interaction` are at least declared; replace its type and add the real logic manually.
- **[Low]** pressed property — Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyMedium was mapped to .font(.callout) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Icon composable — Not converted: `icon` has no SF Symbol in OneNative's icon catalog, so a placeholder symbol (`questionmark.circle`) was used instead of the Compose call, which does not compile in Swift; find an equivalent at developer.apple.com/sf-symbols.
- **[Medium]** Icon tint — `tint = tintColor` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(20.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Low]** .clip modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .border modifier — Compose's Modifier.border(width, color) was translated to SwiftUI's .border(color, width:) — note the two platforms take these in the OPPOSITE argument order. Its shape argument (`shape`) isn't a plain single-value RoundedCornerShape — OneNative only resolves that form to a rounded-rectangle overlay — dropped; only a plain rectangular border was translated.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .onTapGesture modifier — Compose's clickable(interactionSource = `interaction`) was dropped: SwiftUI's tap gesture has no interaction source, so a pressed look read from `interaction` (collectIsPressedAsState) does not change on iOS; the tap itself works.
- **[Medium]** Parser note — Conditional composable (`if (!title.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.

## HomeGlassButton  _(from `app\src\main\java\com\onenative\barksrc\screens\HomeGlassButton.kt`)_

Generated: `HomeGlassButtonView.swift`

- **[Low]** interaction property — Local value `val interaction = remember { MutableInteractionSource() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `interaction` are at least declared; replace its type and add the real logic manually.
- **[Low]** pressed property — Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
- **[Medium]** GlassView -> GlassViewView call — `GlassView(...)` calls another composable in this project that itself got generated as `GlassViewView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `GlassViewView`'s own parameters were generated).
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyMedium was mapped to .font(.callout) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Icon composable — Not converted: `icon` has no SF Symbol in OneNative's icon catalog, so a placeholder symbol (`questionmark.circle`) was used instead of the Compose call, which does not compile in Swift; find an equivalent at developer.apple.com/sf-symbols.
- **[Medium]** Icon tint — `tint = tintColor` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(20.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .onTapGesture modifier — Compose's clickable(interactionSource = `interaction`) was dropped: SwiftUI's tap gesture has no interaction source, so a pressed look read from `interaction` (collectIsPressedAsState) does not change on iOS; the tap itself works.
- **[Medium]** Parser note — Conditional composable (`if (!title.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.

## HomePermissionCard  _(from `app\src\main\java\com\onenative\barksrc\screens\HomePermissionCard.kt`)_

Generated: `HomePermissionCardView.swift`

- **[Medium]** GlassView -> GlassViewView call — `GlassView(...)` calls another composable in this project that itself got generated as `GlassViewView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `GlassViewView`'s own parameters were generated).
- **[Medium]** GlassView -> GlassViewView call — `GlassView(...)` calls another composable in this project that itself got generated as `GlassViewView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `GlassViewView`'s own parameters were generated).
- **[Medium]** Icon tint — `tint = Color(type.tintColor.argb)` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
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

## HomeSettingRow  _(from `app\src\main\java\com\onenative\barksrc\screens\HomeSettingRow.kt`)_

Generated: `HomeSettingRowView.swift`

- **[Low]** interaction property — Local value `val interaction = remember { MutableInteractionSource() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `interaction` are at least declared; replace its type and add the real logic manually.
- **[Low]** pressed property — Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
- **[Medium]** GlassView -> GlassViewView call — `GlassView(...)` calls another composable in this project that itself got generated as `GlassViewView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `GlassViewView`'s own parameters were generated).
- **[Medium]** Icon composable — Not converted: `icon` has no SF Symbol in OneNative's icon catalog, so a placeholder symbol (`questionmark.circle`) was used instead of the Compose call, which does not compile in Swift; find an equivalent at developer.apple.com/sf-symbols.
- **[Medium]** Icon tint — `tint = tintColor` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(18.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(32.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .width modifier — Compose's Modifier.width(12.dp) was translated to SwiftUI's .frame(width: 12) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyLarge was mapped to .font(.body) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** Icon tint — `tint = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.6f)` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(16.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** modifier argument — Swift has no `if`-as-expression (in the subset this tool targets) — rewrote Kotlin's `if (cond) a else b` to `cond ? a : b`; verify both branches still read correctly.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .onTapGesture modifier — Compose's clickable(interactionSource = `interaction`) was dropped: SwiftUI's tap gesture has no interaction source, so a pressed look read from `interaction` (collectIsPressedAsState) does not change on iOS; the tap itself works.

## HomeSettingsCard  _(from `app\src\main\java\com\onenative\barksrc\screens\HomeSettingsCard.kt`)_

Generated: `HomeSettingsCardView.swift`

- **[Medium]** GlassView -> GlassViewView call — `GlassView(...)` calls another composable in this project that itself got generated as `GlassViewView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `GlassViewView`'s own parameters were generated).
- **[Medium]** HomeSettingRow -> HomeSettingRowView call — `HomeSettingRow(...)` calls another composable in this project that itself got generated as `HomeSettingRowView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeSettingRowView`'s own parameters were generated).
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** HomeSettingRow -> HomeSettingRowView call — `HomeSettingRow(...)` calls another composable in this project that itself got generated as `HomeSettingRowView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeSettingRowView`'s own parameters were generated).
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** HomeSettingRow -> HomeSettingRowView call — `HomeSettingRow(...)` calls another composable in this project that itself got generated as `HomeSettingRowView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `HomeSettingRowView`'s own parameters were generated).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.

## HomeSplitButton  _(from `app\src\main\java\com\onenative\barksrc\screens\HomeSplitButton.kt`)_

Generated: `HomeSplitButtonView.swift`

- **[Low]** interaction property — Local value `val interaction = remember { MutableInteractionSource() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `interaction` are at least declared; replace its type and add the real logic manually.
- **[Low]** pressed property — Local delegate `val pressed by interaction.collectIsPressedAsState()` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `pressed` are at least declared; replace its type and add the real delegate logic manually.
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.bodyMedium was mapped to .font(.callout) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** modifier argument — Swift has no `if`-as-expression (in the subset this tool targets) — rewrote Kotlin's `if (cond) a else b` to `cond ? a : b`; verify both branches still read correctly.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .onTapGesture modifier — Compose's clickable(interactionSource = `interaction`) was dropped: SwiftUI's tap gesture has no interaction source, so a pressed look read from `interaction` (collectIsPressedAsState) does not change on iOS; the tap itself works.
- **[Medium]** .width modifier — Compose's Modifier.width(1.dp) was translated to SwiftUI's .frame(width: 1) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Icon composable — Not converted: `KeyboardArrowDown` has no SF Symbol in OneNative's icon catalog, so a placeholder symbol (`questionmark.circle`) was used instead of the Compose call, which does not compile in Swift; find an equivalent at developer.apple.com/sf-symbols.
- **[Medium]** Icon tint — `tint = tintColor` is not a plain colour (a Material theme role has no SwiftUI counterpart here), so the icon keeps the default foreground colour.
- **[Medium]** .frame modifier — Compose's single-argument Modifier.size(18.dp) (sets both width and height to the same value) was translated to SwiftUI's .frame(width:height:) with that same value on both — verify the resulting square/fixed size matches.
- **[Medium]** DropdownMenu composable — Not converted: `DropdownMenu` has no entry in OneNative's component catalog, so it was replaced by `EmptyView()` (its arguments and content are not carried over) instead of being written in the source spelling, which does not compile. Rebuild this part by hand.
- **[Medium]** .width modifier — Compose's Modifier.width(42.dp) was translated to SwiftUI's .frame(width: 42) — the standard fixed single-axis size idiom on each platform.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Low]** .fixedSize modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** modifier argument — Swift has no `if`-as-expression (in the subset this tool targets) — rewrote Kotlin's `if (cond) a else b` to `cond ? a : b`; verify both branches still read correctly.
- **[Low]** .clip modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .border modifier — Compose's Modifier.border(width, color) was translated to SwiftUI's .border(color, width:) — note the two platforms take these in the OPPOSITE argument order. Its shape argument (`shape`) isn't a plain single-value RoundedCornerShape — OneNative only resolves that form to a rounded-rectangle overlay — dropped; only a plain rectangular border was translated.
- **[Low]** Parser note — Parsing stopped partway through a composable body — the remainder was copied verbatim for manual review.

## HomeViewControllerScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\HomeViewControllerScreen.kt`)_

Generated: `HomeViewControllerScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: HomeViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `HomeViewModel` (HomeViewModel.swift), built by `HomeViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Low]** snackbar property — Local value `val snackbar = remember { SnackbarHostState() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `snackbar` are at least declared; replace its type and add the real logic manually.
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Low]** exampleTypeRelay property — Local value `val exampleTypeRelay = remember { PublishRelay<HomeViewModel.ExampleType>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `exampleTypeRelay` are at least declared; replace its type and add the real logic manually.
- **[Low]** testExampleRelay property — Local value `val testExampleRelay = remember { PublishRelay<HomeViewModel.ExampleType>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `testExampleRelay` are at least declared; replace its type and add the real logic manually.
- **[Low]** exampleCardCopyMenu property — Local delegate `var exampleCardCopyMenu by remember { mutableStateOf<List<Pair<String, () -> Unit>>>(emptyList()) }` was not translated as a real binding — only `by remember { mutableStateOf(...) }}` (or its mutableIntStateOf/mutableLongStateOf/mutableFloatStateOf/mutableDoubleStateOf primitive variants) state round-trips to @State — a placeholder property was declared below so this screen's existing references to `exampleCardCopyMenu` are at least declared; replace its type and add the real delegate logic manually.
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
- **[Low]** copyAddressAndKey property — Local value `val copyAddressAndKey: () -> Unit = copyAddressAndKey@{
        copyToClipboard(ServerManager.shared.currentServer.addressAndKey)
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyAddressAndKey` are at least declared; replace its type and add the real logic manually.
- **[Low]** copyKey property — Local value `val copyKey: () -> Unit = copyKey@{
        copyToClipboard(ServerManager.shared.currentServer.key)
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `copyKey` are at least declared; replace its type and add the real logic manually.
- **[Low]** showQRCode property — Local value `val showQRCode: () -> Unit = showQRCode@{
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
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Medium]** Root view wrapping — Multiple top-level views were wrapped in a VStack since SwiftUI requires a single root view — verify this is the intended layout.
- **[Low]** Parser note — `DisposableEffect(resumeOwner) {
        val observer = androidx.lifecycle.Lifecy…` was not translated — DisposableEffect's body isn't a single bare `onDispose { ... }` block (the only shape OneNative translates, to SwiftUI's .onDisappear) — port the logic manually.
- **[Low]** Parser note — `Modifier.verticalScroll(...)` on `VStack` was written as a ScrollView(.vertical) holding it; the scroll state `screenScroll` is not connected (SwiftUI's ScrollView keeps its own position — use a ScrollViewReader to move it).
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## MessageDetailViewScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageDetailViewScreen.kt`)_

Generated: `MessageDetailViewScreenView.swift`

- **[Low]** TODO view — Not in OneNative's component catalog — copied through as-is.

## MessageListViewControllerScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageListViewControllerScreen.kt`)_

Generated: `MessageListViewControllerScreenView.swift`

- **[Low]** viewModel property — Local value `val viewModel: MessageListViewModel = viewModel(key = if (filtered) "group:${group.orEmpty()}" else null)` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `viewModel` are at least declared; replace its type and add the real logic manually.
- **[Low]** snackbar property — Local value `val snackbar = remember { SnackbarHostState() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `snackbar` are at least declared; replace its type and add the real logic manually.
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Low]** tableViewDeleted property — Local value `val tableViewDeleted = remember { PublishRelay<Any?>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `tableViewDeleted` are at least declared; replace its type and add the real logic manually.
- **[Low]** itemDeleteInGroupRelay property — Local value `val itemDeleteInGroupRelay = remember { PublishRelay<MessageItemModel>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `itemDeleteInGroupRelay` are at least declared; replace its type and add the real logic manually.
- **[Low]** clearRelay property — Local value `val clearRelay = remember { PublishRelay<MessageDeleteTimeRange>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `clearRelay` are at least declared; replace its type and add the real logic manually.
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
- **[Medium]** OutlinedTextField -> TextField — Compose's OutlinedTextField(value:, onValueChange:, label:) was translated to SwiftUI's TextField(_:text:) — verify the binding writes back correctly and the label text matches (onValueChange's body wasn't re-parsed; only a plain `= it` assignment is assumed).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Low]** tableViewSections view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .refreshable modifier — Compose's PullToRefreshBox(isRefreshing:, onRefresh:) wrapping this view was rewritten to SwiftUI's .refreshable { ... } — verify the refresh body's async/suspend behavior; the synthesized isRefreshing/coroutine-scope state from the original Compose source may be left behind as an unused @State property or a stale "not translated" note elsewhere in this file — harmless to compilation, safe to delete.
- **[Medium]** LaunchedEffect uses snapshotFlow — Not converted: `LaunchedEffect(listState)` is a `snapshotFlow` pipeline, which has no SwiftUI counterpart, so the effect was left off the output instead of being written in Kotlin, which does not parse as Swift. Port what it does by hand (for "load more at the end of the list": load when the last row appears).
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .contentShape modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .contentShape modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** DropdownMenu composable — Not converted: `DropdownMenu` has no entry in OneNative's component catalog, so it was replaced by `EmptyView()` (its arguments and content are not carried over) instead of being written in the source spelling, which does not compile. Rebuild this part by hand.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** Icon composable — Not converted: `androidx.compose.ui.res.painterResource(id = if (groupButtonSelected.value) R.drawable.group_collapse else R.drawable.group_expand)` has no SF Symbol in OneNative's icon catalog, so a placeholder symbol (`questionmark.circle`) was used instead of the Compose call, which does not compile in Swift; find an equivalent at developer.apple.com/sf-symbols.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .contentShape modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** MessageListViewControllerScreen -> MessageListViewControllerScreenView call — `MessageListViewControllerScreen(...)` calls another composable in this project that itself got generated as `MessageListViewControllerScreenView` — this call site was renamed to match; verify the argument shape (a positional value here may need to become a named binding, e.g. `resource:`, depending on how `MessageListViewControllerScreenView`'s own parameters were generated).
- **[Medium]** .fillMaxSize modifier — Compose's Modifier.fillMaxSize() was translated to SwiftUI's .frame(maxWidth: .infinity, maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** LaunchedEffect calls snapshotFlow — `LaunchedEffect(Unit)` calls `snapshotFlow`, which has no SwiftUI counterpart. The effect was kept because it does more than that, and the call stays as written, so it does not resolve: replace it by hand.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Medium]** Root view wrapping — Multiple top-level views were wrapped in a VStack since SwiftUI requires a single root view — verify this is the intended layout.
- **[Low]** Parser note — `DisposableEffect(foregroundOwner) {
        val observer = androidx.lifecycle.Li…` was not translated — DisposableEffect's body isn't a single bare `onDispose { ... }` block (the only shape OneNative translates, to SwiftUI's .onDisappear) — port the logic manually.
- **[Low]** Parser note — Parsing stopped partway through a composable body — the remainder was copied verbatim for manual review.
- **[Medium]** Parser note — Conditional composable (`if (viewAllOpen)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Low]** Parser note — `PullToRefreshBox` is its content with `.refreshable` (SwiftUI's pull to refresh, with its own indicator); `isRefreshing`, `state` and `indicator` are left out.
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## MessageSettingsViewControllerScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewControllerScreen.kt`)_

Generated: `MessageSettingsViewControllerScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: MessageSettingsViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `MessageSettingsViewModel` (MessageSettingsViewModel.swift), built by `MessageSettingsViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Low]** snackbar property — Local value `val snackbar = remember { SnackbarHostState() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `snackbar` are at least declared; replace its type and add the real logic manually.
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Low]** tableViewSelected property — Local value `val tableViewSelected = remember { PublishRelay<Any?>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `tableViewSelected` are at least declared; replace its type and add the real logic manually.
- **[Low]** backupOrRestoreActionRelay property — Local value `val backupOrRestoreActionRelay = remember { PublishRelay<BackupOrRestoreActionEnum>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `backupOrRestoreActionRelay` are at least declared; replace its type and add the real logic manually.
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
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** ContentResolver.openInputStream — `val actions = Pair(
            backupOrRestoreActionRelay.asObservable().filter…` was not translated: only `contentResolver.openInputStream(uri)?.use { it.readBytes() }` (Data) and `...use { BitmapFactory.decodeStream(it) }?.asImageBitmap()` (Image) read back as PhotosPickerItem.loadTransferable. The effect body was replaced by a comment; port it by hand.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Low]** Parser note — `tableViewSections.value.forEach { ... }` was written as a ForEach — verify the iteration.
- **[Medium]** Parser note — Conditional composable (`if (!header.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `items(section.items, ...)` was preserved structurally as ForEach — verify SwiftUI ForEach iteration semantics.
- **[Medium]** Parser note — Conditional composable (`if (!footer.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## NewServerViewControllerScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\NewServerViewControllerScreen.kt`)_

Generated: `NewServerViewControllerScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: NewServerViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `NewServerViewModel` (NewServerViewModel.swift), built by `NewServerViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Low]** snackbar property — Local value `val snackbar = remember { SnackbarHostState() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `snackbar` are at least declared; replace its type and add the real logic manually.
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Low]** addressTextFieldFocus property — Local value `val addressTextFieldFocus = remember { FocusRequester() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `addressTextFieldFocus` are at least declared; replace its type and add the real logic manually.
- **[Medium]** ScrollView view — Compose has no ScrollView wrapper; codegen adds Modifier.verticalScroll(rememberScrollState()) to the child Column — verify scroll axis.
- **[Low]** addressTextFieldField view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** OutlinedTextField -> TextField — Compose's OutlinedTextField(value:, onValueChange:, label:) was translated to SwiftUI's TextField(_:text:) — verify the binding writes back correctly and the label text matches (onValueChange's body wasn't re-parsed; only a plain `= it` assignment is assumed).
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Low]** .focusRequester modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .foregroundColor modifier — SwiftUI applies foregroundColor as a modifier; Compose usually takes color as a direct Text/Icon parameter — verify placement.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .contentShape modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Low]** Parser note — Parsing stopped partway through a composable body — the remainder was copied verbatim for manual review.
- **[Medium]** Parser note — Conditional composable (`if (addressTextFieldField.text != addressTextFieldText.value)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Low]** Parser note — `Modifier.verticalScroll(...)` on `VStack` was written as a ScrollView(.vertical) holding it.
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## NotificationViewScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\NotificationViewScreen.kt`)_

Generated: `NotificationViewScreenView.swift`

- **[Low]** TODO view — Not in OneNative's component catalog — copied through as-is.

## PermissionViewScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\PermissionViewScreen.kt`)_

Generated: `PermissionViewScreenView.swift`

- **[Low]** TODO view — Not in OneNative's component catalog — copied through as-is.

## RootTabViewScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\RootTabViewScreen.kt`)_

Generated: `RootTabViewScreenView.swift`

- **[Low]** TODO view — Not in OneNative's component catalog — copied through as-is.

## SectionViewController_iPadScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\SectionViewController_iPadScreen.kt`)_

Generated: `SectionViewControlleriPadScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: SectionViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `SectionViewModel` (SectionViewModel.swift), built by `SectionViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Low]** snackbar property — Local value `val snackbar = remember { SnackbarHostState() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `snackbar` are at least declared; replace its type and add the real logic manually.
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Low]** tableViewSelected property — Local value `val tableViewSelected = remember { PublishRelay<Any?>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `tableViewSelected` are at least declared; replace its type and add the real logic manually.
- **[Medium]** tableViewSections initial value — Swift has no `listOf(...)`/`arrayOf(...)` collection syntax — rewrote Kotlin's factory call to a bracket array literal `[e1, e2, ...]`; verify the element type is inferred correctly.
- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.labelLarge was mapped to .font(.subheadline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Low]** tableViewRow view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Low]** Parser note — `tableViewSections.value.forEach { ... }` was written as a ForEach — verify the iteration.
- **[Medium]** Parser note — Conditional composable (`if (!header.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `items(section.items, ...)` was preserved structurally as ForEach — verify SwiftUI ForEach iteration semantics.
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## ServerDetailViewScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\ServerDetailViewScreen.kt`)_

Generated: `ServerDetailViewScreenView.swift`

- **[Low]** TODO view — Not in OneNative's component catalog — copied through as-is.

## ServerListViewControllerScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\ServerListViewControllerScreen.kt`)_

Generated: `ServerListViewControllerScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: ServerListViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `ServerListViewModel` (ServerListViewModel.swift), built by `ServerListViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those).
- **[Low]** snackbar property — Local value `val snackbar = remember { SnackbarHostState() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `snackbar` are at least declared; replace its type and add the real logic manually.
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Low]** tableViewSelected property — Local value `val tableViewSelected = remember { PublishRelay<Any?>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `tableViewSelected` are at least declared; replace its type and add the real logic manually.
- **[Medium]** tableViewSections initial value — Swift has no `listOf(...)`/`arrayOf(...)` collection syntax — rewrote Kotlin's factory call to a bracket array literal `[e1, e2, ...]`; verify the element type is inferred correctly.
- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.labelLarge was mapped to .font(.subheadline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Low]** tableViewRow view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .onTapGesture modifier — Compose clickable also affects ripple/focus semantics not present in SwiftUI's onTapGesture — verify.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .contentShape modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Low]** Parser note — `tableViewSections.value.forEach { ... }` was written as a ForEach — verify the iteration.
- **[Medium]** Parser note — Conditional composable (`if (!header.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `items(section.items, ...)` was preserved structurally as ForEach — verify SwiftUI ForEach iteration semantics.
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## ServerListViewScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\ServerListViewScreen.kt`)_

Generated: `ServerListViewScreenView.swift`

- **[Low]** TODO view — Not in OneNative's component catalog — copied through as-is.

## ServerViewScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\ServerViewScreen.kt`)_

Generated: `ServerViewScreenView.swift`

- **[Low]** TODO view — Not in OneNative's component catalog — copied through as-is.

## SoundsViewControllerScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\SoundsViewControllerScreen.kt`)_

Generated: `SoundsViewControllerScreenView.swift`

- **[Medium]** viewModel: hiltViewModel() → @StateObject — `viewModel: SoundsViewModel = hiltViewModel()` is now a `@StateObject` owning the translated `SoundsViewModel` (SoundsViewModel.swift), built by `SoundsViewModel.make(...)`, which takes its dependencies from `AppDependencies` (Hilt/Koin wiring isn't translated — implement those). It needs `dependencies: Dependencies` — the view takes them as init parameters.
- **[Low]** snackbar property — Local value `val snackbar = remember { SnackbarHostState() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `snackbar` are at least declared; replace its type and add the real logic manually.
- **[Low]** scope property — Local value `val scope = rememberCoroutineScope()` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `scope` are at least declared; replace its type and add the real logic manually.
- **[Low]** uriHandler property — Local value `val uriHandler = LocalUriHandler.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `uriHandler` are at least declared; replace its type and add the real logic manually.
- **[Low]** focusManager property — Local value `val focusManager = LocalFocusManager.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `focusManager` are at least declared; replace its type and add the real logic manually.
- **[Low]** tableViewSelected property — Local value `val tableViewSelected = remember { PublishRelay<Any?>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `tableViewSelected` are at least declared; replace its type and add the real logic manually.
- **[Low]** tableViewDeleted property — Local value `val tableViewDeleted = remember { PublishRelay<Any?>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `tableViewDeleted` are at least declared; replace its type and add the real logic manually.
- **[Low]** importSoundActionRelay property — Local value `val importSoundActionRelay = remember { PublishRelay<URL>() }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `importSoundActionRelay` are at least declared; replace its type and add the real logic manually.
- **[Medium]** tableViewSections initial value — Swift has no `listOf(...)`/`arrayOf(...)` collection syntax — rewrote Kotlin's factory call to a bracket array literal `[e1, e2, ...]`; verify the element type is inferred correctly.
- **[Medium]** List view — SwiftUI List and Compose LazyColumn differ in built-in styling/separators — verify visual parity.
- **[Medium]** ForEach item identity — Compose's `items(..., key = { it.offset })` key selector was translated to `ForEach(..., id: \.offset)` — verify `offset` is Hashable and uniquely identifies each item.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Medium]** .font modifier — Compose's MaterialTheme.typography.labelLarge was mapped to .font(.subheadline) by visual role — the two type scales don't match point-for-point, verify the size/weight reads correctly.
- **[Low]** tableViewRow view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** Group wrapper — Compose's Group has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — nothing (Group has no rendering role of its own).
- **[Low]** tableViewSectionFooter view — Not in OneNative's component catalog — copied through as-is.
- **[Medium]** .fillMaxHeight modifier — Compose's Modifier.fillMaxHeight() was translated to SwiftUI's .frame(maxHeight: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** .fillMaxWidth modifier — Compose's Modifier.fillMaxWidth() was translated to SwiftUI's .frame(maxWidth: .infinity) — the standard "expand to fill available space" idiom on each platform; verify the surrounding layout (a Row/Column vs HStack/VStack) actually gives this view room to expand into.
- **[Medium]** Spacer view — SwiftUI Spacer fills remaining space implicitly; Compose Spacer needs Modifier.weight(1f) in a Row/Column to do the same — verify layout.
- **[Medium]** Button view — Compose's IconButton(onClick=){ Icon(...) } (a chromeless icon-only tap target, Compose's own idiom for a toolbar/inline icon action) was mapped to SwiftUI's equivalent idiom, an ordinary Button(action:){ Image(systemName:) } — a distinct catalog entry from the plain Button mapping above so its onClick argument still renames to action: (see AdjustPropsForSwift) without the two colliding.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Low]** .contentShape modifier — Not in OneNative's modifier catalog — copied through as-is; verify it is valid Swift.
- **[Medium]** .frame modifier — SwiftUI's frame(width:height:) was translated to size(width = ....dp, height = ....dp) with dp units appended automatically; alignment (if present) has no Modifier.size() equivalent and is dropped with its own note — verify the resulting layout matches.
- **[Medium]** LaunchedEffect -> .task — Compose's LaunchedEffect(Unit) was rewritten to SwiftUI's .task { ... } — verify this runs at the intended time (matches SwiftUI's .task/.onAppear semantics, both of which reverse-translate to this same Compose shape; picked .task since LaunchedEffect is already a coroutine scope, a closer structural match for likely-async bodies — switch to .onAppear manually if this body is purely synchronous).
- **[Low]** Parser note — `tableViewSections.value.forEachIndexed { ... }` was written as a ForEach — verify the iteration.
- **[Medium]** Parser note — Conditional composable (`if (!header.isNullOrEmpty())`) was preserved structurally — verify the condition and branches compile as translated.
- **[Medium]** Parser note — `items(section.items, ...)` was preserved structurally as ForEach — verify SwiftUI ForEach iteration semantics.
- **[Medium]** Parser note — Conditional composable (`if (sectionIndex == 0)`) was preserved structurally — verify the condition and branches compile as translated.
- **[Low]** Parser note — `TopAppBar` (a view of its own) was written as a row of its navigation icon, title and actions.

## WatchCachedImageScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\WatchCachedImageScreen.kt`)_

Generated: `WatchCachedImageScreenView.swift`

- **[Low]** TODO view — Not in OneNative's component catalog — copied through as-is.

## BarkSrcTheme  _(from `app\src\main\java\com\onenative\barksrc\ui\theme\Theme.kt`)_

Generated: `BarkSrcThemeView.swift`

- **[Medium]** content parameter — Compose's trailing-content-lambda parameter `content: @Composable () -> Unit` was recognized as this composable's own child-content builder — the struct was made generic (`<Content: View>`) with `content` declared `@ViewBuilder`; verify every call site now supplies a trailing closure (`BarkSrcThemeView { ... }`) instead of passing a value positionally.
- **[Low]** colorScheme property — Local value `val colorScheme = when {
        dynamicColor && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S -> {
            val context = LocalContext.current
            if (darkTheme) dynamicDarkColorScheme(context) else dynamicLightColorScheme(context)
        }
        darkTheme -> DarkColorScheme
        else -> LightColorScheme
    }` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `colorScheme` are at least declared; replace its type and add the real logic manually.
- **[Medium]** MaterialTheme wrapper — Compose's MaterialTheme has no SwiftUI equivalent wrapping view, so its content was unwrapped as-is — recreate its color scheme/typography with environment modifiers (.tint(), custom Font) manually.

## ArchiveSettingCellViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\ArchiveSettingCellViewModel.kt`)_

Generated: `ArchiveSettingCellViewModel.swift`

- **[Low]** ArchiveSettingCellViewModel: ViewModel → ObservableObject — `ArchiveSettingCellViewModel` (from app\src\main\java\com\onenative\barksrc\screens\ArchiveSettingCellViewModel.kt) was translated except: `on` (the type `BehaviorRelay` isn't a primitive, collection or type declared in the project). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## CryptoSettingViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\CryptoSettingViewModel.kt`)_

Generated: `CryptoSettingViewModel.swift`

- **[Low]** CryptoSettingViewModel: ViewModel → ObservableObject — `CryptoSettingViewModel` (from app\src\main\java\com\onenative\barksrc\screens\CryptoSettingViewModel.kt) was translated except: `transform()` (an overridden function); `preservingIv()` (an infix call or unknown operator `to`). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## HomeViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\HomeViewModel.kt`)_

Generated: `HomeViewModel.swift`

- **[Low]** HomeViewModel: ViewModel → ObservableObject — `HomeViewModel` (from app\src\main\java\com\onenative\barksrc\screens\HomeViewModel.kt) was translated except: `transform()` (an overridden function); `sendTestPush()` (the type `ExampleType` isn't a primitive, collection or type declared in the project); `makeTestRequest()` (the type `ExampleType` isn't a primitive, collection or type declared in the project); `makeExampleText()` (the type `ExampleType` isn't a primitive, collection or type declared in the project). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## MessageListViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageListViewModel.kt`)_

Generated: `MessageListViewModel.swift`

- **[Low]** MessageListViewModel: ViewModel → ObservableObject — `MessageListViewModel` (from app\src\main\java\com\onenative\barksrc\screens\MessageListViewModel.kt) was translated except: `type` (the type `MessageListType` isn't a primitive, collection or type declared in the project); `groups` (the type `Results` isn't a primitive, collection or type declared in the project); `results` (the type `Results` isn't a primitive, collection or type declared in the project); `errorAlert` (the type `PublishRelay` isn't a primitive, collection or type declared in the project); `getResults()` (the type `Results` isn't a primitive, collection or type declared in the project); `getGroups()` (the type `Results` isn't a primitive, collection or type declared in the project); `getMessages()` (the type `Results` isn't a primitive, collection or type declared in the project); `transform()` (an overridden function); `reloadResults()` (`is`); `getListNextPage()` (an infix call or unknown operator `until`); `getGroupNextPage()` (an infix call or unknown operator `until`); `getPage()` (`is`). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## MessageSettingsViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt`)_

Generated: `MessageSettingsViewModel.swift`

- **[Low]** MessageSettingsViewModel: ViewModel → ObservableObject — `MessageSettingsViewModel` (from app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt) was translated except: `transform()` (an overridden function). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## MutableTextCellViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\MutableTextCellViewModel.kt`)_

Generated: `MutableTextCellViewModel.swift`

- **[Low]** MutableTextCellViewModel: ViewModel → ObservableObject — `MutableTextCellViewModel` (from app\src\main\java\com\onenative\barksrc\screens\MutableTextCellViewModel.kt) was translated except: `text` (the type `Driver` isn't a primitive, collection or type declared in the project). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## NewServerViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\NewServerViewModel.kt`)_

Generated: `NewServerViewModel.swift`

- **[Low]** NewServerViewModel: ViewModel → ObservableObject — `NewServerViewModel` (from app\src\main\java\com\onenative\barksrc\screens\NewServerViewModel.kt) was translated except: `pop` (the call `PublishRelay(…)` isn't a function of this ViewModel, a dependency method, a project type or a supported stdlib function); `transform()` (an overridden function). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## SectionViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\SectionViewModeliPad.kt`)_

Generated: `SectionViewModel.swift`

- **[Low]** SectionViewModel: ViewModel → ObservableObject — `SectionViewModel` (from app\src\main\java\com\onenative\barksrc\screens\SectionViewModeliPad.kt) was translated except: `initSectionItems()` (the type `Observable` isn't a primitive, collection or type declared in the project); `transform()` (an overridden function). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## ServerListTableViewCellViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\ServerListTableViewCellViewModel.kt`)_

Generated: `ServerListTableViewCellViewModel.swift`

- **[Low]** ServerListTableViewCellViewModel: ViewModel → ObservableObject — `ServerListTableViewCellViewModel` (from app\src\main\java\com\onenative\barksrc\screens\ServerListTableViewCellViewModel.kt) was translated except: `name` (a property with no initializer); `key` (a property with no initializer); `state` (a property with no initializer); `init { }` (`this.name`). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## ServerListViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\ServerListViewModel.kt`)_

Generated: `ServerListViewModel.swift`

- **[Low]** ServerListViewModel: ViewModel → ObservableObject — `ServerListViewModel` (from app\src\main\java\com\onenative\barksrc\screens\ServerListViewModel.kt) was translated except: `serverStates` (the call `mutableMapOf(…)` isn't a function of this ViewModel, a dependency method, a project type or a supported stdlib function); `transform()` (an overridden function). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## SoundCellViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\SoundCellViewModel.kt`)_

Generated: `SoundCellViewModel.swift`

- **[Low]** SoundCellViewModel: ViewModel → ObservableObject — `SoundCellViewModel` (from app\src\main\java\com\onenative\barksrc\screens\SoundCellViewModel.kt) was translated except: `name` (the call `BehaviorRelay(…)` isn't a function of this ViewModel, a dependency method, a project type or a supported stdlib function); `duration` (the call `BehaviorRelay(…)` isn't a function of this ViewModel, a dependency method, a project type or a supported stdlib function); `copyNameAction` (the call `PublishRelay(…)` isn't a function of this ViewModel, a dependency method, a project type or a supported stdlib function); `playAction` (the call `PublishRelay(…)` isn't a function of this ViewModel, a dependency method, a project type or a supported stdlib function); `init { }` (the name `name` isn't a local, parameter or member of this ViewModel). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## SoundsViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\SoundsViewModel.kt`)_

Generated: `SoundsViewModel.swift`

- **[Low]** SoundsViewModel: ViewModel → ObservableObject — `SoundsViewModel` (from app\src\main\java\com\onenative\barksrc\screens\SoundsViewModel.kt) was translated except: `getSounds()` (the type `android.net.Uri` isn't a primitive, collection or type declared in the project); `getFilesInDirectory()` (the type `android.net.Uri` isn't a primitive, collection or type declared in the project); `transform()` (an overridden function). Each is a `fatalError` stub or a TODO comment with the Kotlin kept beside it (never guessed). Implement the dependency protocols and `AppDependencies` too. The class needs Xcode 14.3+ (Swift 5.8).

## ViewModelTypes  _(from ``)_

Generated: `ViewModelTypes.swift`

- **[Medium]** CryptoSettingFields: data class → struct — `CryptoSettingFields` (from app\src\main\java\com\onenative\barksrc\screens\Algorithm.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Dependencies: data class → struct — `Dependencies` (from app\src\main\java\com\onenative\barksrc\screens\CryptoSettingViewModel.kt) was declared as a Swift struct with its stored properties.

## AppDependencies  _(from ``)_

Generated: `AppDependencies.swift`

- **[Low]** AppDependencies: crashes when the screen opens — This app crashes when the screen opens: `AVURLAsset` (needed by `SoundCellViewModel`) is still a `fatalError` provider: no `@Binds`, `@Provides` or `@Inject constructor` provides `AVURLAsset`; `Server` (needed by `ServerListTableViewCellViewModel`) is still a `fatalError` provider: no `@Binds`, `@Provides` or `@Inject constructor` provides `Server`. Creating the ViewModel calls `fatalError`; implement each in AppDependencies.swift before running.

## Algorithm  _(from `app\src\main\java\com\onenative\barksrc\screens\Algorithm.kt`)_

Generated: `Algorithm.swift`

- **[Medium]** Algorithm: enum class → enum — `Algorithm` (from app\src\main\java\com\onenative\barksrc\screens\Algorithm.kt) was declared as a Swift enum with its cases and the raw type String.
- **[Medium]** AESCryptoModel: data class → struct — `AESCryptoModel` (from app\src\main\java\com\onenative\barksrc\screens\Algorithm.kt) was declared as a Swift struct; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: a companion object, init block, or nested type wasn't carried over.

## AppDatabase  _(from `app\src\main\java\com\onenative\barksrc\screens\AppDatabase.kt`)_

Generated: `AppDatabase.swift`

- **[Low]** Declaration not translated — `data class WatchGroup` wasn't translated — one of its constructor parameters (`@PrimaryKey(autoGenerate = true) val id: Long = 0`) isn't a recognized `val`/`var name: Type` shape

## BarkApi  _(from `app\src\main\java\com\onenative\barksrc\screens\BarkApi.kt`)_

Generated: `BarkApi.swift`

- **[Medium]** ping: data class → struct — `ping` (from app\src\main\java\com\onenative\barksrc\screens\BarkApi.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to BarkApi() weren't carried over — reverse interface translation isn't attempted by this pass.
- **[Medium]** register: data class → struct — `register` (from app\src\main\java\com\onenative\barksrc\screens\BarkApi.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to BarkApi() weren't carried over — reverse interface translation isn't attempted by this pass.

## BarkNavigationController  _(from `app\src\main\java\com\onenative\barksrc\screens\BarkNavigationController.kt`)_

Generated: `BarkNavigationController.swift`

- **[Medium]** TabPage: enum class → enum — `TabPage` (from app\src\main\java\com\onenative\barksrc\screens\BarkNavigationController.kt) was declared as a Swift enum with its cases and the raw type Int.

## BarkSettings  _(from `app\src\main\java\com\onenative\barksrc\screens\BarkSettings.kt`)_

Generated: `BarkSettings.swift`

- **[Medium]** BarkSettingKey: enum class → enum — `BarkSettingKey` (from app\src\main\java\com\onenative\barksrc\screens\BarkSettings.kt) was declared as a Swift enum with its cases and the raw type String.

## BKColor  _(from `app\src\main\java\com\onenative\barksrc\screens\BKColor.kt`)_

Generated: `BKColor.swift`

- **[Medium]** grey: enum class → enum — `grey` (from app\src\main\java\com\onenative\barksrc\screens\BKColor.kt) was declared as a Swift enum with its cases.
- **[Medium]** blue: enum class → enum — `blue` (from app\src\main\java\com\onenative\barksrc\screens\BKColor.kt) was declared as a Swift enum with its cases.
- **[Medium]** lightBlue: enum class → enum — `lightBlue` (from app\src\main\java\com\onenative\barksrc\screens\BKColor.kt) was declared as a Swift enum with its cases.
- **[Medium]** background: enum class → enum — `background` (from app\src\main\java\com\onenative\barksrc\screens\BKColor.kt) was declared as a Swift enum with its cases.
- **[Medium]** home: enum class → enum — `home` (from app\src\main\java\com\onenative\barksrc\screens\BKColor.kt) was declared as a Swift enum with its cases.

## CodeScanner  _(from `app\src\main\java\com\onenative\barksrc\screens\CodeScanner.kt`)_

Generated: `CodeScanner.swift`

- **[Medium]** CodeFormat: enum class → enum — `CodeFormat` (from app\src\main\java\com\onenative\barksrc\screens\CodeScanner.kt) was declared as a Swift enum with its cases.
- **[Medium]** ScanResult: data class → struct — `ScanResult` (from app\src\main\java\com\onenative\barksrc\screens\CodeScanner.kt) was declared as a Swift struct; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## CryptoSettingViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\CryptoSettingViewModel.kt`)_

Generated: `CryptoSettingViewModelModels.swift`

- **[Medium]** InitialTuple: data class → struct — `InitialTuple` (from app\src\main\java\com\onenative\barksrc\screens\CryptoSettingViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Input: data class → struct — `Input` (from app\src\main\java\com\onenative\barksrc\screens\CryptoSettingViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app\src\main\java\com\onenative\barksrc\screens\CryptoSettingViewModel.kt) was declared as a Swift struct with its stored properties.

## DocumentPicker  _(from `app\src\main\java\com\onenative\barksrc\screens\DocumentPicker.kt`)_

Generated: `DocumentPicker.swift`

- **[Medium]** PickedDocument: data class → struct — `PickedDocument` (from app\src\main\java\com\onenative\barksrc\screens\DocumentPicker.kt) was declared as a Swift struct with its stored properties.

## ErrorExtension  _(from `app\src\main\java\com\onenative\barksrc\screens\ErrorExtension.kt`)_

Generated: `ErrorExtension.swift`

- **[Medium]** Error: data class → struct — `Error` (from app\src\main\java\com\onenative\barksrc\screens\ErrorExtension.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to ApiError() weren't carried over — reverse interface translation isn't attempted by this pass.
- **[Medium]** AccountBanned: data class → struct — `AccountBanned` (from app\src\main\java\com\onenative\barksrc\screens\ErrorExtension.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to ApiError() weren't carried over — reverse interface translation isn't attempted by this pass.

## HomePermissionCard  _(from `app\src\main\java\com\onenative\barksrc\screens\HomePermissionCard.kt`)_

Generated: `HomePermissionCard.swift`

- **[Medium]** PermissionCardType: enum class → enum — `PermissionCardType` (from app\src\main\java\com\onenative\barksrc\screens\HomePermissionCard.kt) was declared as a Swift enum with its cases.

## HomeViewControllerScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\HomeViewControllerScreen.kt`)_

Generated: `HomeViewControllerScreen.swift`

- **[Medium]** MenuItemsItem: data class → struct — `MenuItemsItem` (from app\src\main\java\com\onenative\barksrc\screens\HomeViewControllerScreen.kt) was declared as a Swift struct with its stored properties.

## HomeViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\HomeViewModel.kt`)_

Generated: `HomeViewModelModels.swift`

- **[Medium]** Input: data class → struct — `Input` (from app\src\main\java\com\onenative\barksrc\screens\HomeViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app\src\main\java\com\onenative\barksrc\screens\HomeViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** ExampleType: enum class → enum — `ExampleType` (from app\src\main\java\com\onenative\barksrc\screens\HomeViewModel.kt) was declared as a Swift enum with its cases and the raw type Int.
- **[Medium]** ExampleParams: enum class → enum — `ExampleParams` (from app\src\main\java\com\onenative\barksrc\screens\HomeViewModel.kt) was declared as a Swift enum with its cases.

## Markdown  _(from `app\src\main\java\com\onenative\barksrc\screens\Markdown.kt`)_

Generated: `Markdown.swift`

- **[Medium]** Checkbox: enum class → enum — `Checkbox` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared as a Swift enum with its cases.

## MarkdownParser  _(from `app\src\main\java\com\onenative\barksrc\screens\MarkdownParser.kt`)_

Generated: `MarkdownParser.swift`

- **[Medium]** Configuration: data class → struct — `Configuration` (from app\src\main\java\com\onenative\barksrc\screens\MarkdownParser.kt) was declared as a Swift struct with its stored properties. Also: a companion object, init block, or nested type wasn't carried over.
- **[Low]** AttributedStringWalker: data class → struct — `AttributedStringWalker` (from app\src\main\java\com\onenative\barksrc\screens\MarkdownParser.kt) was declared in Swift, but these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: func visitDocument(document: Document) (the body uses a loop); func visitParagraph(paragraph: Paragraph) (the body uses a loop); func visitStrong(strong: Strong) (the body uses `try`/`catch`); func visitEmphasis(emphasis: Emphasis) (the body uses `try`/`catch`); func visitStrikethrough(strikethrough: Strikethrough) (the body uses `try`/`catch`); func visitLink(link: Link) (the body uses `try`/`catch`); func visitCodeBlock(codeBlock: CodeBlock) (a Kotlin collection-builder call (e.g. `listOf(...)`, `mapOf(...)`) with no Swift equivalent this pass translates); func visitHeading(heading: Heading) (the body uses `try`/`catch`); func visitBlockQuote(blockQuote: BlockQuote) (the body uses `try`/`catch`); func visitOrderedList(orderedList: OrderedList) (the body uses a loop); func visitUnorderedList(unorderedList: UnorderedList) (the body uses a loop); func visitListItem(listItem: ListItem) (the body uses `try`/`catch`); func visitImage(image: Image) (the body uses `try`/`catch`). Also: `attributes`'s default value (`mutableMapOf()`) wasn't carried over — a Kotlin collection-builder call (e.g. `listOf(...)`, `mapOf(...)`) with no Swift equivalent this pass translates; it has no default in Swift, pass it explicitly; its conformance(s) to MarkupWalker weren't carried over — reverse interface translation isn't attempted by this pass; `attributedString` wasn't carried over — a member with no type annotation isn't a recognized shape; `type` wasn't carried over — a stored property declared outside the primary constructor isn't attempted by this pass; a companion object, init block, or nested type wasn't carried over.

## MarkdownSupport  _(from `app\src\main\java\com\onenative\barksrc\screens\MarkdownSupport.kt`)_

Generated: `MarkdownSupport.swift`

- **[Medium]** WatchNotificationCategory: enum class → enum — `WatchNotificationCategory` (from app\src\main\java\com\onenative\barksrc\screens\MarkdownSupport.kt) was declared as a Swift enum with its cases.
- **[Medium]** MarkdownText: enum class → enum — `MarkdownText` (from app\src\main\java\com\onenative\barksrc\screens\MarkdownSupport.kt) was declared as a Swift enum with its cases.

## Message  _(from `app\src\main\java\com\onenative\barksrc\screens\Message.kt`)_

Generated: `Message.swift`

- **[Medium]** BodyType: enum class → enum — `BodyType` (from app\src\main\java\com\onenative\barksrc\screens\Message.kt) was declared as a Swift enum with its cases and the raw type String.

## MessageDeleteTimeRange  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageDeleteTimeRange.kt`)_

Generated: `MessageDeleteTimeRange.swift`

- **[Medium]** MessageDeleteTimeRange: enum class → enum — `MessageDeleteTimeRange` (from app\src\main\java\com\onenative\barksrc\screens\MessageDeleteTimeRange.kt) was declared as a Swift enum with its cases.

## MessageDeletionCoordinator  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageDeletionCoordinator.kt`)_

Generated: `MessageDeletionCoordinator.swift`

- **[Medium]** MessageDeletionCoordinator: enum class → enum — `MessageDeletionCoordinator` (from app\src\main\java\com\onenative\barksrc\screens\MessageDeletionCoordinator.kt) was declared as a Swift enum with its cases.

## MessageItem  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageItem.kt`)_

Generated: `MessageItem.swift`

- **[Medium]** MessageItem: data class → struct — `MessageItem` (from app\src\main\java\com\onenative\barksrc\screens\MessageItem.kt) was declared as a Swift struct with its stored properties. Also: a companion object, init block, or nested type wasn't carried over.

## MessageItemModel  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageItemModel.kt`)_

Generated: `MessageItemModel.swift`

- **[Medium]** MessageListCellDateStyle: enum class → enum — `MessageListCellDateStyle` (from app\src\main\java\com\onenative\barksrc\screens\MessageItemModel.kt) was declared as a Swift enum with its cases.

## MessageListViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageListViewModel.kt`)_

Generated: `MessageListViewModelModels.swift`

- **[Medium]** MessageListType: enum class → enum — `MessageListType` (from app\src\main\java\com\onenative\barksrc\screens\MessageListViewModel.kt) was declared as a Swift enum with its cases and the raw type Int.
- **[Medium]** Input: data class → struct — `Input` (from app\src\main\java\com\onenative\barksrc\screens\MessageListViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app\src\main\java\com\onenative\barksrc\screens\MessageListViewModel.kt) was declared as a Swift struct with its stored properties.

## MessageSection  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageSection.kt`)_

Generated: `MessageSection.swift`

- **[Medium]** MessageSection: data class → struct — `MessageSection` (from app\src\main\java\com\onenative\barksrc\screens\MessageSection.kt) was declared as a Swift struct with its stored properties.

## MessageSettingsViewControllerScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewControllerScreen.kt`)_

Generated: `MessageSettingsViewControllerScreen.swift`

- **[Medium]** import: data class → struct — `import` (from app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewControllerScreen.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to BackupOrRestoreActionEnum() weren't carried over — reverse interface translation isn't attempted by this pass.

## MessageSettingsViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt`)_

Generated: `MessageSettingsViewModelModels.swift`

- **[Medium]** label: data class → struct — `label` (from app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to MessageSettingItem() weren't carried over — reverse interface translation isn't attempted by this pass.
- **[Medium]** archiveSetting: data class → struct — `archiveSetting` (from app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to MessageSettingItem() weren't carried over — reverse interface translation isn't attempted by this pass.
- **[Medium]** detail: data class → struct — `detail` (from app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to MessageSettingItem() weren't carried over — reverse interface translation isn't attempted by this pass.
- **[Medium]** backup: data class → struct — `backup` (from app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to MessageSettingItem() weren't carried over — reverse interface translation isn't attempted by this pass.
- **[Medium]** deviceToken: data class → struct — `deviceToken` (from app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to MessageSettingItem() weren't carried over — reverse interface translation isn't attempted by this pass.
- **[Medium]** spacer: data class → struct — `spacer` (from app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to MessageSettingItem() weren't carried over — reverse interface translation isn't attempted by this pass.
- **[Medium]** donate: data class → struct — `donate` (from app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to MessageSettingItem() weren't carried over — reverse interface translation isn't attempted by this pass.
- **[Medium]** MessageSettingSection: data class → struct — `MessageSettingSection` (from app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Input: data class → struct — `Input` (from app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt) was declared as a Swift struct with its stored properties.

## MessageStore  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageStore.kt`)_

Generated: `MessageStore.swift`

- **[Medium]** PageCursor: data class → struct — `PageCursor` (from app\src\main\java\com\onenative\barksrc\screens\MessageStore.kt) was declared as a Swift struct with its stored properties.

## MJRefreshRx  _(from `app\src\main\java\com\onenative\barksrc\screens\MJRefreshRx.kt`)_

Generated: `MJRefreshRx.swift`

- **[Medium]** MJRefreshAction: enum class → enum — `MJRefreshAction` (from app\src\main\java\com\onenative\barksrc\screens\MJRefreshRx.kt) was declared as a Swift enum with its cases.

## NewServerViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\NewServerViewModel.kt`)_

Generated: `NewServerViewModelModels.swift`

- **[Medium]** Input: data class → struct — `Input` (from app\src\main\java\com\onenative\barksrc\screens\NewServerViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app\src\main\java\com\onenative\barksrc\screens\NewServerViewModel.kt) was declared as a Swift struct with its stored properties.

## PhoneSyncManager  _(from `app\src\main\java\com\onenative\barksrc\screens\PhoneSyncManager.kt`)_

Generated: `PhoneSyncManager.swift`

- **[Medium]** Key: enum class → enum — `Key` (from app\src\main\java\com\onenative\barksrc\screens\PhoneSyncManager.kt) was declared as a Swift enum with its cases.

## PushResponse  _(from `app\src\main\java\com\onenative\barksrc\screens\PushResponse.kt`)_

Generated: `PushResponse.swift`

- **[Medium]** PushResponse: data class → struct — `PushResponse` (from app\src\main\java\com\onenative\barksrc\screens\PushResponse.kt) was declared as a Swift struct with its stored properties.

## QRCodeGenerator  _(from `app\src\main\java\com\onenative\barksrc\screens\QRCodeGenerator.kt`)_

Generated: `QRCodeGenerator.swift`

- **[Medium]** QRCodeGenerator: enum class → enum — `QRCodeGenerator` (from app\src\main\java\com\onenative\barksrc\screens\QRCodeGenerator.kt) was declared as a Swift enum with its cases.

## RootTabViewScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\RootTabViewScreen.kt`)_

Generated: `RootTabViewScreen.swift`

- **[Medium]** WatchTab: enum class → enum — `WatchTab` (from app\src\main\java\com\onenative\barksrc\screens\RootTabViewScreen.kt) was declared as a Swift enum with its cases and the raw type String.

## SectionViewModeliPad  _(from `app\src\main\java\com\onenative\barksrc\screens\SectionViewModeliPad.kt`)_

Generated: `SectionViewModeliPad.swift`

- **[Medium]** SectionItem: data class → struct — `SectionItem` (from app\src\main\java\com\onenative\barksrc\screens\SectionViewModeliPad.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Input: data class → struct — `Input` (from app\src\main\java\com\onenative\barksrc\screens\SectionViewModeliPad.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app\src\main\java\com\onenative\barksrc\screens\SectionViewModeliPad.kt) was declared as a Swift struct with its stored properties.

## ServerListViewControllerScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\ServerListViewControllerScreen.kt`)_

Generated: `ServerListViewControllerScreen.swift`

- **[Medium]** reset: data class → struct — `reset` (from app\src\main\java\com\onenative\barksrc\screens\ServerListViewControllerScreen.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to ServerActionType() weren't carried over — reverse interface translation isn't attempted by this pass.
- **[Medium]** setName: data class → struct — `setName` (from app\src\main\java\com\onenative\barksrc\screens\ServerListViewControllerScreen.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to ServerActionType() weren't carried over — reverse interface translation isn't attempted by this pass.

## ServerListViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\ServerListViewModel.kt`)_

Generated: `ServerListViewModelModels.swift`

- **[Medium]** Input: data class → struct — `Input` (from app\src\main\java\com\onenative\barksrc\screens\ServerListViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app\src\main\java\com\onenative\barksrc\screens\ServerListViewModel.kt) was declared as a Swift struct with its stored properties.

## ServerManager  _(from `app\src\main\java\com\onenative\barksrc\screens\ServerManager.kt`)_

Generated: `ServerManager.swift`

- **[Medium]** CodingKeys: enum class → enum — `CodingKeys` (from app\src\main\java\com\onenative\barksrc\screens\ServerManager.kt) was declared as a Swift enum with its cases and the raw type String.

## ServerStore  _(from `app\src\main\java\com\onenative\barksrc\screens\ServerStore.kt`)_

Generated: `ServerStore.swift`

- **[Medium]** failed: data class → struct — `failed` (from app\src\main\java\com\onenative\barksrc\screens\ServerStore.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to TestResult() weren't carried over — reverse interface translation isn't attempted by this pass.

## SoundsViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\SoundsViewModel.kt`)_

Generated: `SoundsViewModelModels.swift`

- **[Medium]** sound: data class → struct — `sound` (from app\src\main\java\com\onenative\barksrc\screens\SoundsViewModel.kt) was declared as a Swift struct with its stored properties. Also: its conformance(s) to SoundItem() weren't carried over — reverse interface translation isn't attempted by this pass.
- **[Medium]** Input: data class → struct — `Input` (from app\src\main\java\com\onenative\barksrc\screens\SoundsViewModel.kt) was declared as a Swift struct with its stored properties.
- **[Medium]** Output: data class → struct — `Output` (from app\src\main\java\com\onenative\barksrc\screens\SoundsViewModel.kt) was declared as a Swift struct with its stored properties.

## UINavigationItemExtension  _(from `app\src\main\java\com\onenative\barksrc\screens\UINavigationItemExtension.kt`)_

Generated: `UINavigationItemExtension.swift`

- **[Medium]** UINavigationItemPosition: enum class → enum — `UINavigationItemPosition` (from app\src\main\java\com\onenative\barksrc\screens\UINavigationItemExtension.kt) was declared as a Swift enum with its cases.

## WatchImageCache  _(from `app\src\main\java\com\onenative\barksrc\screens\WatchImageCache.kt`)_

Generated: `WatchImageCache.swift`

- **[Medium]** WatchImageCache: enum class → enum — `WatchImageCache` (from app\src\main\java\com\onenative\barksrc\screens\WatchImageCache.kt) was declared as a Swift enum with its cases.

## WatchSyncManager  _(from `app\src\main\java\com\onenative\barksrc\screens\WatchSyncManager.kt`)_

Generated: `WatchSyncManager.swift`

- **[Medium]** Key: enum class → enum — `Key` (from app\src\main\java\com\onenative\barksrc\screens\WatchSyncManager.kt) was declared as a Swift enum with its cases.

## WatchSyncProtocol  _(from `app\src\main\java\com\onenative\barksrc\screens\WatchSyncProtocol.kt`)_

Generated: `WatchSyncProtocol.swift`

- **[Medium]** WatchSyncRequest: enum class → enum — `WatchSyncRequest` (from app\src\main\java\com\onenative\barksrc\screens\WatchSyncProtocol.kt) was declared as a Swift enum with its cases and the raw type String.
- **[Medium]** WatchSyncAction: enum class → enum — `WatchSyncAction` (from app\src\main\java\com\onenative\barksrc\screens\WatchSyncProtocol.kt) was declared as a Swift enum with its cases and the raw type String.

## WidgetHistoryModels  _(from `app\src\main\java\com\onenative\barksrc\screens\WidgetHistoryModels.kt`)_

Generated: `WidgetHistoryModels.swift`

- **[Medium]** WidgetHistoryConstants: enum class → enum — `WidgetHistoryConstants` (from app\src\main\java\com\onenative\barksrc\screens\WidgetHistoryModels.kt) was declared as a Swift enum with its cases.
- **[Medium]** WidgetHistoryMessage: data class → struct — `WidgetHistoryMessage` (from app\src\main\java\com\onenative\barksrc\screens\WidgetHistoryModels.kt) was declared as a Swift struct with its stored properties. Also: a companion object, init block, or nested type wasn't carried over.
- **[Low]** WidgetHistorySnapshot: data class → struct — `WidgetHistorySnapshot` (from app\src\main\java\com\onenative\barksrc\screens\WidgetHistoryModels.kt) was declared in Swift, but these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: var availableGroups: [String] (an `if`/`when` shape this translator doesn't recognize (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported)).

## BKColor  _(from `app\src\main\java\com\onenative\barksrc\screens\BKColor.kt`)_

Generated: `BKColorClasses.swift`

- **[Low]** BKColor: class → class — `BKColor` (from app\src\main\java\com\onenative\barksrc\screens\BKColor.kt) was declared in Swift because the generated Swift refers to it. Also: `white` wasn't carried over — its type is neither written nor a literal; `black` wasn't carried over — its type is neither written nor a literal; a companion object, init block or nested type wasn't carried over.

## Markdown  _(from `app\src\main\java\com\onenative\barksrc\screens\Markdown.kt`)_

Generated: `MarkdownClasses.swift`

- **[Low]** BlockQuote: class → class — `BlockQuote` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** CodeBlock: class → class — `CodeBlock` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it; these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: var code: String (the expression uses a `when` expression). Also: its supertype(s) Markup weren't carried over.
- **[Low]** Document: class → class — `Document` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** Emphasis: class → class — `Emphasis` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** Heading: class → class — `Heading` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** Image: class → class — `Image` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** InlineCode: class → class — `InlineCode` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** LineBreak: class → class — `LineBreak` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** Link: class → class — `Link` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** ListItem: class → class — `ListItem` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it; these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: var checkbox: Checkbox? (the expression uses an `if` expression). Also: its supertype(s) Markup weren't carried over; a companion object, init block or nested type wasn't carried over.
- **[Low]** OrderedList: class → class — `OrderedList` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** Paragraph: class → class — `Paragraph` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** SoftBreak: class → class — `SoftBreak` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** Strikethrough: class → class — `Strikethrough` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** Strong: class → class — `Strong` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** Text: class → class — `Text` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.
- **[Low]** UnorderedList: class → class — `UnorderedList` (from app\src\main\java\com\onenative\barksrc\screens\Markdown.kt) was declared in Swift because the generated Swift refers to it. Also: its supertype(s) Markup weren't carried over.

## Client  _(from `app\src\main\java\com\onenative\barksrc\screens\Client.kt`)_

Generated: `ClientClasses.swift`

- **[Low]** Client: class → class — `Client` (from app\src\main\java\com\onenative\barksrc\screens\Client.kt) was declared in Swift because the generated Swift refers to it; these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: func openUrl(_ url: URL) (a Kotlin collection-builder call (e.g. `listOf(...)`, `mapOf(...)`) with no Swift equivalent this pass translates). Also: a companion object, init block or nested type wasn't carried over.

## CodeHighlighter  _(from `app\src\main\java\com\onenative\barksrc\screens\CodeHighlighter.kt`)_

Generated: `CodeHighlighterClasses.swift`

- **[Low]** CodeHighlighter: object → enum of static members — `CodeHighlighter` (from app\src\main\java\com\onenative\barksrc\screens\CodeHighlighter.kt) was declared in Swift because the generated Swift refers to it; these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: func highlight(_ text: String) -> String (the expression uses a local declaration (this isn't a single expression)).

## CodeScanner  _(from `app\src\main\java\com\onenative\barksrc\screens\CodeScanner.kt`)_

Generated: `CodeScannerClasses.swift`

- **[Low]** CodeScanner: object → enum of static members — `CodeScanner` (from app\src\main\java\com\onenative\barksrc\screens\CodeScanner.kt) was declared in Swift because the generated Swift refers to it; these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: func constantOf(_ format: CodeFormat) -> Int (the expression uses a `when` expression); func scan(_ formats: [CodeFormat] = [CodeFormat.Qr]) -> ScanResult (the expression uses an `if` expression).

## DocumentPicker  _(from `app\src\main\java\com\onenative\barksrc\screens\DocumentPicker.kt`)_

Generated: `DocumentPickerClasses.swift`

- **[Low]** DocumentPicker: object → enum of static members — `DocumentPicker` (from app\src\main\java\com\onenative\barksrc\screens\DocumentPicker.kt) was declared in Swift because the generated Swift refers to it; these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: func displayName(_ host: ComponentActivity, _ uri: Uri) -> String (the expression uses an `if` expression); func open(_ mimeTypes: Array<String>) -> PickedDocument? (the body uses `try`/`catch`); func create(_ name: String, _ mimeType: String, _ text: String) -> Bool (the body uses `try`/`catch`). Also: a companion object, init block or nested type wasn't carried over.

## MarkdownParser  _(from `app\src\main\java\com\onenative\barksrc\screens\MarkdownParser.kt`)_

Generated: `MarkdownParserClasses.swift`

- **[Low]** MarkdownParser: class → class — `MarkdownParser` (from app\src\main\java\com\onenative\barksrc\screens\MarkdownParser.kt) was declared in Swift because the generated Swift refers to it. Also: `baseFont`'s default value (`UIFont.preferredFont(ofSize = 14), val baseColor: UIColor = BKColor.grey.darken4, val linkColor: UIColor = BKColor.blue.base, val codeTextColor: UIColor = BKColor.blue.base, val codeBackgroundColor: UIColor = BKColor.grey.lighten4, val codeBlockTextColor: UIColor = BKColor.grey.darken4, val quoteColor: UIColor = BKColor.grey.base) {`) wasn't carried over — the expression uses a local declaration (this isn't a single expression); it has no default in Swift, pass it explicitly.

## MessageItemModel  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageItemModel.kt`)_

Generated: `MessageItemModelClasses.swift`

- **[Low]** MessageItemModel: class → class — `MessageItemModel` (from app\src\main\java\com\onenative\barksrc\screens\MessageItemModel.kt) was declared in Swift because the generated Swift refers to it; these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: func dateStyleDidSet() (an `if`/`when` shape this translator doesn't recognize (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported)). Also: a companion object, init block or nested type wasn't carried over.

## MessageSettingsViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt`)_

Generated: `MessageSettingsViewModelClasses.swift`

- **[Medium]** MessageSettingItem: sealed class → enum — `MessageSettingItem` (from app\src\main\java\com\onenative\barksrc\screens\MessageSettingsViewModel.kt) was declared in Swift because the generated Swift refers to it.

## ServerManager  _(from `app\src\main\java\com\onenative\barksrc\screens\ServerManager.kt`)_

Generated: `ServerManagerClasses.swift`

- **[Low]** Server: class → class — `Server` (from app\src\main\java\com\onenative\barksrc\screens\ServerManager.kt) was declared in Swift because the generated Swift refers to it; these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: var host: String (a JVM/Android-platform-qualified reference (e.g. `java.util.X`, `android.Y`) with no Swift equivalent). Also: a companion object, init block or nested type wasn't carried over.
- **[Low]** ServerManager: class → class — `ServerManager` (from app\src\main\java\com\onenative\barksrc\screens\ServerManager.kt) was declared in Swift because the generated Swift refers to it; these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: func setCurrentServer(_ serverId: String) (an `if`/`when` shape this translator doesn't recognize (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported)); func syncAllServers(_ deviceToken: String? = nil) (the body uses `try`/`catch`). Also: a companion object, init block or nested type wasn't carried over.
- **[Medium]** defaultServer: top-level val → let — `defaultServer` (from app\src\main\java\com\onenative\barksrc\screens\ServerManager.kt) was declared in Swift because the generated Swift refers to it.

## ServerListViewControllerScreen  _(from `app\src\main\java\com\onenative\barksrc\screens\ServerListViewControllerScreen.kt`)_

Generated: `ServerListViewControllerScreenClasses.swift`

- **[Medium]** ServerActionType: sealed class → enum — `ServerActionType` (from app\src\main\java\com\onenative\barksrc\screens\ServerListViewControllerScreen.kt) was declared in Swift because the generated Swift refers to it.

## SoundsViewModel  _(from `app\src\main\java\com\onenative\barksrc\screens\SoundsViewModel.kt`)_

Generated: `SoundsViewModelClasses.swift`

- **[Medium]** SoundItem: sealed class → enum — `SoundItem` (from app\src\main\java\com\onenative\barksrc\screens\SoundsViewModel.kt) was declared in Swift because the generated Swift refers to it.

## HUD  _(from `app\src\main\java\com\onenative\barksrc\screens\HUD.kt`)_

Generated: `HUDClasses.swift`

- **[Medium]** HUDError: top-level function → func — `HUDError` (from app\src\main\java\com\onenative\barksrc\screens\HUD.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.
- **[Medium]** HUDSuccess: top-level function → func — `HUDSuccess` (from app\src\main\java\com\onenative\barksrc\screens\HUD.kt) was declared in Swift because the generated Swift calls it; its body was translated statement by statement — verify behavior.
- **[Medium]** ProgressHUD: class → class — `ProgressHUD` (from app\src\main\java\com\onenative\barksrc\screens\HUD.kt) was declared in Swift because the generated Swift refers to it.

## ErrorExtension  _(from `app\src\main\java\com\onenative\barksrc\screens\ErrorExtension.kt`)_

Generated: `ErrorExtensionClasses.swift`

- **[Medium]** ApiError: sealed class → enum — `ApiError` (from app\src\main\java\com\onenative\barksrc\screens\ErrorExtension.kt) was declared in Swift because the generated Swift refers to it.

## BarkNavigationController  _(from `app\src\main\java\com\onenative\barksrc\screens\BarkNavigationController.kt`)_

Generated: `BarkNavigationControllerClasses.swift`

- **[Medium]** BarkSnackbarController: class → class — `BarkSnackbarController` (from app\src\main\java\com\onenative\barksrc\screens\BarkNavigationController.kt) was declared in Swift because the generated Swift refers to it.
- **[Low]** StateRestoringTabBarContr: class → class — `StateRestoringTabBarContr` (from app\src\main\java\com\onenative\barksrc\screens\BarkNavigationController.kt) was declared in Swift because the generated Swift refers to it. Also: a companion object, init block or nested type wasn't carried over.

## Message  _(from `app\src\main\java\com\onenative\barksrc\screens\Message.kt`)_

Generated: `MessageClasses.swift`

- **[Low]** Message: class → class — `Message` (from app\src\main\java\com\onenative\barksrc\screens\Message.kt) was declared in Swift because the generated Swift refers to it. Also: `id` wasn't carried over — its type is neither written nor a literal; a companion object, init block or nested type wasn't carried over.

## BarkSettings  _(from `app\src\main\java\com\onenative\barksrc\screens\BarkSettings.kt`)_

Generated: `BarkSettingsClasses.swift`

- **[Medium]** Settings: top-level val → let — `Settings` (from app\src\main\java\com\onenative\barksrc\screens\BarkSettings.kt) was declared in Swift because the generated Swift refers to it.
- **[Low]** BarkSettings: class → class — `BarkSettings` (from app\src\main\java\com\onenative\barksrc\screens\BarkSettings.kt) was declared in Swift because the generated Swift refers to it; these members couldn't be translated and are `fatalError(...)` stubs with the Kotlin kept in a comment: func get(_ key: String) -> String? (a JVM/Android-platform-qualified reference (e.g. `java.util.X`, `android.Y`) with no Swift equivalent); func set(_ key: String, _ newValue: String?) (an expression body whose type Kotlin infers); func get(_ key: BarkSettingKey) -> String? (a JVM/Android-platform-qualified reference (e.g. `java.util.X`, `android.Y`) with no Swift equivalent); func set(_ key: BarkSettingKey, _ newValue: String?) (an expression body whose type Kotlin infers). Also: `getAs` wasn't carried over — a generic method isn't attempted by this pass; `set` has an expression body with no declared type: it is written as returning nothing, with a stub body; `set` wasn't carried over — a generic method isn't attempted by this pass; `getAs` wasn't carried over — a generic method isn't attempted by this pass; `set` has an expression body with no declared type: it is written as returning nothing, with a stub body; `set` wasn't carried over — a generic method isn't attempted by this pass.

## OneNativeComposeState  _(from ``)_

Generated: `OneNativeComposeState.swift`

- **[Low]** Compose state holders -> OneNativeComposeState.swift — The app keeps Compose's state holders (LazyListState, DrawerState, TopAppBarState, a top app bar's scroll behavior); OneNativeComposeState.swift gives them in Swift so the code that holds, passes and reads them keeps its shape. They only hold values: SwiftUI's List does not scroll to `firstVisibleItemIndex`, a drawer is not opened by `drawerState.open()`, and the navigation bar collapses on its own. Connect each one to its SwiftUI counterpart (ScrollViewReader, a presented sidebar, the toolbar) where the app relies on it.

## KotlinExtensions  _(from ``)_

Generated: `KotlinExtensions.swift`

- **[Medium]** Collection extensions -> KotlinExtensions.swift — The project's extension functions on Kotlin collections (IllegalStateException) are methods of extensions of the Swift collections.

