# OneNative Conversion Report

Target platform: **Android**
Screens converted: **110**
Of these, **7** have a screen the app can open; the other **103** are model, helper or controller-class files whose UI was not translated.
Screens found but not yet supported: **15**

## Found but not yet supported

OneNative saw these files and recognized what they are, but doesn't translate them yet — nothing was generated for them (they were not silently skipped; see `LOW_CONFIDENCE_CASES.md`, item H8, for the roadmap):

- `Controller/BaseViewController.swift` (**BaseViewController**) — UIKit UIViewController screen — OneNative doesn't translate the imperative UIKit view layer yet (programmatic/Auto-Layout view code is out of scope for now). See LOW_CONFIDENCE_CASES.md, item H8, for the roadmap.
- `Controller/CryptoSettingController.swift` (**CryptoSettingController**) — UIKit UIViewController screen — OneNative doesn't translate the imperative UIKit view layer yet (programmatic/Auto-Layout view code is out of scope for now). See LOW_CONFIDENCE_CASES.md, item H8, for the roadmap.
- `Controller/HomeViewController.swift` (**HomeViewController**) — UIKit UIViewController screen — OneNative doesn't translate the imperative UIKit view layer yet (programmatic/Auto-Layout view code is out of scope for now). See LOW_CONFIDENCE_CASES.md, item H8, for the roadmap.
- `Controller/MessageListViewController.swift` (**MessageListViewController**) — UIKit UIViewController screen — OneNative doesn't translate the imperative UIKit view layer yet (programmatic/Auto-Layout view code is out of scope for now). See LOW_CONFIDENCE_CASES.md, item H8, for the roadmap.
- `Controller/MessageSettingsViewController.swift` (**MessageSettingsViewController**) — UIKit UIViewController screen — OneNative doesn't translate the imperative UIKit view layer yet (programmatic/Auto-Layout view code is out of scope for now). See LOW_CONFIDENCE_CASES.md, item H8, for the roadmap.
- `Controller/NewServerViewController.swift` (**NewServerViewController**) — UIKit UIViewController screen — OneNative doesn't translate the imperative UIKit view layer yet (programmatic/Auto-Layout view code is out of scope for now). See LOW_CONFIDENCE_CASES.md, item H8, for the roadmap.
- `Controller/PushQRCodeViewController.swift` (**PushQRCodeViewController**) — UIKit UIViewController screen — OneNative doesn't translate the imperative UIKit view layer yet (programmatic/Auto-Layout view code is out of scope for now). See LOW_CONFIDENCE_CASES.md, item H8, for the roadmap.
- `Controller/QRScannerViewController.swift` (**QRScannerViewController**) — UIKit UIViewController screen — OneNative doesn't translate the imperative UIKit view layer yet (programmatic/Auto-Layout view code is out of scope for now). See LOW_CONFIDENCE_CASES.md, item H8, for the roadmap.
- `Controller/SectionViewController-iPad.swift` (**SectionViewController_iPad**) — UIKit UIViewController screen — OneNative doesn't translate the imperative UIKit view layer yet (programmatic/Auto-Layout view code is out of scope for now). See LOW_CONFIDENCE_CASES.md, item H8, for the roadmap.
- `Controller/ServerListViewController.swift` (**ServerListViewController**) — UIKit UIViewController screen — OneNative doesn't translate the imperative UIKit view layer yet (programmatic/Auto-Layout view code is out of scope for now). See LOW_CONFIDENCE_CASES.md, item H8, for the roadmap.
- `Controller/SoundsViewController.swift` (**SoundsViewController**) — UIKit UIViewController screen — OneNative doesn't translate the imperative UIKit view layer yet (programmatic/Auto-Layout view code is out of scope for now). See LOW_CONFIDENCE_CASES.md, item H8, for the roadmap.
- `Bark/Intents/PushToCurrentIntent.swift` (**PushToCurrentIntent**) — AppIntent — a Siri Shortcuts/Spotlight-actionable App Intent (iOS 16+). When converting to Android, an intent whose perform() opens a screen (`router.path.append(.route(param))`) is translated to an App Shortcut (see the report's "AppIntent -> App Shortcuts" section); any other perform() body — and Assistant App Actions / Siri phrases — needs manual porting. See .scratch/translation-gaps/issues/43-app-intents-siri-spotlight-navigation-unimplemented.md.
- `Bark/Intents/PushToOtherIntent.swift` (**PushToOtherIntent**) — AppIntent — a Siri Shortcuts/Spotlight-actionable App Intent (iOS 16+). When converting to Android, an intent whose perform() opens a screen (`router.path.append(.route(param))`) is translated to an App Shortcut (see the report's "AppIntent -> App Shortcuts" section); any other perform() body — and Assistant App Actions / Siri phrases — needs manual porting. See .scratch/translation-gaps/issues/43-app-intents-siri-spotlight-navigation-unimplemented.md.
- `Bark/Base.lproj/LaunchScreen.storyboard` (**LaunchScreen**) — Storyboard file — OneNative opened and parsed this file's XML, but its scene's view hierarchy or constraints fall outside the bounded shape H8c currently supports (a single scene, a whitelisted set of plain view types, no nested subview containers, and anchor-style constraints only). See LOW_CONFIDENCE_CASES.md, item H8, for exactly what's in and out of bounds.
- `View/BKDropDownCell.xib` (**BKDropDownCell**) — XIB not converted: File's Owner has no custom class, so there is no screen name to generate; <tableViewCell> object (cell XIBs and other top-level objects are not translated; they need table/collection adapters); expected exactly one top-level view, found 0

## App lifecycle (AppDelegate/SceneDelegate)

Recognized `AppDelegate`/`SceneDelegate` app-launch and foreground/background events — merged into `Application.kt`/`MainActivity.kt` rather than a per-screen file (see `LOW_CONFIDENCE_CASES.md`, item J1):

- **[Low]** App lifecycle: AppDelegate.application(_:didFinishLaunchingWithOptions:) — Couldn't be translated and is a TODO(...) body with the Swift kept in a comment — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`).
- **[Low]** App lifecycle: SceneDelegate.sceneWillEnterForeground — Couldn't be translated and is a TODO(...) body with the Swift kept in a comment — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`).
- **[Low]** App lifecycle: not mapped — SceneDelegate.scene(_:willConnectTo:options:) — carries UIScene/UIWindowScene setup with no Android equivalent; not translated (LOW_CONFIDENCE_CASES.md, item J1).

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** Notification routing (UNUserNotificationCenterDelegate.didReceive) — The project sets `UNUserNotificationCenter.current().delegate` itself, so the tap handler (`userNotificationCenter(_:didReceive:)`) is translated Kotlin: the generated MainActivity hands it the tapped notification (the intent's extras as `userInfo`, offered flat and under `"aps"`, as APNs nests it) at start and in `onNewIntent`, when the activity is opened with the payload as extras. Until a service of yours starts it so, nothing calls the handler. What stays yours: the Firebase project, the messaging service that shows the notification with a PendingIntent to MainActivity carrying the data payload, and the server payload contract (an FCM data message, not APNs's `aps`).
- **[Low]** AppIntent -> App Shortcuts — AppIntent(s) `PushToCurrentIntent`, `PushToOtherIntent` were found, but none of their perform() bodies open a screen in a recognizable way (`PushToCurrentIntent` (its perform() doesn't push a route the way `router.path.append(.route(param))` does); `PushToOtherIntent` (its perform() doesn't push a route the way `router.path.append(.route(param))` does)), so no Android shortcut was generated.
- **[Medium]** Manifest permission INTERNET — `android.permission.INTERNET` was added because the source uses URLSession/Moya/Alamofire.
- **[Medium]** Manifest permission VIBRATE — `android.permission.VIBRATE` was added because the source uses UIKit haptic feedback generators.
- **[Medium]** Manifest permission POST_NOTIFICATIONS — `android.permission.POST_NOTIFICATIONS` was added because the source uses UNUserNotificationCenter.
- **[Medium]** Manifest allowBackup — `android:allowBackup="false"` was added because the source stores secrets (Keychain/SecItem/CryptoSwift), which Android auto-backup would otherwise copy off the device.
- **[Medium]** Asset colors — 31 color(s) from the asset catalog became `support/AssetColors.kt` (`AssetColors.named("grey_base")`, light and dark); `UIColor(named:)` resolves through it.
- **[Medium]** Asset images — 25 image set(s) were copied to res/drawable-*dpi (the highest scale of each; the dark appearance of copytest, group, icon to res/drawable-night-*dpi, names lower-cased to [a-z0-9_]): back, baseline_check_circle_outline_black_24pt, baseline_close_white_48pt, baseline_delete_outline_black_24pt, baseline_file_copy_white_24pt, baseline_filter_drama_black_24pt, baseline_folder_open_black_24pt, baseline_gite_black_24pt, baseline_http_black_24pt, baseline_https_black_24pt, baseline_keyboard_arrow_down_black_24pt, baseline_manage_accounts_black_24pt, baseline_qr_code_scanner_black_24pt, baseline_radio_button_unchecked_black_24pt, baseline_remove_black_20pt, baseline_wifi_black_20pt, baseline_wifi_off_black_20pt, copytest, group, group_collapse, group_expand, icon, offline, online, warning.
- **[Medium]** App icon — AppIcon.appiconset (1024x1024) was copied as-is to res/mipmap-xxxhdpi/ic_launcher.png and named by `android:icon`; Android expects 192x192 there and OneNative cannot resize it, so the launcher scales it. No adaptive (foreground/background) icon is generated.
- **[Medium]** Launch screen — The launch storyboard `LaunchScreen` is translated from its background color and image only: the image is centered at its natural size. `UILaunchScreen` became the `Theme.OneNative.Launch` theme: the launch_background color (and its dark value) as the window background, and the Android 12 splash screen attributes.
- **[Medium]** Unmapped assets — Not converted: AppIcon.appiconset: appiconset assets are not converted; criticalAlert.imageset: no PNG file; keyboard_arrow_right_symbol.symbolset: symbolset assets are not converted; music_note-music_note_symbol.symbolset: symbolset assets are not converted.
- **[Medium]** Sounds — 32 .caf file(s) are listed but not playable on Android (Core Audio format): alarm.caf, anticipate.caf, bell.caf, birdsong.caf, bloom.caf, calypso.caf, chime.caf, choo.caf, descent.caf, electronic.caf, fanfare.caf, glass.caf, gotosleep.caf, healthnotification.caf, horn.caf, ladder.caf, mailsent.caf, minuet.caf, multiwayinvitation.caf, newmail.caf, newsflash.caf, noir.caf, paymentsuccess.caf, shake.caf, sherwoodforest.caf, silence.caf, spell.caf, suspense.caf, telegraph.caf, tiptoes.caf, typewriters.caf, update.caf. Convert them to .ogg/.mp3 to use them.
- **[Medium]** Manifest permission from NSCameraUsageDescription — `android.permission.CAMERA` was added to the manifest because Info.plist declares `NSCameraUsageDescription`. Android asks the user at runtime: the request is not generated.
- **[Low]** Info.plist NSPhotoLibraryAddUsageDescription has no Android counterpart — `NSPhotoLibraryAddUsageDescription` is not in the permission table (camera, location, photos, microphone, contacts), so no `uses-permission` was written for it. Declare the matching Android permission by hand if the app needs it.
- **[Low]** Runtime permission request PHPhotoLibrary.requestAuthorization is not translated — The source calls `PHPhotoLibrary.requestAuthorization` (a runtime permission request). It was left out of the converted code; on Android use ActivityResultContracts.RequestPermission() launching READ_MEDIA_IMAGES.
- **[Low]** Declined: App Intents — 3 use(s) of App Intents, a non-goal (docs/known-non-goals.md), were NOT translated: `Bark/Intents/OptionsProvider.swift:8`, `Bark/Intents/PushToCurrentIntent.swift:10`, `Bark/Intents/PushToOtherIntent.swift:9`.
- **[Low]** Declined: IBOutlet — 1 use(s) of IBOutlet, a non-goal (docs/known-non-goals.md), were NOT translated: `View/BKDropDownCell.swift:14`.
- **[Low]** Declined: IME marked text — 4 use(s) of IME marked text, a non-goal (docs/known-non-goals.md), were NOT translated: `Common/Operators.swift:20`, `Common/Operators.swift:30`, `Common/Operators.swift:34`, `Common/Operators.swift:35`.
- **[Low]** Declined: Moya target plumbing — 8 use(s) of Moya target plumbing, a non-goal (docs/known-non-goals.md), were NOT translated: `Common/Moya/BarkTargetType.swift:29`, `Common/Moya/BarkTargetType.swift:42`, `Common/Moya/BarkTargetType.swift:46`, `Common/Moya/BarkTargetType.swift:54`, `Common/Moya/BarkTargetType.swift:58`, `Common/Moya/BarkTargetType.swift:106`, `Common/Moya/BarkTargetType.swift:107`, `Common/Moya/BarkTargetType.swift:116`.
- **[Low]** Declined: WidgetKit — 1 use(s) of WidgetKit, a non-goal (docs/known-non-goals.md), were NOT translated: `Common/WidgetHistorySnapshotStore.swift:13`.
- **[Low]** Declined: WidgetKit extension — 4 use(s) of WidgetKit extension, a non-goal (docs/known-non-goals.md), were NOT translated: `Widget/SimpleEntry.swift:1`, `Widget/Widget.swift:1`, `Widget/WidgetBundle.swift:1`, `Widget/WidgetConfigurationIntent.swift:1`.
- **[Low]** Declined: notification content extension — 2 use(s) of notification content extension, a non-goal (docs/known-non-goals.md), were NOT translated: `NotificationContentExtension/NotificationViewController.swift:1`, `NotificationContentExtension/UNNotificationContent+Extension.swift:1`.
- **[Low]** Declined: notification service extension — 16 use(s) of notification service extension, a non-goal (docs/known-non-goals.md), were NOT translated: `BarkWatch/NotificationService/NotificationPipeline.swift:1`, `BarkWatch/NotificationService/NotificationService.swift:1`, `NotificationServiceExtension/NotificationService.swift:1`, `NotificationServiceExtension/Processor/ArchiveProcessor.swift:1`, `NotificationServiceExtension/Processor/AutoCopyProcessor.swift:1`, `NotificationServiceExtension/Processor/BadgeProcessor.swift:1`, `NotificationServiceExtension/Processor/CallProcessor.swift:1`, `NotificationServiceExtension/Processor/CiphertextProcessor.swift:1`, `NotificationServiceExtension/Processor/IconProcessor.swift:1`, `NotificationServiceExtension/Processor/ImageDownloader.swift:1`, `NotificationServiceExtension/Processor/ImageProcessor.swift:1`, `NotificationServiceExtension/Processor/LevelProcessor.swift:1`, `NotificationServiceExtension/Processor/MarkdownProcessor.swift:1`, `NotificationServiceExtension/Processor/MuteProcessor.swift:1`, `NotificationServiceExtension/Processor/NotificationContentProcessor.swift:1`, `NotificationServiceExtension/Processor/SoundUrlProcessor.swift:1`.
- **[Low]** Declined: system bar appearance — 5 use(s) of system bar appearance, a non-goal (docs/known-non-goals.md), were NOT translated: `Controller/BarkNavigationController.swift:17`, `Controller/BarkSFSafariViewController.swift:13`, `Controller/BaseViewController.swift:24`, `View/UINavigationItem+Extension.swift:57`, `View/UINavigationItem+Extension.swift:59`.
- **[Low]** Declined: text attachment — 1 use(s) of text attachment, a non-goal (docs/known-non-goals.md), were NOT translated: `Common/MarkdownParser.swift:306`.
- **[Low]** Declined: watchOS app — 24 use(s) of watchOS app, a non-goal (docs/known-non-goals.md), were NOT translated: `BarkWatch/App/AppDelegate.swift:1`, `BarkWatch/App/BarkWatchApp.swift:1`, `BarkWatch/App/PhoneSyncManager.swift:1`, `BarkWatch/Common/Localized.swift:1`, `BarkWatch/Common/MarkdownSupport.swift:1`, `BarkWatch/Common/MessageItem.swift:1`, `BarkWatch/Common/MessageStore.swift:1`, `BarkWatch/Common/WatchGroup.swift:1`, `BarkWatch/Common/WatchImageCache.swift:1`, `BarkWatch/Common/WatchMessage.swift:1`, `BarkWatch/Model/AppModel.swift:1`, `BarkWatch/Model/MessageList.swift:1`, `BarkWatch/Model/ServerStore.swift:1`, `BarkWatch/NotificationService/NotificationPipeline.swift:1`, `BarkWatch/NotificationService/NotificationService.swift:1`, `BarkWatch/View/CopyToIPhoneButton.swift:1`, `BarkWatch/View/EncryptionView.swift:1`, `BarkWatch/View/HistoryView.swift:1`, `BarkWatch/View/NotificationView.swift:1`, `BarkWatch/View/PermissionView.swift:1`, `BarkWatch/View/RootTabView.swift:1`, `BarkWatch/View/ServerListView.swift:1`, `BarkWatch/View/ServerView.swift:1`, `BarkWatch/View/WatchCachedImage.swift:1`.
- **[Low]** Declined: SDK AVFAudio — 1 use(s) of the third-party SDK `AVFAudio` were left to you (OneNative translates only the platform and the libraries it knows): `Controller/SoundsViewController.swift:9`.
- **[Low]** Declined: SDK Alamofire — 2 use(s) of the third-party SDK `Alamofire` were left to you (OneNative translates only the platform and the libraries it knows): `Bark/Intents/PushToCurrentIntent.swift:9`, `Bark/Intents/PushToOtherIntent.swift:8`.
- **[Low]** Declined: SDK CryptoSwift — 2 use(s) of the third-party SDK `CryptoSwift` were left to you (OneNative translates only the platform and the libraries it knows): `Controller/CryptoSettingViewModel.swift:9`, `Model/Algorithm.swift:9`.
- **[Low]** Declined: SDK DefaultsKit — 1 use(s) of the third-party SDK `DefaultsKit` were left to you (OneNative translates only the platform and the libraries it knows): `Common/BarkSettings.swift:9`.
- **[Low]** Declined: SDK Differentiator — 2 use(s) of the third-party SDK `Differentiator` were left to you (OneNative translates only the platform and the libraries it knows): `Controller/ServerListViewModel.swift:9`, `Model/MessageSection.swift:9`.
- **[Low]** Declined: SDK DropDown — 2 use(s) of the third-party SDK `DropDown` were left to you (OneNative translates only the platform and the libraries it knows): `View/BKDropDownCell.swift:9`, `View/DropBoxView.swift:9`.
- **[Low]** Declined: SDK IQKeyboardManagerSwift — 1 use(s) of the third-party SDK `IQKeyboardManagerSwift` were left to you (OneNative translates only the platform and the libraries it knows): `Bark/AppDelegate.swift:9`.
- **[Low]** Declined: SDK IQKeyboardToolbarManager — 1 use(s) of the third-party SDK `IQKeyboardToolbarManager` were left to you (OneNative translates only the platform and the libraries it knows): `Bark/AppDelegate.swift:10`.
- **[Low]** Declined: SDK ImageViewer_swift — 1 use(s) of the third-party SDK `ImageViewer_swift` were left to you (OneNative translates only the platform and the libraries it knows): `View/MessageList/MessageItemView.swift:9`.
- **[Low]** Declined: SDK Kingfisher — 3 use(s) of the third-party SDK `Kingfisher` were left to you (OneNative translates only the platform and the libraries it knows): `Common/MessageImageCleaner.swift:10`, `Model/MessageItemModel.swift:9`, `View/MessageList/MessageItemView.swift:10`.
- **[Low]** Declined: SDK MJRefresh — 2 use(s) of the third-party SDK `MJRefresh` were left to you (OneNative translates only the platform and the libraries it knows): `Common/MJRefresh+Rx.swift:10`, `Controller/MessageListViewController.swift:10`.
- **[Low]** Declined: SDK Markdown — 1 use(s) of the third-party SDK `Markdown` were left to you (OneNative translates only the platform and the libraries it knows): `Common/MarkdownParser.swift:9`.
- **[Low]** Declined: SDK Material — 16 use(s) of the third-party SDK `Material` were left to you (OneNative translates only the platform and the libraries it knows): `Controller/BarkNavigationController.swift:9`, `Controller/BarkSplitViewController.swift:9`, `Controller/BarkTabBarController.swift:9`, `Controller/BaseViewController.swift:9`, `Controller/HomeViewController.swift:6`, `Controller/MessageListViewController.swift:9`, `Controller/MessageSettingsViewController.swift:9`, `Controller/MessageSettingsViewModel.swift:10`, `Controller/NewServerViewController.swift:9`, `Controller/SectionViewModel-iPad.swift:10`, `Controller/ServerListViewController.swift:9`, `Controller/SoundsViewController.swift:11`, `View/LabelCell.swift:9`, `View/MessageList/MessageTableViewCell.swift:9`, `View/ServerListTableViewCell.swift:9`, `View/SoundCell.swift:10`.
- **[Low]** Declined: SDK MercariQRScanner — 1 use(s) of the third-party SDK `MercariQRScanner` were left to you (OneNative translates only the platform and the libraries it knows): `Controller/QRScannerViewController.swift:9`.
- **[Low]** Declined: SDK NSObject_Rx — 3 use(s) of the third-party SDK `NSObject_Rx` were left to you (OneNative translates only the platform and the libraries it knows): `Controller/PushQRCodeViewController.swift:9`, `Controller/SectionViewController-iPad.swift:11`, `Controller/SoundsViewController.swift:14`.
- **[Low]** Declined: SDK ObjectMapper — 1 use(s) of the third-party SDK `ObjectMapper` were left to you (OneNative translates only the platform and the libraries it knows): `Common/Moya/Observable+Extension.swift:11`.
- **[Low]** Declined: SDK SVProgressHUD — 4 use(s) of the third-party SDK `SVProgressHUD` were left to you (OneNative translates only the platform and the libraries it knows): `Bark/AppDelegate.swift:11`, `Controller/MessageSettingsViewController.swift:13`, `View/HUD.swift:9`, `View/MessageList/MessageItemView.swift:12`.
- **[Low]** Declined: SDK SwiftyJSON — 5 use(s) of the third-party SDK `SwiftyJSON` were left to you (OneNative translates only the platform and the libraries it knows): `Common/Moya/Observable+Extension.swift:13`, `Controller/MessageSettingsViewModel.swift:15`, `Controller/NewServerViewModel.swift:13`, `Controller/ServerListViewModel.swift:14`, `Model/Message.swift:10`.
- **[Low]** Declined: SDK SwiftyStoreKit — 3 use(s) of the third-party SDK `SwiftyStoreKit` were left to you (OneNative translates only the platform and the libraries it knows): `Bark/AppDelegate.swift:12`, `Controller/MessageSettingsViewController.swift:14`, `View/DonateCell.swift:9`.

## Deployment target

`minSdk = 31`.

- The source declares iOS 15, which maps to Android API 31 by release year.
- Device coverage: `minSdk = 31` follows the release year of iOS 15 (the table pairs each iOS major with the Android API level that shipped the same year), so Android devices older than that release are not supported. If the app must reach more devices, lower `minSdk` by hand in `app/build.gradle.kts` (the generated code itself runs on 24).

## AppDelegate+Realm  _(from `Bark/AppDelegate+Realm.swift`)_

Generated: `AppDelegateRealm.kt`

- **[Medium]** AppDelegate: extension → extension members — `AppDelegate` (from Bark/AppDelegate+Realm.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** top-level declarations in Bark/AppDelegate+Realm.swift: globals → top-level declarations — The top-level declarations of Bark/AppDelegate+Realm.swift were declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: pendingMessageProcessingQueue (`DispatchQueue` isn't declared in the project (an Apple or SDK type)); kBarkMessagesDidChangeNotification (`Notification` isn't declared in the project (an Apple or SDK type)).
- **[Low]** setupRealm declined — `setupRealm` uses `AppDelegate`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** migrateRealmDatabase declined — `migrateRealmDatabase` uses `AppDelegate`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** processPendingMessages declined — `processPendingMessages` uses `AppDelegate`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** notifyMessagesDidChange declined — `notifyMessagesDidChange` uses `AppDelegate`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Medium]** System API `*.showSuccess(withStatus:)` — SVProgressHUD's success message, on the pod or a project subclass of it, as an Android toast (short, or long for a long text). The HUD's checkmark, mask and a subclass's own display duration are not carried.
- **[Medium]** System API `*.showError(withStatus:)` — SVProgressHUD's error message as a toast; as `showSuccess(withStatus:)`.
- **[Medium]** System API `*.showInfo(withStatus:)` — SVProgressHUD's info message as a toast; as `showSuccess(withStatus:)`.
- **[Medium]** System API `SVProgressHUD.show()` — SVProgressHUD's spinner as a dialog that blocks the screen until `dismiss()` (HudHost, composed by the app shell). The mask types, the ring style and the minimum display time are not carried.
- **[Medium]** System API `BarkProgressHUD.show()` — A project subclass of SVProgressHUD: as `SVProgressHUD.show()`.
- **[Medium]** System API `SVProgressHUD.dismiss()` — Takes the spinner down.
- **[Medium]** System API `BarkProgressHUD.dismiss()` — A project subclass of SVProgressHUD: as `SVProgressHUD.dismiss()`.
- **[Medium]** System API `*.show(withStatus:)` — SVProgressHUD's spinner with a status text under it, on the pod or a project subclass of it.
- **[Medium]** System API `AES(key:blockMode:padding:)` — CryptoSwift AES over `javax.crypto` (`AES/<mode>/PKCS5Padding`, or `NoPadding` for `.noPadding`). The padding is the support library's `Padding` (`.pkcs7`, `.noPadding`; another case is declined), given as a case or held in a property (remaining-issues 03). Only a key given as a String or a byte array is covered; the key length decides AES-128/192/256, as in CryptoSwift. Verify against a ciphertext the iOS app produced.
- **[Medium]** System API `AES(key:blockMode:)` — As `AES(key:blockMode:padding:)` with CryptoSwift's default `.pkcs7`.
- **[Medium]** System API `CBC(iv:)` — CBC mode with the given IV.
- **[Medium]** System API `ECB()` — ECB mode (no IV). ECB leaks patterns in the plaintext; it is mapped because the iOS code asked for it.
- **[Medium]** System API `GCM(iv:mode:)` — GCM with a 128-bit tag. `.combined` appends the tag to the ciphertext (what `javax.crypto` produces); `.detached` returns the ciphertext alone and leaves the tag in the mode's `authenticationTag` (ios-feature-gaps ticket 20).
- **[Medium]** System API `GCM(iv:)` — CryptoSwift's default GCM mode is `.detached`: the ciphertext alone, the tag in the mode's `authenticationTag` (ios-feature-gaps ticket 20).
- **[Medium]** System API `GCM(iv:authenticationTag:mode:)` — GCM with the tag of an earlier detached encryption, for decrypting its ciphertext (the tag is appended before `javax.crypto` checks it).
- **[Medium]** System API `JSONDecoder().decode(_:from:)` — Decodes through the generated Codable codecs. Decoder configuration (`keyDecodingStrategy`, `dateDecodingStrategy`) is not mapped; a type without a codec fails at runtime as Swift's `decode` does.
- **[Medium]** System API `JSONEncoder` — `encode(_:)` over `org.json` through the generated Codable codecs. Encoder configuration (`outputFormatting`, `keyEncodingStrategy`, `dateEncodingStrategy`) is not mapped.
- **[Medium]** System API `DateFormatter` — `dateFormat`, `string(from:)` and `date(from:)` over `SimpleDateFormat` with the device locale and time zone; the usual pattern letters read the same. `locale`, `timeZone`, `dateStyle` and `timeStyle` are not mapped.
- **[Medium]** System API `Api.provider.request(_:)` — Moya and Alamofire GET/POST: a Moya target's `request()` is generated over the support library's HTTP client; Alamofire is covered only as `asURL()`. Plugins, multipart and upload tasks are not mapped.
- **[Medium]** System API `*.toBase64()` — CryptoSwift's `toBase64()`: the support library's extensions on bytes (`Data`) and on a Swift `[UInt8]` (a `List<Int>`), Base64 without line breaks; Kotlin picks the one for the receiver's type, and a receiver of another type does not compile (ios-feature-gaps ticket 20).
- **[Medium]** System API `*.bytes` — CryptoSwift's `.bytes`: the support library's extensions on a `String` (its UTF-8 bytes) and on `Data` (a copy); Kotlin picks the one for the receiver's type, and a receiver of another type does not compile (ios-feature-gaps ticket 20).

## OptionsProvider  _(from `Bark/Intents/OptionsProvider.swift`)_

Generated: `OptionsProvider.kt`

- **[Medium]** ServerAddressOptionsProvider: struct → data class — `ServerAddressOptionsProvider` (from Bark/Intents/OptionsProvider.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to DynamicOptionsProvider weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).
- **[Medium]** SoundOptionsProvider: struct → data class — `SoundOptionsProvider` (from Bark/Intents/OptionsProvider.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to DynamicOptionsProvider weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).
- **[Medium]** VolumeOptionsProvider: struct → data class — `VolumeOptionsProvider` (from Bark/Intents/OptionsProvider.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to DynamicOptionsProvider weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).

## PushResponse  _(from `Bark/Intents/PushResponse.swift`)_

Generated: `PushResponse.kt`

- **[Medium]** PushResponse: struct → data class — `PushResponse` (from Bark/Intents/PushResponse.swift) was declared in Kotlin with its stored properties.

## ArchiveSettingManager  _(from `Common/ArchiveSettingManager.swift`)_

Generated: `ArchiveSettingManager.kt`

- **[Medium]** ArchiveSettingManager: class → class — `ArchiveSettingManager` (from Common/ArchiveSettingManager.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## ArchiveSettingRelay  _(from `Common/ArchiveSettingRelay.swift`)_

Generated: `ArchiveSettingRelay.kt`

- **[Low]** ArchiveSettingRelay: class → class — `ArchiveSettingRelay` (from Common/ArchiveSettingRelay.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: isArchiveRelay (no default and not set by a translatable init; lateinit / zero value).

## BarkSettings  _(from `Common/BarkSettings.swift`)_

Generated: `BarkSettings.kt`

- **[Medium]** BarkSettingKey: enum → enum class — `BarkSettingKey` (from Common/BarkSettings.swift) was declared in Kotlin with its stored properties.
- **[Medium]** BarkSettings: class → class — `BarkSettings` (from Common/BarkSettings.swift) was declared in Kotlin with its stored properties. Also: its conformance(s) to @unchecked Sendable weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface); a `subscript` member wasn't carried over; a `subscript` member wasn't carried over; a `subscript` member wasn't carried over; a `subscript` member wasn't carried over.
- **[Medium]** top-level declarations in Common/BarkSettings.swift: globals → top-level declarations — The top-level declarations of Common/BarkSettings.swift were declared in Kotlin with its stored properties.

## BKColor  _(from `Common/BKColor.swift`)_

Generated: `BKColor.kt`

- **[Medium]** BKColor: class → class — `BKColor` (from Common/BKColor.swift) was declared in Kotlin with its stored properties.

## Client  _(from `Common/Client.swift`)_

Generated: `Client.kt`

- **[Medium]** Client: class → class — `Client` (from Common/Client.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Client.window declined — `Client.window` uses `UIWindow`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## CodeHighlighter  _(from `Common/CodeHighlighter.swift`)_

Generated: `CodeHighlighter.kt`

- **[Medium]** CodeHighlighter: code-built view — `CodeHighlighter` is a composable written from its code-built UIKit class (a closed shape of ADR 0025: a surface, a row, a card, a button, a segmented control or a highlighter), not a class of the node runtime. A blur is not drawn (its fill is the legacy surface), and what the class does that the shape does not name is not carried: compare it with the iOS view.

## CryptoSettingManager  _(from `Common/CryptoSettingManager.swift`)_

Generated: `CryptoSettingManager.kt`

- **[Medium]** CryptoSettingManager: class → class — `CryptoSettingManager` (from Common/CryptoSettingManager.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## CryptoSettingRelay  _(from `Common/CryptoSettingRelay.swift`)_

Generated: `CryptoSettingRelay.kt`

- **[Low]** CryptoSettingRelay: class → class — `CryptoSettingRelay` (from Common/CryptoSettingRelay.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: fields (no default and not set by a translatable init; lateinit / zero value).

## Date+Extension  _(from `Common/Date+Extension.swift`)_

Generated: `DateExtension.kt`

- **[Medium]** Date: extension → extension members — `Date` (from Common/Date+Extension.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Date: extension → extension members — `Date` (from Common/Date+Extension.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Date+Shared  _(from `Common/Date+Shared.swift`)_

Generated: `DateShared.kt`

- **[Medium]** Date: extension → extension members — `Date` (from Common/Date+Shared.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** top-level declarations in Common/Date+Shared.swift: globals → top-level declarations — The top-level declarations of Common/Date+Shared.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Defines  _(from `Common/Defines.swift`)_

Generated: `Defines.kt`

- **[Medium]** top-level declarations in Common/Defines.swift: globals → top-level declarations — The top-level declarations of Common/Defines.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** castOrThrow declined — `castOrThrow` uses `RxCocoaError`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## Error+Extension  _(from `Common/Error+Extension.swift`)_

Generated: `ErrorExtension.kt`

- **[Medium]** String: extension → extension members — `String` (from Common/Error+Extension.swift) was declared in Kotlin with its stored properties. Also: the conformance(s) it adds (@retroactive Error) weren't carried over.
- **[Medium]** ApiError: enum → sealed class — `ApiError` (from Common/Error+Extension.swift) was declared in Kotlin with its stored properties.
- **[Medium]** Swift.Error: extension → extension members — `Swift.Error` (from Common/Error+Extension.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** rawString declined — `rawString` uses `Swift`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## GroupMuteSettingManager  _(from `Common/GroupMuteSettingManager.swift`)_

Generated: `GroupMuteSettingManager.kt`

- **[Medium]** GroupMuteSettingManager: class → class — `GroupMuteSettingManager` (from Common/GroupMuteSettingManager.swift) was declared in Kotlin with its stored properties.
- **[Medium]** top-level declarations in Common/GroupMuteSettingManager.swift: globals → top-level declarations — The top-level declarations of Common/GroupMuteSettingManager.swift were declared in Kotlin with its stored properties.

## GroupPinSettingManager  _(from `Common/GroupPinSettingManager.swift`)_

Generated: `GroupPinSettingManager.kt`

- **[Low]** GroupPinSettingManager: class → class — `GroupPinSettingManager` (from Common/GroupPinSettingManager.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: pinnedGroupNames (no default and not set by a translatable init; lateinit / zero value).

## MarkdownParser  _(from `Common/MarkdownParser.swift`)_

Generated: `MarkdownParser.kt`

- **[Medium]** MarkdownParser: class → class — `MarkdownParser` (from Common/MarkdownParser.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** AttributedStringWalker: struct → data class — `AttributedStringWalker` (from Common/MarkdownParser.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `visitDocument` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitParagraph` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitText` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitStrong` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitEmphasis` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitStrikethrough` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitLink` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitInlineCode` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitCodeBlock` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitHeading` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitBlockQuote` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitOrderedList` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitUnorderedList` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitListItem` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitImage` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitSoftBreak` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; `visitLineBreak` is `mutating`: it changes the instance in place, and a Kotlin data class is not copied on assignment, so a copy that Swift would have changed on its own shares the change; its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so update it with `copy(...)` where the Swift code mutated it.

## MessageDeletionCoordinator  _(from `Common/MessageDeletionCoordinator.swift`)_

Generated: `MessageDeletionCoordinator.kt`

- **[Medium]** MessageDeletionCoordinator: enum → enum class — `MessageDeletionCoordinator` (from Common/MessageDeletionCoordinator.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** MessageDeletionCoordinator..delete declined — `MessageDeletionCoordinator..delete` uses `WidgetHistorySnapshotStore`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## MessageImageCleaner  _(from `Common/MessageImageCleaner.swift`)_

Generated: `MessageImageCleaner.kt`

- **[Low]** MessageImageCleaner: class → class — `MessageImageCleaner` (from Common/MessageImageCleaner.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: a default value needing Swift type context (`{`). Also: its conformance(s) to @unchecked Sendable weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).
- **[Low]** MessageImageCleaner.imageCache declined — `MessageImageCleaner.imageCache` uses `ImageCache`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** MessageImageCleaner.removeUnreferencedImages declined — `MessageImageCleaner.removeUnreferencedImages` uses `withCheckedContinuation`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## MJRefresh+Rx  _(from `Common/MJRefresh+Rx.swift`)_

Generated: `MJRefreshRx.kt`

- **[Low]** Declaration not translated — `extension Reactive where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Low]** Declaration not translated — `extension Reactive where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** MJRefreshAction: enum → enum class — `MJRefreshAction` (from Common/MJRefresh+Rx.swift) was declared in Kotlin with its stored properties.

## Operators  _(from `Common/Operators.swift`)_

Generated: `Operators.kt`

- **[Medium]** top-level declarations in Common/Operators.swift: globals → top-level declarations — The top-level declarations of Common/Operators.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** nonMarkedText declined — `nonMarkedText` uses `UITextInput`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## QRCodeGenerator  _(from `Common/QRCodeGenerator.swift`)_

Generated: `QRCodeGenerator.kt`

- **[Medium]** QRCodeGenerator: enum → enum class — `QRCodeGenerator` (from Common/QRCodeGenerator.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** QRCodeGenerator..image declined — `QRCodeGenerator..image` uses `CIFilter`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## RealmConfiguration  _(from `Common/RealmConfiguration.swift`)_

Generated: `RealmConfiguration.kt`

- **[Low]** top-level declarations in Common/RealmConfiguration.swift: globals → top-level declarations — The top-level declarations of Common/RealmConfiguration.swift were declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: a closure-initialized property (the body uses a `switch` that isn't the whole body).

## Reusable  _(from `Common/Reusable.swift`)_

Generated: `Reusable.kt`

- **[Low]** Declaration not translated — `extension Reactive where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** Reusable: protocol → interface — `Reusable` (from Common/Reusable.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** UITableViewCell: extension → extension members — `UITableViewCell` (from Common/Reusable.swift) was declared in Kotlin with its stored properties. Also: the conformance(s) it adds (Reusable) weren't carried over.
- **[Medium]** UITableViewHeaderFooterView: extension → extension members — `UITableViewHeaderFooterView` (from Common/Reusable.swift) was declared in Kotlin with its stored properties. Also: the conformance(s) it adds (Reusable) weren't carried over.
- **[Medium]** UICollectionReusableView: extension → extension members — `UICollectionReusableView` (from Common/Reusable.swift) was declared in Kotlin with its stored properties. Also: the conformance(s) it adds (Reusable) weren't carried over.
- **[Low]** top-level declarations in Common/Reusable.swift: globals → top-level declarations — The top-level declarations of Common/Reusable.swift were declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: prepareForReuseBag (`Int8` isn't declared in the project (an Apple or SDK type)).

## ServerManager  _(from `Common/ServerManager.swift`)_

Generated: `ServerManager.kt`

- **[Medium]** Server: class → class — `Server` (from Common/ServerManager.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to CodingKey weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).
- **[Low]** ServerManager: class → class — `ServerManager` (from Common/ServerManager.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: currentServer (no default and not set by a translatable init; lateinit / zero value); func register (the body uses a `switch` that isn't the whole body; also not translatable as an expression tree: the implicit member call `.failure(...)` (no single enum in the project declares it)). Also: `currentServer`'s property observer (willSet/didSet) wasn't carried over.
- **[Medium]** top-level declarations in Common/ServerManager.swift: globals → top-level declarations — The top-level declarations of Common/ServerManager.swift were declared in Kotlin with its stored properties.

## SharedDefines  _(from `Common/SharedDefines.swift`)_

Generated: `SharedDefines.kt`

- **[Medium]** top-level declarations in Common/SharedDefines.swift: globals → top-level declarations — The top-level declarations of Common/SharedDefines.swift were declared in Kotlin with its stored properties.

## String+Extension  _(from `Common/String+Extension.swift`)_

Generated: `StringExtension.kt`

- **[Medium]** String: extension → extension members — `String` (from Common/String+Extension.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** String: extension → extension members — `String` (from Common/String+Extension.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** String: extension → extension members — `String` (from Common/String+Extension.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func format (its signature uses parameter `_ arguments: any CVarArg...`).
- **[Low]** String: extension → extension members — `String` (from Common/String+Extension.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func localized (its signature uses parameter `with arguments: CVarArg...`).

## ViewModelType  _(from `Common/ViewModelType.swift`)_

Generated: `ViewModelType.kt`

- **[Medium]** ViewModelType: protocol → interface — `ViewModelType` (from Common/ViewModelType.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`. Also: a `associatedtype` member wasn't carried over; a `associatedtype` member wasn't carried over.
- **[Medium]** ViewModel: class → class — `ViewModel` (from Common/ViewModelType.swift) was declared in Kotlin with its stored properties.

## WatchSyncProtocol  _(from `Common/WatchSyncProtocol.swift`)_

Generated: `WatchSyncProtocol.kt`

- **[Medium]** WatchSyncRequest: enum → enum class — `WatchSyncRequest` (from Common/WatchSyncProtocol.swift) was declared in Kotlin with its stored properties.
- **[Medium]** WatchSyncAction: enum → enum class — `WatchSyncAction` (from Common/WatchSyncProtocol.swift) was declared in Kotlin with its stored properties.

## WidgetHistoryModels  _(from `Common/WidgetHistoryModels.swift`)_

Generated: `WidgetHistoryModels.kt`

- **[Medium]** WidgetHistoryConstants: enum → enum class — `WidgetHistoryConstants` (from Common/WidgetHistoryModels.swift) was declared in Kotlin with its stored properties.
- **[Medium]** String: extension → extension members — `String` (from Common/WidgetHistoryModels.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** WidgetHistoryMessage: struct → data class — `WidgetHistoryMessage` (from Common/WidgetHistoryModels.swift) was declared in Kotlin with its stored properties.
- **[Medium]** WidgetHistorySnapshot: struct → data class — `WidgetHistorySnapshot` (from Common/WidgetHistoryModels.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## WidgetHistorySnapshotSupport  _(from `Common/WidgetHistorySnapshotSupport.swift`)_

Generated: `WidgetHistorySnapshotSupport.kt`

- **[Medium]** WidgetHistoryMessage: extension → extension members — `WidgetHistoryMessage` (from Common/WidgetHistorySnapshotSupport.swift) was declared in Kotlin with its stored properties.
- **[Medium]** Realm: extension → extension members — `Realm` (from Common/WidgetHistorySnapshotSupport.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## BarkApi  _(from `Common/Moya/BarkApi.swift`)_

Generated: `BarkApi.kt`

- **[Medium]** BarkApi: enum → sealed class — `BarkApi` (from Common/Moya/BarkApi.swift) was declared in Kotlin with its stored properties.
- **[Medium]** BarkApi: extension → extension members — `BarkApi` (from Common/Moya/BarkApi.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: the conformance(s) it adds (BarkTargetType) weren't carried over; `BarkApi.request()` was generated from the target's `baseURL`, `path` and `parameters`.

## BarkTargetType  _(from `Common/Moya/BarkTargetType.swift`)_

Generated: `BarkTargetType.kt`

- **[Low]** Declaration not translated — `extension RxSwift.Reactive where ...` isn't translated — a constrained extension has no direct Kotlin equivalent
- **[Medium]** ProviderCache: class → class — `ProviderCache` (from Common/Moya/BarkTargetType.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to @unchecked Sendable weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).
- **[Medium]** BarkTargetType: protocol → interface — `BarkTargetType` (from Common/Moya/BarkTargetType.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`. Also: its conformance(s) to TargetType weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).
- **[Low]** BarkTargetType: extension → extension members — `BarkTargetType` (from Common/Moya/BarkTargetType.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: var requestTaskWithParameters (the body uses a destructuring `for`; also not translatable as an expression tree: a tuple-destructuring `for` - `for (key, value) in parameters {                 defaultParameters[key] = value           ...`); static var provider (Kotlin extensions can't add static members); static var weakProvider (Kotlin extensions can't add static members).
- **[Medium]** LogPlugin: class → class — `LogPlugin` (from Common/Moya/BarkTargetType.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to PluginType weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).
- **[Low]** ProviderCache.lock declined — `ProviderCache.lock` uses `NSLock`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** method declined — `method` uses `Moya`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** parameterEncoding declined — `parameterEncoding` uses `ParameterEncoding`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** task declined — `task` uses `Task`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** requestTaskWithParameters declined — `requestTaskWithParameters` uses `Task`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** LogPlugin.willSend declined — `LogPlugin.willSend` uses `RequestType`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** LogPlugin.didReceive declined — `LogPlugin.didReceive` uses `TargetType`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## Observable+Extension  _(from `Common/Moya/Observable+Extension.swift`)_

Generated: `ObservableExtension.kt`

- **[Low]** Declaration not translated — `extension Observable where ...` isn't translated — a constrained extension has no direct Kotlin equivalent

## BarkNavigationController  _(from `Controller/BarkNavigationController.swift`)_

Generated: `BarkNavigationController.kt`

- **[Medium]** BarkNavigationController: class → class — `BarkNavigationController` (from Controller/BarkNavigationController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to UINavigationController weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface); `viewDidLoad`: `super.viewDidLoad()` was left out (a framework member with no Kotlin counterpart).
- **[Medium]** BarkSnackbarController: class → class — `BarkSnackbarController` (from Controller/BarkNavigationController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to SnackbarController weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).
- **[Medium]** TabPage: enum → enum class — `TabPage` (from Controller/BarkNavigationController.swift) was declared in Kotlin with its stored properties.
- **[Medium]** StateRestoringTabBarContr: class → class — `StateRestoringTabBarContr` (from Controller/BarkNavigationController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to UITabBarController, UITabBarControllerDelegate weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface); `viewWillAppear`: `super.viewWillAppear()` was left out (a framework member with no Kotlin counterpart).
- **[Low]** BarkSnackbarController.childForStatusBarStyle declined — `BarkSnackbarController.childForStatusBarStyle` uses `UIViewController`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## BarkSFSafariViewController  _(from `Controller/BarkSFSafariViewController.swift`)_

Generated: `BarkSFSafariViewController.kt`

- **[Low]** BarkSFSafariViewController: class → class — `BarkSFSafariViewController` (from Controller/BarkSFSafariViewController.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: var preferredStatusBarStyle (part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding); also not translatable as an expression tree: the implicit member `.default` (no single enum in the project declares it)). Also: its conformance(s) to SFSafariViewController weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).
- **[Low]** BarkSFSafariViewController.preferredStatusBarStyle declined — `BarkSFSafariViewController.preferredStatusBarStyle` uses `UIStatusBarStyle`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## BarkSplitViewController  _(from `Controller/BarkSplitViewController.swift`)_

Generated: `BarkSplitViewController.kt`

- **[Medium]** BarkSplitViewController: split view controller — The iPad form (a sidebar of the destinations beside the selected one) is the shell's navigation rail on a window 600dp wide or more, and its compact column is the bottom bar: the same tabs and one route state for both. The sidebar is a rail of icons and labels, not a table of sections; which page was last selected is not stored apart from the navigation state.

## BarkTabBarController  _(from `Controller/BarkTabBarController.swift`)_

Generated: `BarkTabBarController.kt`

- **[Low]** BarkTabBarController: class → class — `BarkTabBarController` (from Controller/BarkTabBarController.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func viewDidLoad (the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`); also not translatable as an expression tree: `super` - `super.viewDidLoad()`).

## CryptoSettingViewModel  _(from `Controller/CryptoSettingViewModel.swift`)_

Generated: `CryptoSettingViewModel.kt`

- **[Medium]** CryptoSettingViewModel: class → class — `CryptoSettingViewModel` (from Controller/CryptoSettingViewModel.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** top-level declarations in Controller/CryptoSettingViewModel.swift: globals → top-level declarations — The top-level declarations of Controller/CryptoSettingViewModel.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## HomeViewModel  _(from `Controller/HomeViewModel.swift`)_

Generated: `HomeViewModel.kt`

- **[Medium]** HomeViewModel: class → class — `HomeViewModel` (from Controller/HomeViewModel.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## MessageListViewModel  _(from `Controller/MessageListViewModel.swift`)_

Generated: `MessageListViewModel.kt`

- **[Medium]** MessageListType: enum → enum class — `MessageListType` (from Controller/MessageListViewModel.swift) was declared in Kotlin with its stored properties.
- **[Medium]** MessageSourceType: enum → sealed class — `MessageSourceType` (from Controller/MessageListViewModel.swift) was declared in Kotlin with its stored properties.
- **[Low]** MessageListViewModel: class → class — `MessageListViewModel` (from Controller/MessageListViewModel.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: MessageListViewModel.init; MessageListViewModel.transform (several patterns that bind values). Also: its `init` was not translated (it does more than assign constructor parameters to properties); `MessageListViewModel.transform`: part not translated — several patterns that bind values.

## MessageSettingsViewModel  _(from `Controller/MessageSettingsViewModel.swift`)_

Generated: `MessageSettingsViewModel.kt`

- **[Medium]** MessageSettingsViewModel: class → class — `MessageSettingsViewModel` (from Controller/MessageSettingsViewModel.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** MessageSettingItem: enum → sealed class — `MessageSettingItem` (from Controller/MessageSettingsViewModel.swift) was declared in Kotlin with its stored properties.
- **[Medium]** MessageSettingSection: struct → data class — `MessageSettingSection` (from Controller/MessageSettingsViewModel.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so update it with `copy(...)` where the Swift code mutated it.

## NewServerViewModel  _(from `Controller/NewServerViewModel.swift`)_

Generated: `NewServerViewModel.kt`

- **[Medium]** NewServerViewModel: class → class — `NewServerViewModel` (from Controller/NewServerViewModel.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## SectionViewModel-iPad  _(from `Controller/SectionViewModel-iPad.swift`)_

Generated: `SectionViewModeliPad.kt`

- **[Medium]** SectionItem: struct → data class — `SectionItem` (from Controller/SectionViewModel-iPad.swift) was declared in Kotlin with its stored properties.
- **[Medium]** SectionViewModel: class → class — `SectionViewModel` (from Controller/SectionViewModel-iPad.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## ServerListViewModel  _(from `Controller/ServerListViewModel.swift`)_

Generated: `ServerListViewModel.kt`

- **[Medium]** ServerListViewModel: class → class — `ServerListViewModel` (from Controller/ServerListViewModel.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## SoundsViewModel  _(from `Controller/SoundsViewModel.swift`)_

Generated: `SoundsViewModel.kt`

- **[Medium]** SoundItem: enum → sealed class — `SoundItem` (from Controller/SoundsViewModel.swift) was declared in Kotlin with its stored properties.
- **[Medium]** SoundsViewModel: class → class — `SoundsViewModel` (from Controller/SoundsViewModel.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** SoundFileStorageProtocol: protocol → interface — `SoundFileStorageProtocol` (from Controller/SoundsViewModel.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** SoundFileStorage: class → class — `SoundFileStorage` (from Controller/SoundsViewModel.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Algorithm  _(from `Model/Algorithm.swift`)_

Generated: `Algorithm.kt`

- **[Medium]** Algorithm: enum → enum class — `Algorithm` (from Model/Algorithm.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** CryptoSettingFields: struct → data class — `CryptoSettingFields` (from Model/Algorithm.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so update it with `copy(...)` where the Swift code mutated it.
- **[Low]** AESCryptoModel: struct → data class — `AESCryptoModel` (from Model/Algorithm.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func decrypt (the body uses a `do`/`catch` block that couldn't be translated (a typed or chained `catch`, or no `catch` at all); also not translatable as an expression tree: the implicit member `.ignoreUnknownCharacters` (no single enum in the project declares it)).

## Message  _(from `Model/Message.swift`)_

Generated: `Message.kt`

- **[Medium]** Message: class → class — `Message` (from Model/Message.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to Object weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).

## MessageDeleteTimeRange  _(from `Model/MessageDeleteTimeRange.swift`)_

Generated: `MessageDeleteTimeRange.kt`

- **[Medium]** MessageDeleteTimeRange: enum → enum class — `MessageDeleteTimeRange` (from Model/MessageDeleteTimeRange.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## MessageItemModel  _(from `Model/MessageItemModel.swift`)_

Generated: `MessageItemModel.kt`

- **[Medium]** MessageListCellDateStyle: enum → enum class — `MessageListCellDateStyle` (from Model/MessageItemModel.swift) was declared in Kotlin with its stored properties.
- **[Medium]** MessageItemModel: class → class — `MessageItemModel` (from Model/MessageItemModel.swift) was declared in Kotlin with its stored properties.

## MessageSection  _(from `Model/MessageSection.swift`)_

Generated: `MessageSection.kt`

- **[Medium]** MessageListCellItem: enum → sealed class — `MessageListCellItem` (from Model/MessageSection.swift) was declared in Kotlin with its stored properties.
- **[Low]** MessageListCellItem: extension → extension members — `MessageListCellItem` (from Model/MessageSection.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: var identity (the `switch` case `.message(let model)` binds values in a way that can't be mapped; also not translatable as an expression tree: several patterns that bind values). Also: the conformance(s) it adds (IdentifiableType) weren't carried over; a `typealias` member wasn't carried over.
- **[Medium]** MessageSection: struct → data class — `MessageSection` (from Model/MessageSection.swift) was declared in Kotlin with its stored properties. Also: its `var` properties became `val` — a Kotlin data class isn't copied on assignment, so update it with `copy(...)` where the Swift code mutated it.
- **[Medium]** MessageSection: extension → extension members — `MessageSection` (from Model/MessageSection.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: the conformance(s) it adds (AnimatableSectionModelType) weren't carried over; a `typealias` member wasn't carried over; a `typealias` member wasn't carried over.

## Object+Dictionary  _(from `Model/Object+Dictionary.swift`)_

Generated: `ObjectDictionary.kt`

- **[Medium]** Object: extension → extension members — `Object` (from Model/Object+Dictionary.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## AddSoundCell  _(from `View/AddSoundCell.swift`)_

Generated: `AddSoundCell.kt`

- **[Medium]** AddSoundCell: unused view class — `AddSoundCell` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## ArchiveSettingCell  _(from `View/ArchiveSettingCell.swift`)_

Generated: `ArchiveSettingCell.kt`

- **[Medium]** ArchiveSettingCell: class → class — `ArchiveSettingCell` (from View/ArchiveSettingCell.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to BaseTableViewCell<ArchiveSettingCellViewModel> weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).

## ArchiveSettingCellViewModel  _(from `View/ArchiveSettingCellViewModel.swift`)_

Generated: `ArchiveSettingCellViewModel.kt`

- **[Medium]** ArchiveSettingCellViewModel: class → class — `ArchiveSettingCellViewModel` (from View/ArchiveSettingCellViewModel.swift) was declared in Kotlin with its stored properties.

## BaseTableViewCell  _(from `View/BaseTableViewCell.swift`)_

Generated: `BaseTableViewCell.kt`

- **[Medium]** BaseTableViewCell: class → class — `BaseTableViewCell` (from View/BaseTableViewCell.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## BKButton  _(from `View/BKButton.swift`)_

Generated: `BKButton.kt`

- **[Medium]** BKButton: unused view class — `BKButton` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## BKDropDownCell  _(from `View/BKDropDownCell.swift`)_

Generated: `BKDropDownCell.kt`

- **[Low]** BKDropDownCell: class → class — `BKDropDownCell` (from View/BKDropDownCell.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func awakeFromNib (the body uses a `super` call; also not translatable as an expression tree: `super` - `super.awakeFromNib()`); func setSelected (part of the body has no direct Kotlin spelling; also not translatable as an expression tree: the implicit member `.clear` (no single enum in the project declares it)). Also: its conformance(s) to DropDownCell weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).

## BKLabel  _(from `View/BKLabel.swift`)_

Generated: `BKLabel.kt`

- **[Medium]** BKLabel: unused view class — `BKLabel` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## BorderTextField  _(from `View/BorderTextField.swift`)_

Generated: `BorderTextField.kt`

- **[Medium]** InsetTextField, BorderTextField: unused view class — `InsetTextField, BorderTextField` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## DonateCell  _(from `View/DonateCell.swift`)_

Generated: `DonateCell.kt`

- **[Medium]** DonateCell: unused view class — `DonateCell` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## DropBoxView  _(from `View/DropBoxView.swift`)_

Generated: `DropBoxView.kt`

- **[Medium]** DropBoxView: unused view class — `DropBoxView` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## GesturePassTextView  _(from `View/GesturePassTextView.swift`)_

Generated: `GesturePassTextView.kt`

- **[Medium]** GesturePassTextView: unused view class — `GesturePassTextView` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## GlassView  _(from `View/GlassView.swift`)_

Generated: `GlassView.kt`

- **[Medium]** GlassView: code-built view — `GlassView` is a composable written from its code-built UIKit class (a closed shape of ADR 0025: a surface, a row, a card, a button, a segmented control or a highlighter), not a class of the node runtime. A blur is not drawn (its fill is the legacy surface), and what the class does that the shape does not name is not carried: compare it with the iOS view.

## GradientButton  _(from `View/GradientButton.swift`)_

Generated: `GradientButton.kt`

- **[Medium]** GradientButton: unused view class — `GradientButton` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## HUD  _(from `View/HUD.swift`)_

Generated: `HUD.kt`

- **[Medium]** BarkProgressHUD: class → class — `BarkProgressHUD` (from View/HUD.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to SVProgressHUD weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).
- **[Medium]** ProgressHUD: class → class — `ProgressHUD` (from View/HUD.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** top-level declarations in View/HUD.swift: globals → top-level declarations — The top-level declarations of View/HUD.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## InsetView  _(from `View/InsetView.swift`)_

Generated: `InsetView.kt`

- **[Medium]** InsetView: unused view class — `InsetView` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## LabelCell  _(from `View/LabelCell.swift`)_

Generated: `LabelCell.kt`

- **[Medium]** LabelCell: unused view class — `LabelCell` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## MessageSettingFooter  _(from `View/MessageSettingFooter.swift`)_

Generated: `MessageSettingFooter.kt`

- **[Medium]** MessageSettingFooter: unused view class — `MessageSettingFooter` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## MutableTextCell  _(from `View/MutableTextCell.swift`)_

Generated: `MutableTextCell.kt`

- **[Medium]** MutableTextCell: class → class — `MutableTextCell` (from View/MutableTextCell.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to BaseTableViewCell<MutableTextCellViewModel> weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).

## MutableTextCellViewModel  _(from `View/MutableTextCellViewModel.swift`)_

Generated: `MutableTextCellViewModel.kt`

- **[Medium]** MutableTextCellViewModel: class → class — `MutableTextCellViewModel` (from View/MutableTextCellViewModel.swift) was declared in Kotlin with its stored properties.

## ServerListTableViewCell  _(from `View/ServerListTableViewCell.swift`)_

Generated: `ServerListTableViewCell.kt`

- **[Low]** ServerListTableViewCell: class → class — `ServerListTableViewCell` (from View/ServerListTableViewCell.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func stateDidSet (the `switch` subject `state`'s type isn't known; also not translatable as an expression tree: a nested or value pattern in a `case` - `switch state {             case .some(true):                 stateImageView.alpha = 1     ...`). Also: its conformance(s) to BaseTableViewCell<ServerListTableViewCellViewModel> weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).

## ServerListTableViewCellViewModel  _(from `View/ServerListTableViewCellViewModel.swift`)_

Generated: `ServerListTableViewCellViewModel.kt`

- **[Low]** ServerListTableViewCellViewModel: class → class — `ServerListTableViewCellViewModel` (from View/ServerListTableViewCellViewModel.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: name (no default and not set by a translatable init; lateinit / zero value); key (no default and not set by a translatable init; lateinit / zero value); state (no default and not set by a translatable init; lateinit / zero value).

## SettingSectionHeader  _(from `View/SettingSectionHeader.swift`)_

Generated: `SettingSectionHeader.kt`

- **[Medium]** SettingSectionHeader, SettingSectionFooter: unused view class — `SettingSectionHeader, SettingSectionFooter` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## SoundCell  _(from `View/SoundCell.swift`)_

Generated: `SoundCell.kt`

- **[Medium]** SoundCell: class → class — `SoundCell` (from View/SoundCell.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: its conformance(s) to BaseTableViewCell<SoundCellViewModel> weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).

## SoundCellViewModel  _(from `View/SoundCellViewModel.swift`)_

Generated: `SoundCellViewModel.kt`

- **[Medium]** SoundCellViewModel: class → class — `SoundCellViewModel` (from View/SoundCellViewModel.swift) was declared in Kotlin with its stored properties.

## SpacerCell  _(from `View/SpacerCell.swift`)_

Generated: `SpacerCell.kt`

- **[Medium]** SpacerCell: unused view class — `SpacerCell` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## TextCell  _(from `View/TextCell.swift`)_

Generated: `TextCell.kt`

- **[Medium]** DetailTextCell: unused view class — `DetailTextCell` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## UINavigationItem+Extension  _(from `View/UINavigationItem+Extension.swift`)_

Generated: `UINavigationItemExtension.kt`

- **[Medium]** UINavigationItemPosition: enum → enum class — `UINavigationItemPosition` (from View/UINavigationItem+Extension.swift) was declared in Kotlin with its stored properties.
- **[Low]** UINavigationItem: extension → extension members — `UINavigationItem` (from View/UINavigationItem+Extension.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func setBarButtonItems (the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`); also not translatable as an expression tree: the implicit member `.fixedSpace` (no single enum in the project declares it)).
- **[Low]** setLeftBarButtonItem declined — `setLeftBarButtonItem` uses `UINavigationItem`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** setRightBarButtonItem declined — `setRightBarButtonItem` uses `UINavigationItem`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** setBarButtonItems declined — `setBarButtonItems` uses `UINavigationItem`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## HomeDocumentsCard  _(from `View/Home/HomeDocumentsCard.swift`)_

Generated: `HomeDocumentsCard.kt`

- **[Medium]** HomeDocumentsCard: code-built view — `HomeDocumentsCard` is a composable written from its code-built UIKit class (a closed shape of ADR 0025: a surface, a row, a card, a button, a segmented control or a highlighter), not a class of the node runtime. A blur is not drawn (its fill is the legacy surface), and what the class does that the shape does not name is not carried: compare it with the iOS view.

## HomeExampleCard  _(from `View/Home/HomeExampleCard.swift`)_

Generated: `HomeExampleCard.kt`

- **[Medium]** HomeExampleCard: code-built view — `HomeExampleCard` is a composable written from its code-built UIKit class (a closed shape of ADR 0025: a surface, a row, a card, a button, a segmented control or a highlighter), not a class of the node runtime. A blur is not drawn (its fill is the legacy surface), and what the class does that the shape does not name is not carried: compare it with the iOS view.

## HomeExampleSegmentedControl  _(from `View/Home/HomeExampleSegmentedControl.swift`)_

Generated: `HomeExampleSegmentedControl.kt`

- **[Medium]** HomeExampleSegmentedControl: code-built view — `HomeExampleSegmentedControl` is a composable written from its code-built UIKit class (a closed shape of ADR 0025: a surface, a row, a card, a button, a segmented control or a highlighter), not a class of the node runtime. A blur is not drawn (its fill is the legacy surface), and what the class does that the shape does not name is not carried: compare it with the iOS view.

## HomeFlatButton  _(from `View/Home/HomeFlatButton.swift`)_

Generated: `HomeFlatButton.kt`

- **[Medium]** HomeFlatButton: code-built view — `HomeFlatButton` is a composable written from its code-built UIKit class (a closed shape of ADR 0025: a surface, a row, a card, a button, a segmented control or a highlighter), not a class of the node runtime. A blur is not drawn (its fill is the legacy surface), and what the class does that the shape does not name is not carried: compare it with the iOS view.

## HomeGlassButton  _(from `View/Home/HomeGlassButton.swift`)_

Generated: `HomeGlassButton.kt`

- **[Medium]** HomeGlassButton: code-built view — `HomeGlassButton` is a composable written from its code-built UIKit class (a closed shape of ADR 0025: a surface, a row, a card, a button, a segmented control or a highlighter), not a class of the node runtime. A blur is not drawn (its fill is the legacy surface), and what the class does that the shape does not name is not carried: compare it with the iOS view.

## HomePermissionCard  _(from `View/Home/HomePermissionCard.swift`)_

Generated: `HomePermissionCard.kt`

- **[Medium]** HomePermissionCard: code-built view — `HomePermissionCard` is a composable written from its code-built UIKit class (a closed shape of ADR 0025: a surface, a row, a card, a button, a segmented control or a highlighter), not a class of the node runtime. A blur is not drawn (its fill is the legacy surface), and what the class does that the shape does not name is not carried: compare it with the iOS view.

## HomeSettingRow  _(from `View/Home/HomeSettingRow.swift`)_

Generated: `HomeSettingRow.kt`

- **[Medium]** HomeSettingRow: code-built view — `HomeSettingRow` is a composable written from its code-built UIKit class (a closed shape of ADR 0025: a surface, a row, a card, a button, a segmented control or a highlighter), not a class of the node runtime. A blur is not drawn (its fill is the legacy surface), and what the class does that the shape does not name is not carried: compare it with the iOS view.

## HomeSettingsCard  _(from `View/Home/HomeSettingsCard.swift`)_

Generated: `HomeSettingsCard.kt`

- **[Medium]** HomeSettingsCard: code-built view — `HomeSettingsCard` is a composable written from its code-built UIKit class (a closed shape of ADR 0025: a surface, a row, a card, a button, a segmented control or a highlighter), not a class of the node runtime. A blur is not drawn (its fill is the legacy surface), and what the class does that the shape does not name is not carried: compare it with the iOS view.

## HomeSplitButton  _(from `View/Home/HomeSplitButton.swift`)_

Generated: `HomeSplitButton.kt`

- **[Medium]** HomeSplitButton: code-built view — `HomeSplitButton` is a composable written from its code-built UIKit class (a closed shape of ADR 0025: a surface, a row, a card, a button, a segmented control or a highlighter), not a class of the node runtime. A blur is not drawn (its fill is the legacy surface), and what the class does that the shape does not name is not carried: compare it with the iOS view.

## CustomTapTextView  _(from `View/MessageList/CustomTapTextView.swift`)_

Generated: `CustomTapTextView.kt`

- **[Medium]** CustomTapTextView: unused view class — `CustomTapTextView` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## MessageGroupHeaderView  _(from `View/MessageList/MessageGroupHeaderView.swift`)_

Generated: `MessageGroupHeaderView.kt`

- **[Medium]** MessageGroupHeaderView: class → class — `MessageGroupHeaderView` (from View/MessageList/MessageGroupHeaderView.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## MessageGroupMoreView  _(from `View/MessageList/MessageGroupMoreView.swift`)_

Generated: `MessageGroupMoreView.kt`

- **[Medium]** MessageGroupMoreView: class → class — `MessageGroupMoreView` (from View/MessageList/MessageGroupMoreView.swift) was declared in Kotlin with its stored properties.

## MessageItemView  _(from `View/MessageList/MessageItemView.swift`)_

Generated: `MessageItemView.kt`

- **[Low]** MessageItemView: class → class — `MessageItemView` (from View/MessageList/MessageItemView.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: init(...) (it does more than assign values to properties). Also: `init()` was not translated: the implicit member `.clear` (no single enum in the project declares it).
- **[Low]** MessageItemView: extension → extension members — `MessageItemView` (from View/MessageList/MessageItemView.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func setMessage (the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`); also not translatable as an expression tree: Kingfisher's `kf.setImage` is translated only where a screen's UIImageView closure loads one absolute http(s) string-literal URL (Coil's SubcomposeAsyncImage); a call anywhere else, such as a view model, a controller method or a URL that is a variable, has no image view to set here and is not translated).
- **[Low]** MessageItemView: extension → extension members — `MessageItemView` (from View/MessageList/MessageItemView.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func saveImageToAlbum (the body uses concurrency (`DispatchQueue`/`Task`); also not translatable as an expression tree: the implicit member `.addOnly` (no single enum in the project declares it)).
- **[Medium]** UIImageView: extension → extension members — `UIImageView` (from View/MessageList/MessageItemView.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** MessageItemView..imageCache declined — `MessageItemView..imageCache` uses `ImageCache`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** getImageCache declined — `getImageCache` uses `ImageCache`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** layoutImageView declined — `layoutImageView` uses `UIScreen`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## MessageListSkeletonView  _(from `View/MessageList/MessageListSkeletonView.swift`)_

Generated: `MessageListSkeletonView.kt`

- **[Low]** MessageListSkeletonView: class → class — `MessageListSkeletonView` (from View/MessageList/MessageListSkeletonView.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: var placeholderColor (part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding); also not translatable as an expression tree: the implicit member `.dark` (no single enum in the project declares it)); a closure-initialized property with an early `return`.
- **[Low]** MessageListSkeletonCardView: class → class — `MessageListSkeletonCardView` (from View/MessageList/MessageListSkeletonView.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func setupUI (the body uses a destructuring `for`; also not translatable as an expression tree: the implicit member `.clear` (no single enum in the project declares it)); func makePlaceholderBar (part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding); also not translatable as an expression tree: the implicit member `.continuous` (no single enum in the project declares it)).
- **[Low]** MessageListSkeletonView.setupUI declined — `MessageListSkeletonView.setupUI` uses `safeAreaLayoutGuide`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** MessageListSkeletonView.buildCards declined — `MessageListSkeletonView.buildCards` uses `traitCollection`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## MessageTableViewCell  _(from `View/MessageList/MessageTableViewCell.swift`)_

Generated: `MessageTableViewCell.kt`

- **[Low]** MessageTableViewCell: class → class — `MessageTableViewCell` (from View/MessageList/MessageTableViewCell.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: init(...) (partly translated: the implicit member `.clear` (no single enum in the project declares it)).
- **[Low]** MessageGroupTableViewCell: class → class — `MessageGroupTableViewCell` (from View/MessageList/MessageTableViewCell.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: init(...) (partly translated: the implicit member `.clear` (no single enum in the project declares it); a postfix `?` - `self?.showGroupMessageAction?(self?.messages.first?.group)`; a postfix `?` - `self?.tapAction?(message, sourceView)`); func messagesDidSet (the body uses a destructuring `for`; also not translatable as an expression tree: a tuple-destructuring `for` - `for (index, item) in messageViews.enumerated() {                 if index < messages.count...`); func refreshViewState (the body uses a destructuring `for`; also not translatable as an expression tree: a tuple-destructuring `for` - `for (index, view) in messageViews.enumerated() {             if isExpanded {              ...`); func refreshLayout (the body uses a destructuring `for`; also not translatable as an expression tree: a tuple-destructuring `for` - `for (index, item) in messageViews.enumerated() {             if index >= maxCount {       ...`).
- **[Low]** MessageGroupTableViewCell: extension → extension members — `MessageGroupTableViewCell` (from View/MessageList/MessageTableViewCell.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: func contextMenuInteraction (the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`); also not translatable as an expression tree: a postfix `?` - `self?.pinAction?()`); func contextMenuInteraction (the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`); also not translatable as an expression tree: the implicit member `.clear` (no single enum in the project declares it)). Also: the conformance(s) it adds (UIContextMenuInteractionDelegate) weren't carried over.
- **[Low]** MessageGroupTableViewCell.contextMenuInteraction declined — `MessageGroupTableViewCell.contextMenuInteraction` uses `UIContextMenuInteraction`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** MessageGroupTableViewCell.groupHeaderTopConstraint declined — `MessageGroupTableViewCell.groupHeaderTopConstraint` uses `Constraint`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** contextMenuInteraction declined — `contextMenuInteraction` uses `UIContextMenuInteraction`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).
- **[Low]** contextMenuInteraction declined — `contextMenuInteraction` uses `UIContextMenuInteraction`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## ShowLessAndClearView  _(from `View/MessageList/ShowLessAndClearView.swift`)_

Generated: `ShowLessAndClearView.kt`

- **[Medium]** ShowLessAndClearView: class → class — `ShowLessAndClearView` (from View/MessageList/ShowLessAndClearView.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** ShowLessView: class → class — `ShowLessView` (from View/MessageList/ShowLessAndClearView.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** ClearView: class → class — `ClearView` (from View/MessageList/ShowLessAndClearView.swift) was declared in Kotlin with its stored properties.
- **[Low]** ShowLessAndClearView.clearViewWidthConstraint declined — `ShowLessAndClearView.clearViewWidthConstraint` uses `Constraint`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## Markdown  _(from ``)_

Generated: `Markdown.kt`

- **[Medium]** swift-markdown -> CommonMark — Apple's swift-markdown (`import Markdown`: `Document(parsing:)`, `MarkupWalker`) is CommonMark on Android: Markdown.kt gives those names over `org.commonmark` (0.21.0, with the strikethrough and task-list extensions, the GitHub-flavoured pieces swift-markdown parses). A node's `children`, `parent`, `plainText` and the node types a walker visits are carried; a node's source range, `format()`, tables, block directives, symbol links and doxygen commands are not (a table is read as the plain text the library gives it).

## OneNativeSystemEvents  _(from ``)_

Generated: `OneNativeSystemEvents.kt`

- **[Medium]** Apple system types -> OneNativeSystemEvents — The Apple enums the lifecycle and notification code names are declared in OneNativeSystemEvents.kt, with their cases.
- **[Low]** AttachEnvironmentOverrides declined — `AttachEnvironmentOverrides` uses `arrayOfNulls`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## OneNativeFoundation  _(from ``)_

Generated: `OneNativeFoundation.kt`

- **[Medium]** localizedStandardContains, localizedDescription -> OneNativeFoundation — `localizedStandardContains` ignores case and diacritics (not the user's locale rules); `localizedDescription` is the throwable's message.
- **[Low]** localizedDescription declined — `localizedDescription` uses `localizedMessage`, which has no Android counterpart in this project, so it was replaced by a TODO stub (the generated code is kept as a comment).

## ScalarTypes  _(from ``)_

Generated: `ScalarTypes.kt`

- **[Medium]** Swift scalar type names — Swift's fixed-width integers and `Never` have no Kotlin declaration, so ScalarTypes.kt aliases the ones the generated code still uses: `Int32` is `Int`, `Int64` is `Long`, `Int16` is `Short`, `Int8` is `Byte`, `Never` is `Nothing`, and the unsigned integers are the signed type that holds their range (`UInt8`, `UInt16` are `Int`; `UInt32` is `Long`; `UInt64` and `UInt` are `Long`, so a value above `Long.MAX_VALUE` wraps). Numeric initialisers (`Int32(x)`, `Double(x)`) became conversions (`x.toInt()`, `x.toDouble()`): a failable `Int("12")` of a String is `toInt()`, which throws on bad input instead of giving nil. Not compiled.

## CryptoSettingController  _(from `Controller/CryptoSettingController.swift`)_

Generated: `CryptoSettingControllerScreen.kt`

- **[Low]** CryptoSettingController: the UILabel `algorithmLabel` sets `font` to something that is not translated (`preferredFont` is not translated), so it uses the default size — the UILabel `algorithmLabel` sets `font` to something that is not translated (`preferredFont` is not translated), so it uses the default size
- **[Low]** CryptoSettingController: the UILabel `modeLabel` sets `font` to something that is not translated (`preferredFont` is not translated), so it uses the default size — the UILabel `modeLabel` sets `font` to something that is not translated (`preferredFont` is not translated), so it uses the default size
- **[Low]** CryptoSettingController: the UILabel `paddingLabel` sets `font` to something that is not translated (`preferredFont` is not translated), so it uses the default size — the UILabel `paddingLabel` sets `font` to something that is not translated (`preferredFont` is not translated), so it uses the default size
- **[Low]** CryptoSettingController: the UILabel `keyLabel` sets `font` to something that is not translated (`preferredFont` is not translated), so it uses the default size — the UILabel `keyLabel` sets `font` to something that is not translated (`preferredFont` is not translated), so it uses the default size
- **[Low]** CryptoSettingController: the UITextField `keyTextField` sets `font`, which is only translated for a UILabel, so it uses the default font — the UITextField `keyTextField` sets `font`, which is only translated for a UILabel, so it uses the default font

## HomeViewController  _(from `Controller/HomeViewController.swift`)_

Generated: `HomeViewControllerScreen.kt`

- **[Low]** HomeViewController: a constraint of `contentStack` was not understood — a constraint of `contentStack` was not understood
- **[Low]** HomeViewController: a constraint of `contentStack` was not understood — a constraint of `contentStack` was not understood
- **[Low]** HomeViewController: in `showQRCode`: a statement was not translated (`presentInNavigation` of a screen this app has not been converted to) — in `showQRCode`: a statement was not translated (`presentInNavigation` of a screen this app has not been converted to)

## MessageListViewController  _(from `Controller/MessageListViewController.swift`)_

Generated: `MessageListViewControllerScreen.kt`

- **[Low]** MessageListViewController: a `SIf` in makeUI was not translated — a `SIf` in makeUI was not translated
- **[Low]** MessageListViewController: a `SIf` in makeUI was not translated — a `SIf` in makeUI was not translated
- **[Low]** MessageListViewController: a `default`, multi-pattern or `where` case in the cell factory was not translated — a `default`, multi-pattern or `where` case in the cell factory was not translated
- **[Low]** MessageListViewController: `expandedGroup` (which groups are open) is the group row's own state — `expandedGroup` (which groups are open) is the group row's own state
- **[Low]** MessageListViewController: the UIView `initialLoadingView` has no children, so nothing is shown for it — the UIView `initialLoadingView` has no children, so nothing is shown for it
- **[Low]** MessageListViewController: cell colours and backgrounds are not translated — cell colours and backgrounds are not translated

## MessageSettingsViewController  _(from `Controller/MessageSettingsViewController.swift`)_

Generated: `MessageSettingsViewControllerScreen.kt`

- **[Low]** MessageSettingsViewController: it uses `SwiftyStoreKit`, which has no Android counterpart in this project — it uses `SwiftyStoreKit`, which has no Android counterpart in this project
- **[Low]** MessageSettingsViewController: the row `.donate` is an in-app purchase (StoreKit), which has no Android counterpart here — the row `.donate` is an in-app purchase (StoreKit), which has no Android counterpart here
- **[Low]** MessageSettingsViewController: cell colours and backgrounds are not translated — cell colours and backgrounds are not translated
- **[Low]** MessageSettingsViewController: the footer link `restoreSubscription` is not shown: it opens no page (the purchase restore has no Android counterpart) — the footer link `restoreSubscription` is not shown: it opens no page (the purchase restore has no Android counterpart)

## NewServerViewController  _(from `Controller/NewServerViewController.swift`)_

Generated: `NewServerViewControllerScreen.kt`

- **[Low]** NewServerViewController: the UIButton `doneButton` sets an image other than `UIImage(systemName: "...")`, which is not translated, so it shows no image — the UIButton `doneButton` sets an image other than `UIImage(systemName: "...")`, which is not translated, so it shows no image
- **[Low]** NewServerViewController: the UILabel `noticeLabel` sets `font` to something that is not translated (`preferredFont` is not translated), so it uses the default size — the UILabel `noticeLabel` sets `font` to something that is not translated (`preferredFont` is not translated), so it uses the default size

## SectionViewController_iPad  _(from `Controller/SectionViewController-iPad.swift`)_

Generated: `SectionViewController_iPadScreen.kt`

- **[Low]** SectionViewController_iPad: the table's cell factory does not switch over its item — the table's cell factory does not switch over its item
- **[Low]** SectionViewController_iPad: it uses the controller's own member `viewControllers`, which the screen does not have — it uses the controller's own member `viewControllers`, which the screen does not have

## ServerListViewController  _(from `Controller/ServerListViewController.swift`)_

Generated: `ServerListViewControllerScreen.kt`

- **[Low]** ServerListViewController: the table's cell factory does not switch over its item — the table's cell factory does not switch over its item

## SoundsViewController  _(from `Controller/SoundsViewController.swift`)_

Generated: `SoundsViewControllerScreen.kt`

- **[Low]** SoundsViewController: the row `.addSound` shows nothing the translator understands — the row `.addSound` shows nothing the translator understands

## CodeScanner  _(from ``)_

Generated: `CodeScanner.kt`

- **[Medium]** DataScannerViewController -> Google code scanner — A `DataScannerViewController` scan became `CodeScanner.scan(formats)` (CodeScanner.kt: Google's code scanner, `GmsBarcodeScanning.getClient(...).startScan()`; the `play-services-code-scanner` dependency, minSdk 23 and the `com.google.mlkit.vision.DEPENDENCIES` = `barcode_ui` meta-data that has Play services download the scanner module at install time were added; `MainActivity.onCreate` calls `CodeScanner.attach(this)`). NO camera permission is added: the Google scanner needs none (verified on its documentation page), even when Info.plist has `NSCameraUsageDescription` for a scan-only app (the report says so). The result is one `ScanResult`: the decoded `code`, `isCancelled` (the user backed out) or `isUnavailable` (any failure of the scan task: no Google Play services, no module, no camera; the page documents no error codes to tell them apart); the two are distinct. A code without text counts as cancelled. Formats map by a table (`.qr`, `.aztec`, `.code128`, `.code39`, `.code93`, `.codabar`, `.dataMatrix`, `.ean13`, `.ean8`, `.upcE`, `.pdf417`); UPC-A, ITF and the all-formats default are not in it and are reported where they occur. A successful decode has not been seen on a device (the Bark emulator camera scene has no QR code): it is on the verify list. Without Play services scanning is unavailable and the app must handle `isUnavailable`. Not translated, reported where they occur: `DataScannerViewController` use beyond one scan (live highlights, `didTapOn`, text recognition), `AVCaptureMetadataOutput` with its capture session (a confirmed non-goal, docs/known-non-goals.md). Not compiled or run on a device.

## DocumentPicker  _(from ``)_

Generated: `DocumentPicker.kt`

- **[Medium]** UIDocumentPickerViewController -> OpenDocument — `DocumentPicker.open(mimeTypes)` is the system document picker on Android (DocumentPicker.kt: `ActivityResultContracts.OpenDocument`, the Storage Access Framework, so no storage permission is needed) and returns a `PickedDocument` (`uri`, `name`, `mimeType`) or null when the user cancels; `DocumentPicker.share(items)` is the `ACTION_SEND` chooser. `MainActivity.onCreate` calls `DocumentPicker.attach(this)`. The file type filter is the MIME types the UTTypes (or `public.*` identifiers) were mapped to. `DocumentPicker.create(name, mimeType, text)` is the system save-as picker (an `ACTION_CREATE_DOCUMENT` intent) writing the text of an exported file. Not translated, reported where they occur: an export other than a text file written to the temporary directory, multiple selection, `directoryURL`, `UIDocumentInteractionController`, and a delegate that does more than show the name of the chosen file.


## Members declined by the compiler (--verify-build)

- Android SDK not found (set ANDROID_HOME); the build was not verified.

## TODO stubs left

12 stub(s), and 14 stub(s) of declined items (counted with the declined items).

| Cause | Count | Example |
|---|---|---|
| not translated — its signature uses parameter `X` | 2 | `app/src/main/java/com/onenative/bark/screens/StringExtension.kt:37` format |
| no cause written beside the stub: closure initializer | 1 | `app/src/main/java/com/onenative/bark/screens/RealmConfiguration.kt:12` closure initializer |
| not translated — the `X` case `X` binds values in a way that can't be mapped; also not translatable as an expr... | 1 | `app/src/main/java/com/onenative/bark/screens/MessageSection.kt:28` identity |
| not translated — the body uses a `X` that isn't the whole body; also not translatable as an expression tree: t... | 1 | `app/src/main/java/com/onenative/bark/screens/ServerManager.kt:156` register |
| uses `CIFilter`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/QRCodeGenerator.kt:36` image |
| uses `NSLock`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:16` lock |
| uses `RxCocoaError`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/Defines.kt:28` castOrThrow |
| uses `UIWindow`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/Client.kt:21` window |
| uses `WidgetHistorySnapshotStore`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/MessageDeletionCoordinator.kt:28` delete |
| uses `arrayOfNulls`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/OneNativeSystemEvents.kt:66` AttachEnvironmentOverrides |
| uses `localizedMessage`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/OneNativeFoundation.kt:23` localizedDescription |

Stubs of declined items (a non-goal or a third-party SDK, reported as declined items):

| Declined item | Count | Example |
|---|---|---|
| Moya target plumbing | 6 | `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:52` method |
| SDK DropDown | 2 | `app/src/main/java/com/onenative/bark/screens/BKDropDownCell.kt:21` awakeFromNib |
| SDK Kingfisher | 2 | `app/src/main/java/com/onenative/bark/screens/MessageImageCleaner.kt:17` imageCache |
| IME marked text | 1 | `app/src/main/java/com/onenative/bark/screens/Operators.kt:24` nonMarkedText |
| SDK CryptoSwift | 1 | `app/src/main/java/com/onenative/bark/screens/Algorithm.kt:98` decrypt |
| SDK Material | 1 | `app/src/main/java/com/onenative/bark/screens/BarkTabBarController.kt:32` viewDidLoad |
| system bar appearance | 1 | `app/src/main/java/com/onenative/bark/screens/BarkSFSafariViewController.kt:21` preferredStatusBarStyle |

- `app/src/main/java/com/onenative/bark/screens/Algorithm.kt:98` decrypt: not translated — the body uses a `X`/`X` block that couldn't be translated (a typed or chained `X`, or no `X` ... (declined item: SDK CryptoSwift)
- `app/src/main/java/com/onenative/bark/screens/BKDropDownCell.kt:21` awakeFromNib: not translated — the body uses a `X` call; also not translatable as an expression tree: `X` (declined item: SDK DropDown)
- `app/src/main/java/com/onenative/bark/screens/BKDropDownCell.kt:49` setSelected: not translated — part of the body has no direct Kotlin spelling; also not translatable as an expression tree: ... (declined item: SDK DropDown)
- `app/src/main/java/com/onenative/bark/screens/BarkSFSafariViewController.kt:21` preferredStatusBarStyle: uses `UIStatusBarStyle`, which has no Android counterpart (declined item: system bar appearance)
- `app/src/main/java/com/onenative/bark/screens/BarkTabBarController.kt:32` viewDidLoad: not translated — the body uses an Apple framework type (UIKit / Foundation `X` / `X`); also not translatable a... (declined item: SDK Material)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:16` lock: uses `NSLock`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:52` method: uses `Moya`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:57` parameterEncoding: uses `ParameterEncoding`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:64` task: uses `Task`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:80` requestTaskWithParameters: uses `Task`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:93` willSend: uses `RequestType`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:110` didReceive: uses `TargetType`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/Client.kt:21` window: uses `UIWindow`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/Defines.kt:28` castOrThrow: uses `RxCocoaError`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/MessageDeletionCoordinator.kt:28` delete: uses `WidgetHistorySnapshotStore`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/MessageImageCleaner.kt:17` imageCache: uses `ImageCache`, which has no Android counterpart (declined item: SDK Kingfisher)
- `app/src/main/java/com/onenative/bark/screens/MessageImageCleaner.kt:60` removeUnreferencedImages: uses `withCheckedContinuation`, which has no Android counterpart (declined item: SDK Kingfisher)
- `app/src/main/java/com/onenative/bark/screens/MessageSection.kt:28` identity: not translated — the `X` case `X` binds values in a way that can't be mapped; also not translatable as an expr...
- `app/src/main/java/com/onenative/bark/screens/OneNativeFoundation.kt:23` localizedDescription: uses `localizedMessage`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/OneNativeSystemEvents.kt:66` AttachEnvironmentOverrides: uses `arrayOfNulls`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/Operators.kt:24` nonMarkedText: uses `UITextInput`, which has no Android counterpart (declined item: IME marked text)
- `app/src/main/java/com/onenative/bark/screens/QRCodeGenerator.kt:36` image: uses `CIFilter`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/RealmConfiguration.kt:12` closure initializer: no cause written beside the stub: closure initializer
- `app/src/main/java/com/onenative/bark/screens/ServerManager.kt:156` register: not translated — the body uses a `X` that isn't the whole body; also not translatable as an expression tree: t...
- `app/src/main/java/com/onenative/bark/screens/StringExtension.kt:37` format: not translated — its signature uses parameter `X`
- `app/src/main/java/com/onenative/bark/screens/StringExtension.kt:46` localized: not translated — its signature uses parameter `X`

## Members declined by the compiler (--verify-build)

- Gradle exited with code 2 but reported no compile errors, so the build was not verified: 

## TODO stubs left

12 stub(s), and 14 stub(s) of declined items (counted with the declined items).

| Cause | Count | Example |
|---|---|---|
| not translated — its signature uses parameter `X` | 2 | `app/src/main/java/com/onenative/bark/screens/StringExtension.kt:37` format |
| no cause written beside the stub: closure initializer | 1 | `app/src/main/java/com/onenative/bark/screens/RealmConfiguration.kt:12` closure initializer |
| not translated — the `X` case `X` binds values in a way that can't be mapped; also not translatable as an expr... | 1 | `app/src/main/java/com/onenative/bark/screens/MessageSection.kt:28` identity |
| not translated — the body uses a `X` that isn't the whole body; also not translatable as an expression tree: t... | 1 | `app/src/main/java/com/onenative/bark/screens/ServerManager.kt:156` register |
| uses `CIFilter`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/QRCodeGenerator.kt:36` image |
| uses `NSLock`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:16` lock |
| uses `RxCocoaError`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/Defines.kt:28` castOrThrow |
| uses `UIWindow`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/Client.kt:21` window |
| uses `WidgetHistorySnapshotStore`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/MessageDeletionCoordinator.kt:28` delete |
| uses `arrayOfNulls`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/OneNativeSystemEvents.kt:66` AttachEnvironmentOverrides |
| uses `localizedMessage`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/OneNativeFoundation.kt:23` localizedDescription |

Stubs of declined items (a non-goal or a third-party SDK, reported as declined items):

| Declined item | Count | Example |
|---|---|---|
| Moya target plumbing | 6 | `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:52` method |
| SDK DropDown | 2 | `app/src/main/java/com/onenative/bark/screens/BKDropDownCell.kt:21` awakeFromNib |
| SDK Kingfisher | 2 | `app/src/main/java/com/onenative/bark/screens/MessageImageCleaner.kt:17` imageCache |
| IME marked text | 1 | `app/src/main/java/com/onenative/bark/screens/Operators.kt:24` nonMarkedText |
| SDK CryptoSwift | 1 | `app/src/main/java/com/onenative/bark/screens/Algorithm.kt:98` decrypt |
| SDK Material | 1 | `app/src/main/java/com/onenative/bark/screens/BarkTabBarController.kt:32` viewDidLoad |
| system bar appearance | 1 | `app/src/main/java/com/onenative/bark/screens/BarkSFSafariViewController.kt:21` preferredStatusBarStyle |

- `app/src/main/java/com/onenative/bark/screens/Algorithm.kt:98` decrypt: not translated — the body uses a `X`/`X` block that couldn't be translated (a typed or chained `X`, or no `X` ... (declined item: SDK CryptoSwift)
- `app/src/main/java/com/onenative/bark/screens/BKDropDownCell.kt:21` awakeFromNib: not translated — the body uses a `X` call; also not translatable as an expression tree: `X` (declined item: SDK DropDown)
- `app/src/main/java/com/onenative/bark/screens/BKDropDownCell.kt:49` setSelected: not translated — part of the body has no direct Kotlin spelling; also not translatable as an expression tree: ... (declined item: SDK DropDown)
- `app/src/main/java/com/onenative/bark/screens/BarkSFSafariViewController.kt:21` preferredStatusBarStyle: uses `UIStatusBarStyle`, which has no Android counterpart (declined item: system bar appearance)
- `app/src/main/java/com/onenative/bark/screens/BarkTabBarController.kt:32` viewDidLoad: not translated — the body uses an Apple framework type (UIKit / Foundation `X` / `X`); also not translatable a... (declined item: SDK Material)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:16` lock: uses `NSLock`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:52` method: uses `Moya`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:57` parameterEncoding: uses `ParameterEncoding`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:64` task: uses `Task`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:80` requestTaskWithParameters: uses `Task`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:93` willSend: uses `RequestType`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:110` didReceive: uses `TargetType`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/Client.kt:21` window: uses `UIWindow`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/Defines.kt:28` castOrThrow: uses `RxCocoaError`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/MessageDeletionCoordinator.kt:28` delete: uses `WidgetHistorySnapshotStore`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/MessageImageCleaner.kt:17` imageCache: uses `ImageCache`, which has no Android counterpart (declined item: SDK Kingfisher)
- `app/src/main/java/com/onenative/bark/screens/MessageImageCleaner.kt:60` removeUnreferencedImages: uses `withCheckedContinuation`, which has no Android counterpart (declined item: SDK Kingfisher)
- `app/src/main/java/com/onenative/bark/screens/MessageSection.kt:28` identity: not translated — the `X` case `X` binds values in a way that can't be mapped; also not translatable as an expr...
- `app/src/main/java/com/onenative/bark/screens/OneNativeFoundation.kt:23` localizedDescription: uses `localizedMessage`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/OneNativeSystemEvents.kt:66` AttachEnvironmentOverrides: uses `arrayOfNulls`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/Operators.kt:24` nonMarkedText: uses `UITextInput`, which has no Android counterpart (declined item: IME marked text)
- `app/src/main/java/com/onenative/bark/screens/QRCodeGenerator.kt:36` image: uses `CIFilter`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/RealmConfiguration.kt:12` closure initializer: no cause written beside the stub: closure initializer
- `app/src/main/java/com/onenative/bark/screens/ServerManager.kt:156` register: not translated — the body uses a `X` that isn't the whole body; also not translatable as an expression tree: t...
- `app/src/main/java/com/onenative/bark/screens/StringExtension.kt:37` format: not translated — its signature uses parameter `X`
- `app/src/main/java/com/onenative/bark/screens/StringExtension.kt:46` localized: not translated — its signature uses parameter `X`

## Members declined by the compiler (--verify-build)

- com/onenative/bark/screens/BarkNavigationController.kt: BarkNavigationController.viewDidLoad declined by the compiler ((the compiler rejected it: Unresolved reference 'navigationBar'))
- com/onenative/bark/screens/BarkTargetType.kt: ProviderCache.provider declined by the compiler ((the compiler rejected it: Unresolved reference 'lock'))
- com/onenative/bark/screens/Defines.kt: castOrThrow declined by the compiler ((the compiler rejected it: Unresolved reference 'Type'))
- com/onenative/bark/screens/GroupMuteSettingManager.kt: GroupMuteSettingManager.init declined by the compiler ((the compiler rejected it: Unresolved reference 'dictionary'))
- com/onenative/bark/screens/GroupPinSettingManager.kt: GroupPinSettingManager.isPinned declined by the compiler ((the compiler rejected it: Unresolved reference 'Self'))
- com/onenative/bark/screens/GroupPinSettingManager.kt: GroupPinSettingManager.toggle declined by the compiler ((the compiler rejected it: Unresolved reference 'Self'))
- com/onenative/bark/screens/GroupPinSettingManager.kt: GroupPinSettingManager..key declined by the compiler ((the compiler rejected it: Conflicting declarations:))
- com/onenative/bark/screens/HomeViewControllerScreen.kt: 1 unresolved import(s) removed
- com/onenative/bark/screens/MessageImageCleaner.kt: MessageImageCleaner.imageUrls declined by the compiler ((the compiler rejected it: Cannot infer type for this parameter. Please specify it explicitly))
- com/onenative/bark/screens/MessageItemModel.kt: MessageItemModel.init declined by the compiler ((the compiler rejected it: 'val' cannot be reassigned))
- com/onenative/bark/screens/MessageListViewControllerScreen.kt: 1 unresolved import(s) removed
- com/onenative/bark/screens/MessageListViewModel.kt: MessageListViewModel.getOrderedGroupNames declined by the compiler ((the compiler rejected it: Unresolved reference 'reserveCapacity'))
- com/onenative/bark/screens/RealmConfiguration.kt: kRealmDefaultConfiguration declined by the compiler ((the compiler rejected it: Property type 'Nothing' needs to be specified explicitly))
- com/onenative/bark/screens/SectionViewModeliPad.kt: SectionViewModel.initSectionItems declined by the compiler ((the compiler rejected it: Unresolved reference 'Icon'))
- com/onenative/bark/screens/ServerManager.kt: ServerManager.register declined by the compiler ((the compiler rejected it: 2 type arguments expected for class 'Result'))
- com/onenative/bark/screens/ServerManager.kt: ServerManager.syncAllServers declined by the compiler ((the compiler rejected it: Cannot infer type for this parameter. Please specify it explicitly))
- com/onenative/bark/screens/SoundsViewControllerScreen.kt: 1 unresolved import(s) removed
- com/onenative/bark/screens/StringExtension.kt: format declined by the compiler ((the compiler rejected it: Unresolved reference 'CVarArg'))
- com/onenative/bark/screens/StringExtension.kt: localized declined by the compiler ((the compiler rejected it: Unresolved reference 'CVarArg'))
- com/onenative/bark/screens/WidgetHistoryModels.kt: WidgetHistoryMessage declined by the compiler ((a compile error in the declaration))
- com/onenative/bark/screens/WidgetHistoryModels.kt: WidgetHistorySnapshot.availableGroups declined by the compiler ((the compiler rejected it: Cannot infer type for this parameter. Please specify it explicitly))
- com/onenative/bark/screens/WidgetHistoryModels.kt: WidgetHistorySnapshot.recentMessages declined by the compiler ((the compiler rejected it: Cannot infer type for this parameter. Please specify it explicitly))
- com/onenative/bark/screens/WidgetHistorySnapshotSupport.kt: widgetSnapshotItems declined by the compiler ((the compiler rejected it: No parameter with name 'message' found))
- 10 member(s) declined by the type-level cascade in 18 file(s)
- com/onenative/bark/screens/WidgetHistoryModels.kt: WidgetHistoryMessageCodec declined by the compiler ((a compile error in the class header))
- com/onenative/bark/screens/WidgetHistoryModels.kt: WidgetHistorySnapshot declined by the compiler ((a compile error in the declaration))
- com/onenative/bark/screens/WidgetHistorySnapshotSupport.kt: widgetSnapshotItems declined by the compiler ((the compiler rejected it: Unresolved reference 'WidgetHistoryMessage'))
- 10 member(s) declined by the type-level cascade in 18 file(s)
- com/onenative/bark/screens/WidgetHistoryModels.kt: WidgetHistorySnapshotCodec declined by the compiler ((a compile error in the class header))
- 8 member(s) declined by the type-level cascade in 17 file(s)

## TODO stubs left

13 stub(s), and 16 stub(s) of declined items (counted with the declined items).

| Cause | Count | Example |
|---|---|---|
| not translated — the compiler rejected it: Cannot infer type for this parameter. Please specify it explicitly | 2 | `app/src/main/java/com/onenative/bark/screens/MessageImageCleaner.kt:24` imageUrls |
| not translated — the compiler rejected it: Unresolved reference 'Self' | 2 | `app/src/main/java/com/onenative/bark/screens/GroupPinSettingManager.kt:24` isPinned |
| not translated — the `X` case `X` binds values in a way that can't be mapped; also not translatable as an expr... | 1 | `app/src/main/java/com/onenative/bark/screens/MessageSection.kt:28` identity |
| not translated — the compiler rejected it: Unresolved reference 'lock' | 1 | `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:37` provider |
| not translated — the compiler rejected it: Unresolved reference 'reserveCapacity' | 1 | `app/src/main/java/com/onenative/bark/screens/MessageListViewModel.kt:117` getOrderedGroupNames |
| uses `AttachEnvironmentOverrides`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/OneNativeSystemEvents.kt:162` AttachEnvironmentOverrides |
| uses `CIFilter`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/QRCodeGenerator.kt:36` image |
| uses `NSLock`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:16` lock |
| uses `UIWindow`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/Client.kt:21` window |
| uses `WidgetHistorySnapshotStore`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/MessageDeletionCoordinator.kt:28` delete |
| uses `localizedMessage`, which has no Android counterpart | 1 | `app/src/main/java/com/onenative/bark/screens/OneNativeFoundation.kt:23` localizedDescription |

Stubs of declined items (a non-goal or a third-party SDK, reported as declined items):

| Declined item | Count | Example |
|---|---|---|
| Moya target plumbing | 6 | `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:56` method |
| SDK DropDown | 2 | `app/src/main/java/com/onenative/bark/screens/BKDropDownCell.kt:21` awakeFromNib |
| SDK Kingfisher | 2 | `app/src/main/java/com/onenative/bark/screens/MessageImageCleaner.kt:17` imageCache |
| SDK Material | 2 | `app/src/main/java/com/onenative/bark/screens/BarkTabBarController.kt:32` viewDidLoad |
| system bar appearance | 2 | `app/src/main/java/com/onenative/bark/screens/BarkNavigationController.kt:18` viewDidLoad |
| IME marked text | 1 | `app/src/main/java/com/onenative/bark/screens/Operators.kt:24` nonMarkedText |
| SDK CryptoSwift | 1 | `app/src/main/java/com/onenative/bark/screens/Algorithm.kt:98` decrypt |

- `app/src/main/java/com/onenative/bark/screens/Algorithm.kt:98` decrypt: not translated — the body uses a `X`/`X` block that couldn't be translated (a typed or chained `X`, or no `X` ... (declined item: SDK CryptoSwift)
- `app/src/main/java/com/onenative/bark/screens/BKDropDownCell.kt:21` awakeFromNib: not translated — the body uses a `X` call; also not translatable as an expression tree: `X` (declined item: SDK DropDown)
- `app/src/main/java/com/onenative/bark/screens/BKDropDownCell.kt:49` setSelected: not translated — part of the body has no direct Kotlin spelling; also not translatable as an expression tree: ... (declined item: SDK DropDown)
- `app/src/main/java/com/onenative/bark/screens/BarkNavigationController.kt:18` viewDidLoad: not translated — the compiler rejected it: Unresolved reference 'navigationBar' (declined item: system bar appearance)
- `app/src/main/java/com/onenative/bark/screens/BarkSFSafariViewController.kt:21` preferredStatusBarStyle: uses `UIStatusBarStyle`, which has no Android counterpart (declined item: system bar appearance)
- `app/src/main/java/com/onenative/bark/screens/BarkTabBarController.kt:32` viewDidLoad: not translated — the body uses an Apple framework type (UIKit / Foundation `X` / `X`); also not translatable a... (declined item: SDK Material)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:16` lock: uses `NSLock`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:37` provider: not translated — the compiler rejected it: Unresolved reference 'lock'
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:56` method: uses `Moya`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:61` parameterEncoding: uses `ParameterEncoding`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:68` task: uses `Task`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:84` requestTaskWithParameters: uses `Task`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:97` willSend: uses `RequestType`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/BarkTargetType.kt:114` didReceive: uses `TargetType`, which has no Android counterpart (declined item: Moya target plumbing)
- `app/src/main/java/com/onenative/bark/screens/Client.kt:21` window: uses `UIWindow`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/GroupPinSettingManager.kt:24` isPinned: not translated — the compiler rejected it: Unresolved reference 'Self'
- `app/src/main/java/com/onenative/bark/screens/GroupPinSettingManager.kt:37` toggle: not translated — the compiler rejected it: Unresolved reference 'Self'
- `app/src/main/java/com/onenative/bark/screens/MessageDeletionCoordinator.kt:28` delete: uses `WidgetHistorySnapshotStore`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/MessageImageCleaner.kt:17` imageCache: uses `ImageCache`, which has no Android counterpart (declined item: SDK Kingfisher)
- `app/src/main/java/com/onenative/bark/screens/MessageImageCleaner.kt:24` imageUrls: not translated — the compiler rejected it: Cannot infer type for this parameter. Please specify it explicitly
- `app/src/main/java/com/onenative/bark/screens/MessageImageCleaner.kt:64` removeUnreferencedImages: uses `withCheckedContinuation`, which has no Android counterpart (declined item: SDK Kingfisher)
- `app/src/main/java/com/onenative/bark/screens/MessageListViewModel.kt:117` getOrderedGroupNames: not translated — the compiler rejected it: Unresolved reference 'reserveCapacity'
- `app/src/main/java/com/onenative/bark/screens/MessageSection.kt:28` identity: not translated — the `X` case `X` binds values in a way that can't be mapped; also not translatable as an expr...
- `app/src/main/java/com/onenative/bark/screens/OneNativeFoundation.kt:23` localizedDescription: uses `localizedMessage`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/OneNativeSystemEvents.kt:162` AttachEnvironmentOverrides: uses `AttachEnvironmentOverrides`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/Operators.kt:24` nonMarkedText: uses `UITextInput`, which has no Android counterpart (declined item: IME marked text)
- `app/src/main/java/com/onenative/bark/screens/QRCodeGenerator.kt:36` image: uses `CIFilter`, which has no Android counterpart
- `app/src/main/java/com/onenative/bark/screens/SectionViewModeliPad.kt:24` initSectionItems: not translated — the compiler rejected it: Unresolved reference 'Icon' (declined item: SDK Material)
- `app/src/main/java/com/onenative/bark/screens/ServerManager.kt:197` syncAllServers: not translated — the compiler rejected it: Cannot infer type for this parameter. Please specify it explicitly
