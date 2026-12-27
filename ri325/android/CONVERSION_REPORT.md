# OneNative Conversion Report

Target platform: **Android**
Screens converted: **23**
Of these, **4** have a screen the app can open; the other **19** are model, helper or controller-class files whose UI was not translated.

## App lifecycle (AppDelegate/SceneDelegate)

Recognized `AppDelegate`/`SceneDelegate` app-launch and foreground/background events — merged into `Application.kt`/`MainActivity.kt` rather than a per-screen file (see `LOW_CONFIDENCE_CASES.md`, item J1):

- **[Low]** App lifecycle: Ri325AppDelegate.application(_:didFinishLaunchingWithOptions:) — Couldn't be translated and is a TODO(...) body with the Swift kept in a comment — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`).

## Ri325CalendarViewController  _(from `Ri325/Ri325CalendarViewController.swift`)_

Generated: `Ri325CalendarViewController.kt`

- **[Medium]** Ri325CalendarViewController: class → class — `Ri325CalendarViewController` (from Ri325/Ri325CalendarViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Low]** Start screen — The app's first screen, `Ri325HomeViewController` was not converted; no screen was converted, so the app starts on a placeholder.

## Ri325ComposeViewController  _(from `Ri325/Ri325ComposeViewController.swift`)_

Generated: `Ri325ComposeViewController.kt`

- **[Medium]** Ri325ComposeViewController: class → class — `Ri325ComposeViewController` (from Ri325/Ri325ComposeViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `Ri325ComposeViewController` conforms to `CNContactPickerDelegate` but declares no member named `contactPickerDidSelectContacts` — the generated `Ri325ComposeViewController : CNContactPickerDelegate` won't compile until it does.

## Ri325HomeViewController  _(from `Ri325/Ri325HomeViewController.swift`)_

Generated: `Ri325HomeViewController.kt`

- **[Medium]** Ri325HomeViewController: class → class — `Ri325HomeViewController` (from Ri325/Ri325HomeViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Ri325ScanViewController  _(from `Ri325/Ri325ScanViewController.swift`)_

Generated: `Ri325ScanViewController.kt`

- **[Medium]** Ri325ScanViewController: class → class — `Ri325ScanViewController` (from Ri325/Ri325ScanViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods. Also: `Ri325ScanViewController` conforms to `CBCentralManagerDelegate` but declares no member named `centralManagerDidFailToConnect`, `centralManagerDidDisconnectPeripheral` — the generated `Ri325ScanViewController : CBCentralManagerDelegate` won't compile until it does; `Ri325ScanViewController` conforms to `CBPeripheralDelegate` but declares no member named `peripheralDidUpdateName`, `peripheralDidDiscoverDescriptorsFor`, `peripheralDidWriteValueFor`, `peripheralDidUpdateNotificationStateFor`, `peripheralDidReadRSSI`, `peripheralIsReady` — the generated `Ri325ScanViewController : CBPeripheralDelegate` won't compile until it does.

## Ri325AppDelegate  _(from `Ri325/Ri325AppDelegate.swift`)_

Generated: `Ri325AppDelegate.kt`

- **[Medium]** Ri325AppDelegate: class → class — `Ri325AppDelegate` (from Ri325/Ri325AppDelegate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## Ri325CalendarViewController  _(from `Ri325/Ri325CalendarViewController.swift`)_

Generated: `Ri325CalendarViewControllerScreen.kt`

- **[Medium]** Ri325CalendarViewController: runs as it is written — `Ri325CalendarViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## Ri325ComposeViewController  _(from `Ri325/Ri325ComposeViewController.swift`)_

Generated: `Ri325ComposeViewControllerScreen.kt`

- **[Medium]** Ri325ComposeViewController: runs as it is written — `Ri325ComposeViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## Ri325HomeViewController  _(from `Ri325/Ri325HomeViewController.swift`)_

Generated: `Ri325HomeViewControllerScreen.kt`

- **[Medium]** Ri325HomeViewController: runs as it is written — `Ri325HomeViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## Ri325ScanViewController  _(from `Ri325/Ri325ScanViewController.swift`)_

Generated: `Ri325ScanViewControllerScreen.kt`

- **[Medium]** Ri325ScanViewController: runs as it is written — `Ri325ScanViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## OneNativeBluetooth  _(from ``)_

Generated: `OneNativeBluetooth.kt`

- **[Medium]** CoreBluetooth -> BluetoothGatt — CoreBluetooth's central role: scan, connect, discover, read, write and notify, over `BluetoothLeScanner` and `BluetoothGatt`. Android's GATT takes one call at a time, so the calls of a device wait for each other, and the delegate is told in iOS's order. The runtime asks for the permission when the central manager is made, where iOS asks too; until it is given the state is `unauthorized`. A device's `identifier` is made from its Bluetooth address, so it is not the one iOS gives. There is no state restoration, no advertising (`CBPeripheralManager`) and no work once Android has ended the app. This runtime is tested against a simulated GATT, not a radio: try it on a phone with your device.

## OneNativeBluetoothRadio  _(from ``)_

Generated: `OneNativeBluetoothRadio.kt`

No review items — every construct used was a direct, unambiguous mapping.

## OneNativeEventKit  _(from ``)_

Generated: `OneNativeEventKit.kt`

- **[Medium]** EventKit -> CalendarContract — `EKEventStore` over Android's calendar provider: access, calendars, events in a range, save and remove. Android has no write-only access, so asking for it asks for both. Reminders are not in it. An event's recurrence rule is Android's RRULE (one rule an event; a part EventKit has no property for is not read). One day of a repeating event can be saved or removed, and a day with all later ones: a change of all later ones from a later day is a new series that starts there, the old one ending the day before. The access methods answer false when the user declines; they do not throw.

## OneNativeContacts  _(from ``)_

Generated: `OneNativeContacts.kt`

- **[Medium]** Contacts -> ContactsContract — `CNContactStore` over Android's contacts provider, and the contact picker. A `CNSaveRequest` saves a new contact on the phone in no account (`toContainerWithIdentifier` is not read), writes what was changed of a `mutableCopy()`, and deletes; groups are not in it, for Android's belong to an account. A fetch that is made before the user was asked shows the question, as on iOS; made on the main thread it cannot wait for the answer and throws that first time, so call `requestAccess` before it. The picker gives one contact, also to a delegate that takes several; its phone numbers and addresses need the contacts permission, which is asked after the choice (iOS needs none), and without it the contact has only its name. A delegate that is told of one number or address (`contactPicker(_:didSelect:)` of a `CNContactProperty`) gets the phone's picker of numbers, or of addresses when the `displayedPropertyKeys` are only those, and needs no permission.

## OneNativeMessageUI  _(from ``)_

Generated: `OneNativeMessageUI.kt`

- **[Medium]** Mail and message composers -> ACTION_SENDTO — The composer opens the user's mail or messages app with the recipients, the subject and the body filled in. **Android does not say whether the mail or message was sent**: the delegate is told `unknown`, a result iOS does not have, when the user comes back (`failed` when there is no such app), so code that waits for `.sent` never runs. An HTML body is given as formatted text. An attachment (`addAttachmentData`) is written to a file in the app's cache and given to the mail app through the app's FileProvider (`ACTION_SEND`, with a `mailto:` selector so only the mail apps are offered).

## OneNativeSystemController  _(from ``)_

Generated: `OneNativeSystemController.kt`

No review items — every construct used was a direct, unambiguous mapping.

## OneNativeActivity  _(from ``)_

Generated: `OneNativeActivity.kt`

No review items — every construct used was a direct, unambiguous mapping.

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

## OneNativeFoundation  _(from ``)_

Generated: `OneNativeFoundation.kt`

- **[Medium]** localizedStandardContains, localizedDescription -> OneNativeFoundation — `localizedStandardContains` ignores case and diacritics (not the user's locale rules); `localizedDescription` is the throwable's message.

## OneNativeAppContext  _(from ``)_

Generated: `OneNativeAppContext.kt`

- **[Medium]** Application context — Code that reaches an app-wide service without a context in Swift (a SwiftData container) reads the application's context from `OneNativeAppContext`, set first by the generated Application class.

