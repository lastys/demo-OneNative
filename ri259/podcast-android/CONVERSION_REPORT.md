# OneNative Conversion Report

Target platform: **Android**
Screens converted: **102**
Of these, **8** have a screen the app can open; the other **94** are model, helper or controller-class files whose UI was not translated.
Screens found but not yet supported: **1**

## App target

The folder holds several apps. **Recast** (iPhone, `Recast.xcodeproj`) was converted. These were not, and the files only they use were left out (177 Swift files):

- Podcast (iPhone, `old/Podcast.xcodeproj`)

To convert another iPhone or iPad app, name its target: `--app <target>`, or `"app": "<target>"` in `onenative.json` beside the sources.

## Found but not yet supported

OneNative saw these files and recognized what they are, but doesn't translate them yet — nothing was generated for them (they were not silently skipped; see `LOW_CONFIDENCE_CASES.md`, item H8, for the roadmap):

- `Recast/Base.lproj/LaunchScreen.storyboard` (**LaunchScreen**) — Storyboard file — OneNative opened and parsed this file's XML, but its scene's view hierarchy or constraints fall outside the bounded shape H8c currently supports (a single scene, a whitelisted set of plain view types, no nested subview containers, and anchor-style constraints only). See LOW_CONFIDENCE_CASES.md, item H8, for exactly what's in and out of bounds. The rule that refused it: the view controller has no customClass, so there is no screen name to generate.

## Source files not converted

**Unit tests.** The app's tests are not converted. Write them again for the Android app, or run them on the iOS app only:

- `old/PodcastTests/PodcastTests.swift:12` (`PodcastTests`)
- `old/PodcastUITests/PodcastUITests.swift:11` (`PodcastUITests`)

## App lifecycle (AppDelegate/SceneDelegate)

Recognized `AppDelegate`/`SceneDelegate` app-launch and foreground/background events — merged into `Application.kt`/`MainActivity.kt` rather than a per-screen file (see `LOW_CONFIDENCE_CASES.md`, item J1):

- **[Low]** App lifecycle: AppDelegate.application(_:didFinishLaunchingWithOptions:) — Couldn't be translated and is a TODO(...) body with the Swift kept in a comment — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`).

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** Manifest permission INTERNET — `android.permission.INTERNET` was added because the source uses URLSession/Moya/Alamofire.
- **[Medium]** Manifest usesCleartextTraffic — `android:usesCleartextTraffic="true"` was added because the Info.plist allows plain `http` to every server (`NSAppTransportSecurity`). Remove it if every server the app calls uses https.
- **[Medium]** Asset images — 24 vector (SVG or PDF) image set(s) became vector drawables in res/drawable: arts_tile, business_tile, comedy_tile, education_tile, games_tile, government_tile, health_tile, kids_tile, music_tile, religion_tile, science_tile, society_culture_tile, sports_tile, tech_tile, tv_film_tile, home_tab_bar_selected, home_tab_bar_unselected, library_tab_bar_selected, library_tab_bar_unselected, search_tab_bar_selected, search_tab_bar_unselected, download_icon, downloaded_icon, play_icon.
- **[Medium]** Asset images — 17 image set(s) were copied to res/drawable-*dpi (the highest scale of each, names lower-cased to [a-z0-9_]): blue, green, red, yellow, news_tile, davechang, series_img_1, series_img_2, down_arrow_icon, next, oval, play_artwork_overlay, player_pause_icon, player_play_icon, player_skip_backward_icon, player_skip_forward_icon, settingsbutton.
- **[Medium]** Launch screen — The launch storyboard `LaunchScreen` is translated from its background color and image only: the image is centered at its natural size. `UILaunchScreen` became the `Theme.OneNative.Launch` theme: the launch_background color as the window background, and the Android 12 splash screen attributes.
- **[Medium]** Unmapped assets — Not converted: AppIcon.appiconset: appiconset assets are not converted; AppIcon.appiconset: no usable light PNG icon (dark and tinted icons are not translated).
- **[Low]** Declined: app window and safe-area insets — 2 use(s) of app window and safe-area insets, a non-goal (docs/known-non-goals.md), were NOT translated: `Recast/AppDelegate.swift:31`, `Recast/AppDelegate.swift:54`.
- **[Low]** Declined: memory warning — 1 use(s) of memory warning, a non-goal (docs/known-non-goals.md), were NOT translated: `Recast/PodcastDetailViewController.swift:138`.
- **[Low]** Declined: rotation callback — 2 use(s) of rotation callback, a non-goal (docs/known-non-goals.md), were NOT translated: `Recast/PodcastDetailViewController.swift:131`, `Recast/Utilities/ViewController.swift:109`.
- **[Low]** Declined: system bar appearance — 4 use(s) of system bar appearance, a non-goal (docs/known-non-goals.md), were NOT translated: `Recast/Discover/MainSearchViewController.swift:90`, `Recast/Utilities/NavigationController.swift:16`, `Recast/Utilities/ViewController.swift:65`, `Recast/Utilities/ViewController.swift:74`.
- **[Low]** Declined: SDK Crashlytics — 1 use(s) of the third-party SDK `Crashlytics` were left to you (OneNative translates only the platform and the libraries it knows): `Recast/AppDelegate.swift:12`.
- **[Low]** Declined: SDK Draft — 2 use(s) of the third-party SDK `Draft` were left to you (OneNative translates only the platform and the libraries it knows): `Recast/iTunesPodcasts/iTunesSearch/Models.swift:10`, `Recast/iTunesPodcasts/iTunesSearch/SearchEndpoint.swift:10`.
- **[Low]** Declined: SDK Fabric — 1 use(s) of the third-party SDK `Fabric` were left to you (OneNative translates only the platform and the libraries it knows): `Recast/AppDelegate.swift:11`.
- **[Low]** Declined: SDK Kingfisher — 4 use(s) of the third-party SDK `Kingfisher` were left to you (OneNative translates only the platform and the libraries it knows): `Recast/Cells/PodcastTableViewCell.swift:10`, `Recast/Discover/MainSearchDataSourceDelegate.swift:10`, `Recast/PlayerViewController.swift:13`, `Recast/PodcastDetailViewController.swift:11`.

## Deployment target

`minSdk = 26`.

- The source declares iOS 11, which maps to Android API 26 by release year.

## CustomNavigationBar  _(from `CustomNavigationBar.swift`)_

Generated: `CustomNavigationBar.kt`

- **[Medium]** CustomNavigationBar: class → class — `CustomNavigationBar` (from CustomNavigationBar.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** System API `DateFormatter` — `dateFormat`, `string(from:)` and `date(from:)` over ICU, with `locale` and `timeZone` (the device's by default); the pattern letters are the same. The styles are ICU's, in the device's language.
- **[Medium]** System API `*.bytes` — CryptoSwift's `.bytes`: the support library's extensions on a `String` (its UTF-8 bytes) and on `Data` (a copy); Kotlin picks the one for the receiver's type, and a receiver of another type does not compile (ios-feature-gaps ticket 20).
- **[Low]** Runs, but does less than UIKit: A blur — Lines 20, 87 of `CustomNavigationBar.swift`. A `UIVisualEffectView` is its material's tint over what is behind it; nothing behind it is blurred (Android blurs a whole window, not what lies behind one view). It compiles and leaves no stub, so the count of stubs does not show it (remaining-issues 259).
- **[Medium]** Types named like Kotlin standard-library types — All generated files share one package, so a top-level type named like a Kotlin default import hides it for the whole project (a project `Pair` made every converted tuple `Pair<A, B>` an error). Renamed in the Swift source before conversion: `Result` -> `ResultSwift`. Every reference to the type was renamed, not text inside strings and comments, member names, enum cases or a nested type of that name. A string that names the type at run time (`String(describing:)`, a `NSStringFromClass`, a Codable type name) still carries the new name.
- **[Low]** Not in the output: operator `==` (Recast/iTunesPodcasts/Extensions/Array + Equatable.swift:33) — `==` isn't translated: a Kotlin data class compares all its properties, any other class only whether both are the same object. Write an `equals` by hand when the Swift compares something else
- **[Low]** Not in the output: operator `==` of `ITunesNamespace` (Recast/iTunesPodcasts/Models/iTunes/iTunesNamespace.swift:31) — `==` isn't translated: a Kotlin data class compares all its properties, any other class only whether both are the same object. Write an `equals` by hand when the Swift compares something else
- **[Low]** Not in the output: operator `==` of `ITunesOwner` (Recast/iTunesPodcasts/Models/iTunes/iTunesOwner.swift:48) — `==` isn't translated: a Kotlin data class compares all its properties, any other class only whether both are the same object. Write an `equals` by hand when the Swift compares something else
- **[Low]** Not in the output: operator `==` of `Episode` (Recast/iTunesPodcasts/Models/RSS/Episode.swift:31) — `==` isn't translated: a Kotlin data class compares all its properties, any other class only whether both are the same object. Write an `equals` by hand when the Swift compares something else
- **[Low]** Not in the output: operator `==` of `TextInput` (Recast/iTunesPodcasts/Models/RSS/TextInput.swift:32) — `==` isn't translated: a Kotlin data class compares all its properties, any other class only whether both are the same object. Write an `equals` by hand when the Swift compares something else
- **[Low]** Start screen — The app starts on the tabs of `TabBarController`: `HomeViewController`, `DiscoverTopicsViewController`. A placeholder stands for: `HomeViewController` was not converted; `DiscoverTopicsViewController` was not converted. A tab's separate selected image is not carried.

## EpisodeFilterView  _(from `EpisodeFilterView.swift`)_

Generated: `EpisodeFilterView.kt`

- **[Medium]** FilterType: enum → enum class — `FilterType` (from EpisodeFilterView.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** EpisodeFilterDelegate: protocol → interface — `EpisodeFilterDelegate` (from EpisodeFilterView.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** EpisodeFilterView: class → class — `EpisodeFilterView` (from EpisodeFilterView.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Runs, but does less than UIKit: Animations — Line 102 of `EpisodeFilterView.swift`. Nothing moves in between: `UIView.animate` sets the end values at once and calls its completion after the duration; a layer animation does not run. It compiles and leaves no stub, so the count of stubs does not show it (remaining-issues 259).

## EpisodeUtilityView  _(from `EpisodeUtilityView.swift`)_

Generated: `EpisodeUtilityView.kt`

- **[Medium]** EpisodeUtilityView: class → class — `EpisodeUtilityView` (from EpisodeUtilityView.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## HomeCollectionViewHeader  _(from `HomeCollectionViewHeader.swift`)_

Generated: `HomeCollectionViewHeader.kt`

- **[Medium]** HomeTableViewHeaderViewDelegate: protocol → interface — `HomeTableViewHeaderViewDelegate` (from HomeCollectionViewHeader.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`. Also: its conformance(s) to class weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).
- **[Medium]** Action: enum → enum class — `Action` (from HomeCollectionViewHeader.swift) was declared in Kotlin with its stored properties.
- **[Medium]** HomeCollectionViewHeader: class → class — `HomeCollectionViewHeader` (from HomeCollectionViewHeader.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## MiniNavigationBar  _(from `MiniNavigationBar.swift`)_

Generated: `MiniNavigationBar.kt`

- **[Medium]** MiniNavigationBar: class → class — `MiniNavigationBar` (from MiniNavigationBar.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## NewStickerView  _(from `NewStickerView.swift`)_

Generated: `NewStickerView.kt`

- **[Medium]** NewStickerView: class → class — `NewStickerView` (from NewStickerView.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## PodcastDetailHeaderView  _(from `PodcastDetailHeaderView.swift`)_

Generated: `PodcastDetailHeaderView.kt`

- **[Medium]** PodcastDetailHeaderView: class → class — `PodcastDetailHeaderView` (from PodcastDetailHeaderView.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `PodcastDetailHeaderView` conforms to `UICollectionViewDelegate` but declares no member named `collectionViewDidSelectItemAt`, `collectionViewDidDeselectItemAt` — the generated `PodcastDetailHeaderView : UICollectionViewDelegate` won't compile until it does; `PodcastDetailHeaderView` conforms to `UICollectionViewDataSource` but declares no member named `numberOfSections`, `collectionViewViewForSupplementaryElementOfKindAt` — the generated `PodcastDetailHeaderView : UICollectionViewDataSource` won't compile until it does.

## DataController  _(from `Recast/DataController.swift`)_

Generated: `DataController.kt`

- **[Low]** DataController: class → class — `DataController` (from Recast/DataController.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: persistentContainer (no default and not set by a translatable init; lateinit / zero value).

## DownloadInfo+  _(from `Recast/DownloadInfo+.swift`)_

Generated: `DownloadInfo.kt`

- **[Medium]** DownloadInfo: extension → extension members — `DownloadInfo` (from Recast/DownloadInfo+.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** DownloadInfoStatus: struct → data class — `DownloadInfoStatus` (from Recast/DownloadInfo+.swift) was declared in Kotlin with its stored properties.

## DownloadManager  _(from `Recast/DownloadManager.swift`)_

Generated: `DownloadManager.kt`

- **[Medium]** notification names of DownloadManager: globals → top-level declarations — The top-level declarations of Recast/DownloadManager.swift were declared in Kotlin with its stored properties.
- **[Medium]** DownloadManager: class → class — `DownloadManager` (from Recast/DownloadManager.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** DownloadManager: extension → extension members — `DownloadManager` (from Recast/DownloadManager.swift) was declared in Kotlin with its stored properties.

## HomeViewController  _(from `Recast/HomeViewController.swift`)_

Generated: `HomeViewController.kt`

- **[Medium]** HomeViewController: class → class — `HomeViewController` (from Recast/HomeViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `HomeViewController` conforms to `UICollectionViewDelegate` but declares no member named `collectionViewDidDeselectItemAt` — the generated `HomeViewController : UICollectionViewDelegate` won't compile until it does; `HomeViewController` conforms to `UICollectionViewDelegateFlowLayout` but declares no member named `collectionViewLayoutMinimumLineSpacingForSectionAt`, `collectionViewLayoutMinimumInteritemSpacingForSectionAt`, `collectionViewLayoutReferenceSizeForHeaderInSection`, `collectionViewLayoutReferenceSizeForFooterInSection` — the generated `HomeViewController : UICollectionViewDelegateFlowLayout` won't compile until it does.
- **[Medium]** HomeSubsection: enum → enum class — `HomeSubsection` (from Recast/HomeViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Keys  _(from `Recast/Keys.swift`)_

Generated: `Keys.kt`

- **[Medium]** Keys: enum → enum class — `Keys` (from Recast/Keys.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## PlayerControlsView  _(from `Recast/PlayerControlsView.swift`)_

Generated: `PlayerControlsView.kt`

- **[Medium]** PlayerControlsView: class → class — `PlayerControlsView` (from Recast/PlayerControlsView.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## PlayerHeaderView  _(from `Recast/PlayerHeaderView.swift`)_

Generated: `PlayerHeaderView.kt`

- **[Medium]** PlayerHeaderView: unused view class — `PlayerHeaderView` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.
- **[Low]** Not in the output: `PlayerHeaderViewDelegate` (Recast/PlayerHeaderView.swift:11) — `PlayerHeaderViewDelegate` isn't in any Kotlin file; declare it by hand

## PlayerView  _(from `Recast/PlayerView.swift`)_

Generated: `PlayerView.kt`

- **[Medium]** PlayerView: class → class — `PlayerView` (from Recast/PlayerView.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## PlayerViewController  _(from `Recast/PlayerViewController.swift`)_

Generated: `PlayerViewController.kt`

- **[Medium]** PlayerViewController: class → class — `PlayerViewController` (from Recast/PlayerViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `keyPathsForValuesAffectingValue` of `PlayerViewController` is not carried over: an observed value is read again whenever the player reports a change, so nothing asks which keys change it.
- **[Medium]** top-level declarations in Recast/PlayerViewController.swift: globals → top-level declarations — The top-level declarations of Recast/PlayerViewController.swift were declared in Kotlin with its stored properties.

## TabBarController  _(from `Recast/TabBarController.swift`)_

Generated: `TabBarController.kt`

- **[Medium]** TabBarController: class → class — `TabBarController` (from Recast/TabBarController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `TabBarController` conforms to `UITabBarControllerDelegate` but declares no member named `tabBarControllerShouldSelect` — the generated `TabBarController : UITabBarControllerDelegate` won't compile until it does.

## ContinueListeningCollectionViewCell  _(from `Recast/Cells/ContinueListeningCollectionViewCell.swift`)_

Generated: `ContinueListeningCollectionViewCell.kt`

- **[Medium]** ContinueListeningCollectionViewCell: class → class — `ContinueListeningCollectionViewCell` (from Recast/Cells/ContinueListeningCollectionViewCell.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## EpisodeTableViewCell  _(from `Recast/Cells/EpisodeTableViewCell.swift`)_

Generated: `EpisodeTableViewCell.kt`

- **[Medium]** EpisodeActionDelegate: protocol → interface — `EpisodeActionDelegate` (from Recast/Cells/EpisodeTableViewCell.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`. Also: its conformance(s) to class weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).
- **[Medium]** EpisodeTableViewCell: class → class — `EpisodeTableViewCell` (from Recast/Cells/EpisodeTableViewCell.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## HomeContinueListeningCollectionViewCell  _(from `Recast/Cells/HomeContinueListeningCollectionViewCell.swift`)_

Generated: `HomeContinueListeningCollectionViewCell.kt`

- **[Medium]** HomeContinueListeningCollectionViewCell: class → class — `HomeContinueListeningCollectionViewCell` (from Recast/Cells/HomeContinueListeningCollectionViewCell.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## HomePodcastGridCollectionViewCell  _(from `Recast/Cells/HomePodcastGridCollectionViewCell.swift`)_

Generated: `HomePodcastGridCollectionViewCell.kt`

- **[Medium]** HomePodcastGridCollectionViewCell: class → class — `HomePodcastGridCollectionViewCell` (from Recast/Cells/HomePodcastGridCollectionViewCell.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## PodcastGridCollectionViewCell  _(from `Recast/Cells/PodcastGridCollectionViewCell.swift`)_

Generated: `PodcastGridCollectionViewCell.kt`

- **[Medium]** PodcastGridCollectionViewCell: class → class — `PodcastGridCollectionViewCell` (from Recast/Cells/PodcastGridCollectionViewCell.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## PodcastTableViewCell  _(from `Recast/Cells/PodcastTableViewCell.swift`)_

Generated: `PodcastTableViewCell.kt`

- **[Medium]** PodcastTableViewCell: class → class — `PodcastTableViewCell` (from Recast/Cells/PodcastTableViewCell.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## PodcastTagsCollectionViewCell  _(from `Recast/Cells/PodcastTagsCollectionViewCell.swift`)_

Generated: `PodcastTagsCollectionViewCell.kt`

- **[Medium]** PodcastTagsCollectionViewCell: class → class — `PodcastTagsCollectionViewCell` (from Recast/Cells/PodcastTagsCollectionViewCell.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## TopicsGridCollectionViewCell  _(from `Recast/Cells/TopicsGridCollectionViewCell.swift`)_

Generated: `TopicsGridCollectionViewCell.kt`

- **[Medium]** TopicsGridCollectionViewCell: class → class — `TopicsGridCollectionViewCell` (from Recast/Cells/TopicsGridCollectionViewCell.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## DownloadInfo+CoreDataProperties  _(from `Recast/Core Data/DownloadInfo+CoreDataProperties.swift`)_

Generated: `DownloadInfoCoreDataProperties.kt`

- **[Medium]** DownloadInfo: extension → extension members — `DownloadInfo` (from Recast/Core Data/DownloadInfo+CoreDataProperties.swift) was declared in Kotlin with its stored properties.

## Enclosure+CoreDataProperties  _(from `Recast/Core Data/Enclosure+CoreDataProperties.swift`)_

Generated: `EnclosureCoreDataProperties.kt`

- **[Medium]** Enclosure: extension → extension members — `Enclosure` (from Recast/Core Data/Enclosure+CoreDataProperties.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Episode+CoreDataProperties  _(from `Recast/Core Data/Episode+CoreDataProperties.swift`)_

Generated: `EpisodeCoreDataProperties.kt`

- **[Medium]** Episode: extension → extension members — `Episode` (from Recast/Core Data/Episode+CoreDataProperties.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## ItemSource+CoreDataProperties  _(from `Recast/Core Data/ItemSource+CoreDataProperties.swift`)_

Generated: `ItemSourceCoreDataProperties.kt`

- **[Medium]** ItemSource: extension → extension members — `ItemSource` (from Recast/Core Data/ItemSource+CoreDataProperties.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## ITunesCategory+CoreDataProperties  _(from `Recast/Core Data/ITunesCategory+CoreDataProperties.swift`)_

Generated: `ITunesCategoryCoreDataProperties.kt`

- **[Medium]** ITunesCategory: extension → extension members — `ITunesCategory` (from Recast/Core Data/ITunesCategory+CoreDataProperties.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## ITunesNamespace+CoreDataProperties  _(from `Recast/Core Data/ITunesNamespace+CoreDataProperties.swift`)_

Generated: `ITunesNamespaceCoreDataProperties.kt`

- **[Medium]** PodcastType: enum → enum class — `PodcastType` (from Recast/Core Data/ITunesNamespace+CoreDataProperties.swift) was declared in Kotlin with its stored properties.
- **[Medium]** EpisodeType: enum → enum class — `EpisodeType` (from Recast/Core Data/ITunesNamespace+CoreDataProperties.swift) was declared in Kotlin with its stored properties.
- **[Medium]** ITunesNamespace: extension → extension members — `ITunesNamespace` (from Recast/Core Data/ITunesNamespace+CoreDataProperties.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## ITunesOwner+CoreDataProperties  _(from `Recast/Core Data/ITunesOwner+CoreDataProperties.swift`)_

Generated: `ITunesOwnerCoreDataProperties.kt`

- **[Medium]** ITunesOwner: extension → extension members — `ITunesOwner` (from Recast/Core Data/ITunesOwner+CoreDataProperties.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Podcast+CoreDataProperties  _(from `Recast/Core Data/Podcast+CoreDataProperties.swift`)_

Generated: `PodcastCoreDataProperties.kt`

- **[Medium]** Podcast: extension → extension members — `Podcast` (from Recast/Core Data/Podcast+CoreDataProperties.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## TextInput+CoreDataProperties  _(from `Recast/Core Data/TextInput+CoreDataProperties.swift`)_

Generated: `TextInputCoreDataProperties.kt`

- **[Medium]** TextInput: extension → extension members — `TextInput` (from Recast/Core Data/TextInput+CoreDataProperties.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Topic+CoreDataProperties  _(from `Recast/Core Data/Topic+CoreDataProperties.swift`)_

Generated: `TopicCoreDataProperties.kt`

- **[Medium]** Topic: extension → extension members — `Topic` (from Recast/Core Data/Topic+CoreDataProperties.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## DiscoverCollectionViewCell  _(from `Recast/Discover/DiscoverCollectionViewCell.swift`)_

Generated: `DiscoverCollectionViewCell.kt`

- **[Medium]** DiscoverCollectionViewCell: class → class — `DiscoverCollectionViewCell` (from Recast/Discover/DiscoverCollectionViewCell.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## DiscoverTableViewHeader  _(from `Recast/Discover/DiscoverTableViewHeader.swift`)_

Generated: `DiscoverTableViewHeader.kt`

- **[Medium]** DiscoverTableViewHeader: unused view class — `DiscoverTableViewHeader` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## DiscoverViewController  _(from `Recast/Discover/DiscoverViewController.swift`)_

Generated: `DiscoverViewController.kt`

- **[Medium]** DiscoverViewController: class → class — `DiscoverViewController` (from Recast/Discover/DiscoverViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `DiscoverViewController` conforms to `UICollectionViewDelegate` but declares no member named `collectionViewDidSelectItemAt`, `collectionViewDidDeselectItemAt` — the generated `DiscoverViewController : UICollectionViewDelegate` won't compile until it does; `DiscoverViewController` conforms to `UICollectionViewDelegateFlowLayout` but declares no member named `collectionViewLayoutSizeForItemAt`, `collectionViewLayoutInsetForSectionAt`, `collectionViewLayoutMinimumLineSpacingForSectionAt`, `collectionViewLayoutMinimumInteritemSpacingForSectionAt`, `collectionViewLayoutReferenceSizeForHeaderInSection`, `collectionViewLayoutReferenceSizeForFooterInSection` — the generated `DiscoverViewController : UICollectionViewDelegateFlowLayout` won't compile until it does; `DiscoverViewController` conforms to `UICollectionViewDataSource` but declares no member named `numberOfSections`, `collectionViewViewForSupplementaryElementOfKindAt` — the generated `DiscoverViewController : UICollectionViewDataSource` won't compile until it does.
- **[Medium]** EpisodeDuration: enum → enum class — `EpisodeDuration` (from Recast/Discover/DiscoverViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## MainSearchDataSourceDelegate  _(from `Recast/Discover/MainSearchDataSourceDelegate.swift`)_

Generated: `MainSearchDataSourceDelegate.kt`

- **[Medium]** MainSearchDataSourceDelegate: class → class — `MainSearchDataSourceDelegate` (from Recast/Discover/MainSearchDataSourceDelegate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `MainSearchDataSourceDelegate` conforms to `UITableViewDataSource` but declares no member named `numberOfSections`, `tableViewTitleForHeaderInSection`, `tableViewTitleForFooterInSection` — the generated `MainSearchDataSourceDelegate : UITableViewDataSource` won't compile until it does; `MainSearchDataSourceDelegate` conforms to `UITableViewDelegate` but declares no member named `tableViewEstimatedHeightForRowAt`, `tableViewHeightForHeaderInSection`, `tableViewHeightForFooterInSection`, `tableViewViewForHeaderInSection`, `tableViewViewForFooterInSection` — the generated `MainSearchDataSourceDelegate : UITableViewDelegate` won't compile until it does.

## MainSearchViewController  _(from `Recast/Discover/MainSearchViewController.swift`)_

Generated: `MainSearchViewController.kt`

- **[Medium]** MainSearchViewController: class → class — `MainSearchViewController` (from Recast/Discover/MainSearchViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `MainSearchViewController` conforms to `UISearchBarDelegate` but declares no member named `searchBarTextDidEndEditing`, `searchBarTextDidChange` — the generated `MainSearchViewController : UISearchBarDelegate` won't compile until it does.
- **[Medium]** SearchTableViewDelegate: protocol → interface — `SearchTableViewDelegate` (from Recast/Discover/MainSearchViewController.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`. Also: its conformance(s) to class weren't carried over (a superclass, or a protocol not declared in this project — only an in-project protocol this same pass also translates becomes a real Kotlin interface).

## DateSpec  _(from `Recast/iTunesPodcasts/Dates/DateSpec.swift`)_

Generated: `DateSpec.kt`

- **[Medium]** DateSpec: enum → enum class — `DateSpec` (from Recast/iTunesPodcasts/Dates/DateSpec.swift) was declared in Kotlin with its stored properties.

## ISO8601DateFormatter  _(from `Recast/iTunesPodcasts/Dates/ISO8601DateFormatter.swift`)_

Generated: `ISO8601DateFormatter.kt`

- **[Medium]** ISO8601DateFormatter: class → class — `ISO8601DateFormatter` (from Recast/iTunesPodcasts/Dates/ISO8601DateFormatter.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## RFC3339DateFormatter  _(from `Recast/iTunesPodcasts/Dates/RFC3339DateFormatter.swift`)_

Generated: `RFC3339DateFormatter.kt`

- **[Medium]** RFC3339DateFormatter: class → class — `RFC3339DateFormatter` (from Recast/iTunesPodcasts/Dates/RFC3339DateFormatter.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## RFC822DateFormatter  _(from `Recast/iTunesPodcasts/Dates/RFC822DateFormatter.swift`)_

Generated: `RFC822DateFormatter.kt`

- **[Medium]** RFC822DateFormatter: class → class — `RFC822DateFormatter` (from Recast/iTunesPodcasts/Dates/RFC822DateFormatter.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Data + toUtf8  _(from `Recast/iTunesPodcasts/Extensions/Data + toUtf8.swift`)_

Generated: `DatatoUtf8.kt`

- **[Medium]** Data: extension → extension members — `Data` (from Recast/iTunesPodcasts/Extensions/Data + toUtf8.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## String + toBool  _(from `Recast/iTunesPodcasts/Extensions/String + toBool.swift`)_

Generated: `StringtoBool.kt`

- **[Medium]** String: extension → extension members — `String` (from Recast/iTunesPodcasts/Extensions/String + toBool.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## String + toDate  _(from `Recast/iTunesPodcasts/Extensions/String + toDate.swift`)_

Generated: `StringtoDate.kt`

- **[Medium]** String: extension → extension members — `String` (from Recast/iTunesPodcasts/Extensions/String + toDate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## String + toDuration  _(from `Recast/iTunesPodcasts/Extensions/String + toDuration.swift`)_

Generated: `StringtoDuration.kt`

- **[Medium]** String: extension → extension members — `String` (from Recast/iTunesPodcasts/Extensions/String + toDuration.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## URL + replacingScheme  _(from `Recast/iTunesPodcasts/Extensions/URL + replacingScheme.swift`)_

Generated: `URLreplacingScheme.kt`

- **[Medium]** URL: extension → extension members — `URL` (from Recast/iTunesPodcasts/Extensions/URL + replacingScheme.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Models  _(from `Recast/iTunesPodcasts/iTunesSearch/Models.swift`)_

Generated: `Models.kt`

- **[Medium]** PartialPodcast: protocol → interface — `PartialPodcast` (from Recast/iTunesPodcasts/iTunesSearch/Models.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`.
- **[Medium]** SearchResults: class → class — `SearchResults` (from Recast/iTunesPodcasts/iTunesSearch/Models.swift) was declared in Kotlin with its stored properties.
- **[Low]** Formatter: extension → extension members — `Formatter` (from Recast/iTunesPodcasts/iTunesSearch/Models.swift) was declared in Kotlin, but these members couldn't be translated and are TODO(...) bodies with the Swift kept in a comment: static stored properties in an extension (Kotlin extensions can't add them).
- **[Medium]** SearchResult: class → class — `SearchResult` (from Recast/iTunesPodcasts/iTunesSearch/Models.swift) was declared in Kotlin with its stored properties.

## SearchEndpoint  _(from `Recast/iTunesPodcasts/iTunesSearch/SearchEndpoint.swift`)_

Generated: `SearchEndpoint.kt`

- **[Medium]** SearchEndpoint: struct → data class — `SearchEndpoint` (from Recast/iTunesPodcasts/iTunesSearch/SearchEndpoint.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: a `typealias` member wasn't carried over; `dateDecodingStrategy` of `SearchEndpoint` is not carried over: it is for answers the library decodes by itself, and this one is read by its own `convert`.

## iTunesCategory  _(from `Recast/iTunesPodcasts/Models/iTunes/iTunesCategory.swift`)_

Generated: `ITunesCategory.kt`

- **[Medium]** initializers of ITunesCategory: globals → top-level declarations — The top-level declarations of Recast/iTunesPodcasts/Models/iTunes/iTunesCategory.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Not in the output: operator `==` of `ITunesCategory` (Recast/iTunesPodcasts/Models/iTunes/iTunesCategory.swift:83) — `==` isn't translated: a Kotlin data class compares all its properties, any other class only whether both are the same object. Write an `equals` by hand when the Swift compares something else

## Enclosure  _(from `Recast/iTunesPodcasts/Models/RSS/Enclosure.swift`)_

Generated: `Enclosure.kt`

- **[Medium]** Enclosure: extension → extension members — `Enclosure` (from Recast/iTunesPodcasts/Models/RSS/Enclosure.swift) was declared in Kotlin with its stored properties.
- **[Medium]** initializers of Enclosure: globals → top-level declarations — The top-level declarations of Recast/iTunesPodcasts/Models/RSS/Enclosure.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Not in the output: operator `==` of `Enclosure` (Recast/iTunesPodcasts/Models/RSS/Enclosure.swift:48) — `==` isn't translated: a Kotlin data class compares all its properties, any other class only whether both are the same object. Write an `equals` by hand when the Swift compares something else

## ItemSource  _(from `Recast/iTunesPodcasts/Models/RSS/ItemSource.swift`)_

Generated: `ItemSource.kt`

- **[Medium]** initializers of ItemSource: globals → top-level declarations — The top-level declarations of Recast/iTunesPodcasts/Models/RSS/ItemSource.swift were declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Not in the output: operator `==` of `ItemSource` (Recast/iTunesPodcasts/Models/RSS/ItemSource.swift:68) — `==` isn't translated: a Kotlin data class compares all its properties, any other class only whether both are the same object. Write an `equals` by hand when the Swift compares something else

## mapAttributes  _(from `Recast/iTunesPodcasts/Models/RSS/mapAttributes.swift`)_

Generated: `MapAttributes.kt`

- **[Medium]** Podcast: extension → extension members — `Podcast` (from Recast/iTunesPodcasts/Models/RSS/mapAttributes.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## mapCharacters  _(from `Recast/iTunesPodcasts/Models/RSS/mapCharacters.swift`)_

Generated: `MapCharacters.kt`

- **[Medium]** Podcast: extension → extension members — `Podcast` (from Recast/iTunesPodcasts/Models/RSS/mapCharacters.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Podcast  _(from `Recast/iTunesPodcasts/Models/RSS/Podcast.swift`)_

Generated: `Podcast.kt`

- **[Medium]** Podcast: extension → extension members — `Podcast` (from Recast/iTunesPodcasts/Models/RSS/Podcast.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** Podcast: extension → extension members — `Podcast` (from Recast/iTunesPodcasts/Models/RSS/Podcast.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Not in the output: operator `==` of `Podcast` (Recast/iTunesPodcasts/Models/RSS/Podcast.swift:45) — `==` isn't translated: a Kotlin data class compares all its properties, any other class only whether both are the same object. Write an `equals` by hand when the Swift compares something else

## RSSPath  _(from `Recast/iTunesPodcasts/Models/RSS/RSSPath.swift`)_

Generated: `RSSPath.kt`

- **[Medium]** RSSPath: enum → enum class — `RSSPath` (from Recast/iTunesPodcasts/Models/RSS/RSSPath.swift) was declared in Kotlin with its stored properties.

## FeedDataType  _(from `Recast/iTunesPodcasts/Parser/FeedDataType.swift`)_

Generated: `FeedDataType.kt`

- **[Medium]** FeedDataType: enum → enum class — `FeedDataType` (from Recast/iTunesPodcasts/Parser/FeedDataType.swift) was declared in Kotlin with its stored properties.
- **[Medium]** FeedDataType: extension → extension members — `FeedDataType` (from Recast/iTunesPodcasts/Parser/FeedDataType.swift) was declared in Kotlin with its stored properties.
- **[Medium]** top-level declarations in Recast/iTunesPodcasts/Parser/FeedDataType.swift: globals → top-level declarations — The top-level declarations of Recast/iTunesPodcasts/Parser/FeedDataType.swift were declared in Kotlin with its stored properties.

## FeedParser  _(from `Recast/iTunesPodcasts/Parser/FeedParser.swift`)_

Generated: `FeedParser.kt`

- **[Medium]** FeedParser: class → class — `FeedParser` (from Recast/iTunesPodcasts/Parser/FeedParser.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## FeedParserProtocol  _(from `Recast/iTunesPodcasts/Parser/FeedParserProtocol.swift`)_

Generated: `FeedParserProtocol.kt`

- **[Medium]** FeedParserProtocol: protocol → interface — `FeedParserProtocol` (from Recast/iTunesPodcasts/Parser/FeedParserProtocol.swift) was declared as a Kotlin interface — every requirement's signature was carried over (Kotlin interface members are abstract by default, so no bodies are needed), and every conforming class/struct's matching member was marked `override`. Also: 1 init(...) requirement(s) weren't carried over — Kotlin interfaces have no constructors.

## ParserError  _(from `Recast/iTunesPodcasts/Parser/ParserError.swift`)_

Generated: `ParserError.kt`

- **[Medium]** ParserError: enum → sealed class — `ParserError` (from Recast/iTunesPodcasts/Parser/ParserError.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Result  _(from `Recast/iTunesPodcasts/Parser/Result.swift`)_

Generated: `Result.kt`

- **[Medium]** ResultSwift: enum → sealed class — `ResultSwift` (from Recast/iTunesPodcasts/Parser/Result.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## XMLFeedParser  _(from `Recast/iTunesPodcasts/Parser/XMLFeedParser.swift`)_

Generated: `XMLFeedParser.kt`

- **[Medium]** XMLFeedParser: class → class — `XMLFeedParser` (from Recast/iTunesPodcasts/Parser/XMLFeedParser.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## DummyPodcastSeries  _(from `Recast/Models/DummyPodcastSeries.swift`)_

Generated: `DummyPodcastSeries.kt`

- **[Medium]** DummyPodcastSeries: struct → data class — `DummyPodcastSeries` (from Recast/Models/DummyPodcastSeries.swift) was declared in Kotlin with its stored properties.

## NavigationController  _(from `Recast/Utilities/NavigationController.swift`)_

Generated: `NavigationController.kt`

- **[Medium]** NavigationController: class → class — `NavigationController` (from Recast/Utilities/NavigationController.swift) was declared in Kotlin with its stored properties.

## UIColor+  _(from `Recast/Utilities/UIColor+.swift`)_

Generated: `UIColor.kt`

- **[Medium]** UIColor: extension → extension members — `UIColor` (from Recast/Utilities/UIColor+.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## UILabel+  _(from `Recast/Utilities/UILabel+.swift`)_

Generated: `UILabel.kt`

- **[Medium]** UILabel: extension → extension members — `UILabel` (from Recast/Utilities/UILabel+.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## UIView+  _(from `Recast/Utilities/UIView+.swift`)_

Generated: `UIView.kt`

- **[Medium]** UIView: extension → extension members — `UIView` (from Recast/Utilities/UIView+.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## ViewController  _(from `Recast/Utilities/ViewController.swift`)_

Generated: `ViewController.kt`

- **[Medium]** ViewController: class → class — `ViewController` (from Recast/Utilities/ViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `ViewController` conforms to `UIScrollViewDelegate` but declares no member named `scrollViewWillBeginDragging`, `scrollViewDidEndDecelerating` — the generated `ViewController : UIScrollViewDelegate` won't compile until it does.
- **[Medium]** NavBarType: enum → enum class — `NavBarType` (from Recast/Utilities/ViewController.swift) was declared in Kotlin with its stored properties.

## PreviewPlayerView  _(from `Recast/Views/PreviewPlayerView.swift`)_

Generated: `PreviewPlayerView.kt`

- **[Medium]** PreviewPlayerView: unused view class — `PreviewPlayerView` extends a UIKit view and nothing in the generated app uses it: a screen with a view of it shows the Compose control for its base type, so the class is a note, not stubs. What it does in UIKit (a drawn border, a focus animation, a gradient layer, a hit-test margin) is not carried.

## PDFViewController  _(from `Recast/PDFViewController.swift`)_

Generated: `PDFViewController.kt`

- **[Medium]** PDFViewController: class → class — `PDFViewController` (from Recast/PDFViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Runs, but does less than UIKit: A PDF in a web view — Line 29 of `Recast/PDFViewController.swift`. Android's web view has no PDF viewer: a PDF loaded into it shows an empty page or is downloaded. Open it with the system's viewer (an `ACTION_VIEW` intent) or a PDF library. It compiles and leaves no stub, so the count of stubs does not show it (remaining-issues 259).

## PodcastDetailViewController  _(from `Recast/PodcastDetailViewController.swift`)_

Generated: `PodcastDetailViewController.kt`

- **[Medium]** PodcastDetailViewController: class → class — `PodcastDetailViewController` (from Recast/PodcastDetailViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `PodcastDetailViewController` conforms to `UITableViewDataSource` but declares no member named `numberOfSections`, `tableViewTitleForHeaderInSection`, `tableViewTitleForFooterInSection` — the generated `PodcastDetailViewController : UITableViewDataSource` won't compile until it does; `PodcastDetailViewController` conforms to `UITableViewDelegate` but declares no member named `tableViewEstimatedHeightForRowAt`, `tableViewHeightForHeaderInSection`, `tableViewHeightForFooterInSection`, `tableViewViewForHeaderInSection`, `tableViewViewForFooterInSection` — the generated `PodcastDetailViewController : UITableViewDelegate` won't compile until it does; `didReceiveMemoryWarning` of `PodcastDetailViewController` (the status bar, the orientation) are not carried over: the app's theme and manifest say these.
- **[Low]** Not in the output: `tableView` of `extension PodcastDetailViewController` (Recast/PodcastDetailViewController.swift:158) — no Kotlin function or property has this name; check that what the app does with it is in the output, or write it by hand

## DiscoverTopicsViewController  _(from `Recast/Discover/DiscoverTopicsViewController.swift`)_

Generated: `DiscoverTopicsViewController.kt`

- **[Medium]** DiscoverTopicsViewController: class → class — `DiscoverTopicsViewController` (from Recast/Discover/DiscoverTopicsViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `DiscoverTopicsViewController` conforms to `UICollectionViewDataSource` but declares no member named `numberOfSections`, `collectionViewViewForSupplementaryElementOfKindAt` — the generated `DiscoverTopicsViewController : UICollectionViewDataSource` won't compile until it does; `DiscoverTopicsViewController` conforms to `UICollectionViewDelegate` but declares no member named `collectionViewDidSelectItemAt`, `collectionViewDidDeselectItemAt` — the generated `DiscoverTopicsViewController : UICollectionViewDelegate` won't compile until it does.

## AppDelegate  _(from `Recast/AppDelegate.swift`)_

Generated: `AppDelegate.kt`

- **[Medium]** AppDelegate: class → class — `AppDelegate` (from Recast/AppDelegate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: the callbacks `applicationWillResignActive`, `applicationDidEnterBackground`, `applicationWillEnterForeground`, `applicationDidBecomeActive`, `applicationWillTerminate` of `AppDelegate` are not part of the class: the launch and foreground/background ones are in Application / MainActivity (App lifecycle), any other is not translated; `remoteControlReceived` of `AppDelegate` is not carried over: the headset's buttons reach the app through the remote commands (`MPRemoteCommandCenter`); `didFinishLaunchingSdk` holds what `didFinishLaunching` did with an SDK that has no counterpart; nothing calls it, so port it and call it there.

## CoreData  _(from ``)_

Generated: `CoreData.kt`

No review items — every construct used was a direct, unambiguous mapping.

## CoreDataModels  _(from ``)_

Generated: `CoreDataModels.kt`

- **[Medium]** Core Data -> Room — 10 Core Data entities became Room tables (`CoreDataModels.kt`), behind Core Data's own API over them (`CoreData.kt`: the container, the context, fetch requests, predicates and sort descriptors). A fetch reads the entity's rows and filters them in memory. When an update changes the data model, the installed database is brought to it with its rows (`StoreMigration.kt`), as a lightweight migration does; the rows of an entity that is gone stay in the file, and a mapping model is not translated. There is one context, the view context; background contexts, `NSFetchedResultsController`, iCloud sync, `rollback`, `reset`, merge policies and a custom `==` on an entity are not translated. Room needs the KSP plugin and its dependencies, which the generated build files add.
- **[Low]** categories.append — `setValue(self.categories?.append(string), for: .categories)` in Recast/iTunesPodcasts/Models/RSS/mapCharacters.swift sets `categories` to what `append` returns, which is nothing (Swift's `Void`). It was read as adding to `categories`.

## StoreMigration  _(from ``)_

Generated: `StoreMigration.kt`

No review items — every construct used was a direct, unambiguous mapping.

## DiscoverTopicsViewController  _(from `Recast/Discover/DiscoverTopicsViewController.swift`)_

Generated: `DiscoverTopicsViewControllerScreen.kt`

- **[Medium]** DiscoverTopicsViewController: runs as it is written — `DiscoverTopicsViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## DiscoverViewController  _(from `Recast/Discover/DiscoverViewController.swift`)_

Generated: `DiscoverViewControllerScreen.kt`

- **[Medium]** DiscoverViewController: runs as it is written — `DiscoverViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## HomeViewController  _(from `Recast/HomeViewController.swift`)_

Generated: `HomeViewControllerScreen.kt`

- **[Medium]** HomeViewController: runs as it is written — `HomeViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## MainSearchViewController  _(from `Recast/Discover/MainSearchViewController.swift`)_

Generated: `MainSearchViewControllerScreen.kt`

- **[Medium]** MainSearchViewController: runs as it is written — `MainSearchViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## PDFViewController  _(from `Recast/PDFViewController.swift`)_

Generated: `PDFViewControllerScreen.kt`

- **[Medium]** PDFViewController: runs as it is written — `PDFViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## PlayerViewController  _(from `Recast/PlayerViewController.swift`)_

Generated: `PlayerViewControllerScreen.kt`

- **[Medium]** PlayerViewController: runs as it is written — `PlayerViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## PodcastDetailViewController  _(from `Recast/PodcastDetailViewController.swift`)_

Generated: `PodcastDetailViewControllerScreen.kt`

- **[Medium]** PodcastDetailViewController: runs as it is written — `PodcastDetailViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## ViewController  _(from `Recast/Utilities/ViewController.swift`)_

Generated: `ViewControllerScreen.kt`

- **[Medium]** ViewController: runs as it is written — `ViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## OneNativeNavigation  _(from ``)_

Generated: `OneNativeNavigation.kt`

- **[Medium]** OneNativeNavigation.kt — The coordinators' `UINavigationController`, `UIWindow` and controllers are objects of this file, and the app's NavHost follows them: a push, a presentation, a dismissal and a change of the root are routes. UIKit's own transitions are the NavHost's fade.

## OneNativeOutlets  _(from ``)_

Generated: `OneNativeOutlets.kt`

- **[Medium]** OneNativeOutlets.kt — The outlets of a controller whose own code runs behind its screen: the views the code sets, which the screen shows, and RxCocoa's sources and sinks on them. A table's row is the text of its cell; a cell class of the project is not drawn.

## OneNativeTables  _(from ``)_

Generated: `OneNativeTables.kt`

- **[Medium]** OneNativeTables.kt — `UITableView` and `UICollectionView` with a data source and a delegate, and the flow layout. The rows are the views the app's cells build. Editing, moving and swiping rows, and headers that stay at the top, are not carried.

## OneNativeScreens  _(from ``)_

Generated: `OneNativeScreens.kt`

- **[Medium]** OneNativeScreens.kt — The screen of a controller that builds its views in code: its view under the navigation bar and over the tab bar, with the safe area UIKit gives it.

## OneNativeSearch  _(from ``)_

Generated: `OneNativeSearch.kt`

- **[Medium]** OneNativeSearch.kt — `UISearchBar`, `UISearchController` and the web view.

## OneNativeDraft  _(from ``)_

Generated: `OneNativeDraft.kt`

- **[Medium]** OneNativeDraft.kt — Draft's `endpoint.run().success { }.failure { }`: a GET of the endpoint's host, route and parameters over HTTPS. Written from how the app uses the library, not from the library's own code.

## OneNativeKingfisher  _(from ``)_

Generated: `OneNativeKingfisher.kt`

- **[Medium]** OneNativeKingfisher.kt — Kingfisher's image views, cache and downloader: a picture is kept in memory and in the app's cache folder. Processors, transitions and expiration are not carried.

## OneNativePlayer  _(from ``)_

Generated: `OneNativePlayer.kt`

- **[Medium]** AVPlayer, AVAudioSession, MediaPlayer -> Media3 — The player is Media3's ExoPlayer behind AVPlayer's own names (`OneNativePlayer.kt`): play, pause, seek, rate, time, duration, the end of the item and the periodic observer. The audio session is Android's audio focus: a call or another app's sound pauses the player and posts the interruption, as on iOS, but when another app starts to play music, Android gives the focus for good, so no `ended` follows. `mixWithOthers` and the `ambient` category ask for no focus. The now-playing information and the remote commands are a media session, which headset buttons and other devices use; the position and the duration shown are the player's own. The app has the `audio` background mode, so a `playback` session goes on in the background, in a foreground service, and the notification and the lock screen show it. A seek is exact, so its tolerances change nothing. A player that nothing refers to any more is released after a garbage collection.

## OneNativeVideoPlayer  _(from ``)_

Generated: `OneNativeVideoPlayer.kt`

- **[Medium]** VideoPlayer / AVPlayerViewController -> Media3's PlayerView — The controls are Media3's own. `AVPlayerLayer`, and drawing of your own over the frames (a blur, a transition between videos), is not translated: that is a view to write by hand.

## OneNativePlayerLayer  _(from ``)_

Generated: `OneNativePlayerLayer.kt`

- **[Medium]** AVPlayerLayer -> the pictures of Media3's PlayerView — The view that has the layer shows the video by its `videoGravity`, without controls.

## OneNativePlaybackService  _(from ``)_

Generated: `OneNativePlaybackService.kt`

- **[Medium]** UIBackgroundModes audio -> MediaSessionService — Google Play asks an app with this foreground service type to say in the Play Console why it needs it.

## OneNativeSystemEvents  _(from ``)_

Generated: `OneNativeSystemEvents.kt`

- **[Medium]** Apple system types -> OneNativeSystemEvents — The Apple enums the lifecycle and notification code names are declared in OneNativeSystemEvents.kt, with their cases.

## OneNativeTimer  _(from ``)_

Generated: `OneNativeTimer.kt`

- **[Medium]** Timer.scheduledTimer -> a coroutine that repeats — A timer is a coroutine on the main thread until `invalidate()`. Android has no `deinit`: a timer whose block takes `[weak self]` ends when the garbage collector has removed its owner, which is later than on iOS; one that holds `self` goes on until it is invalidated, as in Swift.

## OneNativeFoundation  _(from ``)_

Generated: `OneNativeFoundation.kt`

- **[Medium]** localizedStandardContains, localizedDescription -> OneNativeFoundation — `localizedStandardContains` ignores case and diacritics (not the user's locale rules); `localizedDescription` is the throwable's message.

## OneNativeAppContext  _(from ``)_

Generated: `OneNativeAppContext.kt`

- **[Medium]** Application context — Code that reaches an app-wide service without a context in Swift (a SwiftData container) reads the application's context from `OneNativeAppContext`, set first by the generated Application class.

## UrlSessionDownloads  _(from ``)_

Generated: `UrlSessionDownloads.kt`

- **[Medium]** URLSession downloads -> WorkManager — Download tasks run on `UrlSessionDownloads.kt`, which has URLSession's names. A task of a background session is a WorkManager request: it goes on in the background and after Android has ended the app, waits for a network, and continues from the bytes on disk. As on iOS, the downloaded file is deleted when `didFinishDownloadingTo` returns (move it to keep it), a server's 404 is no error, and `didCompleteWithError` is also called, with nil, after a success. Unlike iOS, closing the app from the recents list does not cancel a background download, and resume data is only for this app on this device. `application(_:handleEventsForBackgroundURLSession:completionHandler:)` has no counterpart: a delegate that was not there is told when its session is made again. `isDiscretionary`, `sessionSendsLaunchEvents` and `waitsForConnectivity` are accepted and change nothing: WorkManager chooses the moment and always waits for a network. An upload task without a completion (`uploadTask(with:from:)`, `uploadTask(with:fromFile:)`) tells the delegate the bytes sent and its end; it runs on a thread and ends with the app, in a background session too.

