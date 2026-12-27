import SwiftUI

/// ri-329: the phone run of OneNative's remaining-issues ticket 329 (a web socket's delegate in a UIKit app).
/// `Original/` is written for this run: two classes as a UIKit app writes them, one the delegate of its session (on the main queue), one a socket's own delegate. In the Android
/// demo app the same classes are OneNative's Kotlin, converted in UIKit app mode and untouched apart from their package (`ri329`, from OneNative branch
/// `remaining-issues-329-uikit-socket-delegate`), with the socket and session runtimes that conversion writes. The screen on both sides is written for the run and only calls them.
/// The socket talks to the public echo server `wss://echo.websocket.org`; `wss://ri329.invalid` is a host that does not exist.
extension Feature {
    static let ri329SocketDelegates = Feature(
        id: "ri-329",
        title: "A web socket's delegate in a UIKit app",
        ticket: "remaining-issues 329",
        summary: "iOS to Android: a UIKit app's web socket telling its delegate, the session's (on the main queue) or its own, when it opens, closes, is refused or is cancelled. On the iPhone the original Swift; in the Android demo app OneNative's Kotlin, converted in UIKit app mode. The phone needs the internet. The iPhone is the reference: Android should read the same.",
        steps: [
            Step(id: "D1 · The session's delegate",
                 whatToDo: "Open \"Socket delegates\". Tap \"Open with the session's delegate\" and wait a few seconds.",
                 whatYouShouldSee: "The text at the top reads \"Opened\"."),
            Step(id: "D2 · Close",
                 whatToDo: "Tap \"Close\" and wait a few seconds.",
                 whatYouShouldSee: "Two more lines: \"Closed 1001\", then \"Ended\". The iPhone is the reference: if it shows another code or \"Ended with an error\", Android should show the same."),
            Step(id: "D3 · Refused",
                 whatToDo: "Tap \"Clear\", then \"Open a socket that is refused\" and wait a few seconds.",
                 whatYouShouldSee: "One line, \"Ended with an error\", and no \"Opened\"."),
            Step(id: "D4 · Its own delegate",
                 whatToDo: "Tap \"Clear\", then \"Open with its own delegate\" and wait a few seconds. Then tap \"Cancel it\".",
                 whatYouShouldSee: "\"Own delegate: opened\", then after the cancel \"Own delegate: ended with an error\"."),
        ],
        entries: [
            Entry(id: "delegates", title: "Socket delegates") { AnyView(Ri329DelegatesView()) },
        ]
    )
}
