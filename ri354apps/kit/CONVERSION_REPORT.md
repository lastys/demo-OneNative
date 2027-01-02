# OneNative Conversion Report

Target platform: **Android**
Screens converted: **13**
Of these, **1** have a screen the app can open; the other **12** are model, helper or controller-class files whose UI was not translated.

## App lifecycle (AppDelegate/SceneDelegate)

Recognized `AppDelegate`/`SceneDelegate` app-launch and foreground/background events — merged into `Application.kt`/`MainActivity.kt` rather than a per-screen file (see `LOW_CONFIDENCE_CASES.md`, item J1):

- **[Low]** App lifecycle: AppDelegate.application(_:didFinishLaunchingWithOptions:) — Couldn't be translated and is a TODO(...) body with the Swift kept in a comment — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`).

## Windows (WindowGroup scenes)

The App's secondary `WindowGroup(id:)` scenes and the `openWindow(id:)` calls that open them:

- **[Medium]** Manifest permission INTERNET — `android.permission.INTERNET` was added because the source uses URLSession/Moya/Alamofire.
- **[Medium]** Manifest usesCleartextTraffic — `android:usesCleartextTraffic="true"` was added because the Info.plist allows plain `http` to every server (`NSAppTransportSecurity`). Remove it if every server the app calls uses https.

## Sender  _(from `HeadersKit/Sender.swift`)_

Generated: `Sender.kt`

- **[Medium]** Sender: class → class — `Sender` (from HeadersKit/Sender.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.
- **[Medium]** System API `*.bytes` — CryptoSwift's `.bytes`: the support library's extensions on a `String` (its UTF-8 bytes) and on `Data` (a copy); Kotlin picks the one for the receiver's type, and a receiver of another type does not compile (ios-feature-gaps ticket 20).

## HomeViewController  _(from `HeadersKit/HomeViewController.swift`)_

Generated: `HomeViewController.kt`

- **[Medium]** HomeViewController: class → class — `HomeViewController` (from HeadersKit/HomeViewController.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## AppDelegate  _(from `HeadersKit/AppDelegate.swift`)_

Generated: `AppDelegate.kt`

- **[Medium]** AppDelegate: class → class — `AppDelegate` (from HeadersKit/AppDelegate.swift) was declared in Kotlin; member bodies were translated statement by statement — verify behavior, especially collection and string methods.

## HomeViewController  _(from `HeadersKit/HomeViewController.swift`)_

Generated: `HomeViewControllerScreen.kt`

- **[Medium]** HomeViewController: runs as it is written — `HomeViewController` is a class of the generated app: its `viewDidLoad`, actions, data sources and delegates run, and its screen shows the views they make (ADR 0035). It reads like UIKit, not like a screen with a view model.

## OneNativeNavigation  _(from ``)_

Generated: `OneNativeNavigation.kt`

- **[Medium]** OneNativeNavigation.kt — The coordinators' `UINavigationController`, `UIWindow` and controllers are objects of this file, and the app's NavHost follows them: a push, a presentation, a dismissal and a change of the root are routes. UIKit's own transitions are the NavHost's fade.

## OneNativeOutlets  _(from ``)_

Generated: `OneNativeOutlets.kt`

- **[Medium]** OneNativeOutlets.kt — The outlets of a controller whose own code runs behind its screen: the views the code sets, which the screen shows, and RxCocoa's sources and sinks on them. A table's row is the storyboard's cell over the outlets of its own class, or else the text of its cell.

## OneNativeTables  _(from ``)_

Generated: `OneNativeTables.kt`

- **[Medium]** OneNativeTables.kt — `UITableView` and `UICollectionView` with a data source and a delegate, and the flow layout. The rows are the views the app's cells build. Editing, moving and swiping rows, and headers that stay at the top, are not carried.

## OneNativeScreens  _(from ``)_

Generated: `OneNativeScreens.kt`

- **[Medium]** OneNativeScreens.kt — The screen of a controller that builds its views in code: its view under the navigation bar and over the tab bar, with the safe area UIKit gives it.

## OneNativeSearch  _(from ``)_

Generated: `OneNativeSearch.kt`

- **[Medium]** OneNativeSearch.kt — `UISearchBar`, `UISearchController` and the web view.

## OneNativeControls  _(from ``)_

Generated: `OneNativeControls.kt`

- **[Medium]** OneNativeControls.kt — `UISegmentedControl`, `UIPageViewController` and `UIImagePickerController` (remaining-issues 261): a page turns with a drag across, at once; the picker is Android's photo picker, or the camera app's picture for `.camera`. A segment's image and width, a page curl, and a picker's editing, camera overlay and video are not carried.

## OneNativeWebSocket  _(from ``)_

Generated: `OneNativeWebSocket.kt`

- **[Medium]** URLSessionWebSocketTask -> OneNativeWebSocket.kt — `URLSessionWebSocketTask` is an OkHttp `WebSocket`. Each `receive` takes one message, in order; completions run on a thread of the task. A `receive` after the connection is over fails, from the second time on after a second, so a handler that asks again whatever it is told does not keep a thread busy. `state` is the task's. OkHttp sends no ping on request: the task pings every 10 seconds by itself and ends a connection whose pong does not come, and `sendPing` tells its handler whether the connection is open. The task's delegate (`URLSessionWebSocketDelegate`), its own or its session's, is told when the connection opens, when the closing handshake is over and when the task ends, on the session's delegate queue. In a UIKit app the socket is made by the support library's `URLSession`, with the request's URL and header fields; the sockets share one OkHttp client, and a session's `httpAdditionalHeaders` are not sent. Its delegate is the session's (`URLSession(configuration:delegate:delegateQueue:)`, told on that queue) or the task's own (`delegate`, iOS 15), as on iOS (remaining-issues 329).

## OneNativeAppContext  _(from ``)_

Generated: `OneNativeAppContext.kt`

- **[Medium]** Application context — Code that reaches an app-wide service without a context in Swift (a SwiftData container) reads the application's context from `OneNativeAppContext`, set first by the generated Application class.

## UrlSessionDownloads  _(from ``)_

Generated: `UrlSessionDownloads.kt`

- **[Medium]** URLSession downloads -> WorkManager — Download tasks run on `UrlSessionDownloads.kt`, which has URLSession's names. A task of a background session is a WorkManager request: it goes on in the background and after Android has ended the app, waits for a network, and continues from the bytes on disk. As on iOS, the downloaded file is deleted when `didFinishDownloadingTo` returns (move it to keep it), a server's 404 is no error, and `didCompleteWithError` is also called, with nil, after a success. Unlike iOS, closing the app from the recents list does not cancel a background download, and resume data is only for this app on this device. `application(_:handleEventsForBackgroundURLSession:completionHandler:)` has no counterpart: a delegate that was not there is told when its session is made again. `isDiscretionary`, `sessionSendsLaunchEvents` and `waitsForConnectivity` are accepted and change nothing: WorkManager chooses the moment and always waits for a network. An upload task without a completion (`uploadTask(with:from:)`, `uploadTask(with:fromFile:)`) tells the delegate the bytes sent and its end; it runs on a thread and ends with the app, in a background session too.

