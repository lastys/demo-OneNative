import SwiftUI

/// ri-326: the phone run of OneNative's remaining-issues ticket 326 (a web socket's and an upload task's delegate).
/// `Original/` is written for this run: a web socket whose session has a delegate (`URLSession(configuration:delegate:delegateQueue:)`), one with a delegate of
/// its own (`task.delegate`, iOS 15), and an upload without a completion whose session's delegate is told the bytes sent and the end. In the Android demo app the
/// same screen is OneNative's converted Kotlin, untouched apart from its package (`ri326`, from OneNative branch `remaining-issues-326-session-delegates`).
/// The sockets talk to the public echo server `wss://echo.websocket.org`; the upload goes to httpbin.org. The iPhone is the reference: Android should read the same.
extension Feature {
    static let ri326Delegates = Feature(
        id: "ri-326",
        title: "A web socket's and an upload's delegate on a phone",
        ticket: "remaining-issues 326",
        summary: "iOS to Android: what a session's delegate is told when a web socket opens, closes or fails, a web socket's own delegate, and an upload's progress and end. On the iPhone the original Swift; in the Android demo app OneNative's converted Kotlin. The phone needs the internet. The iPhone is the reference: Android should read the same.",
        steps: [
            Step(id: "D1 · Open",
                 whatToDo: "Open \"Delegates\". Tap \"Open the socket\", wait a few seconds, then tap \"Show what the delegates were told\".",
                 whatYouShouldSee: "\"Socket: open\"."),
            Step(id: "D2 · Close",
                 whatToDo: "Tap \"Close the socket\", wait a few seconds, then tap \"Show what the delegates were told\".",
                 whatYouShouldSee: "\"Socket: open, closed 1001, ended\" (1001 is \"going away\"). Write down what the iPhone shows if it differs: it is the reference."),
            Step(id: "D3 · A socket that fails",
                 whatToDo: "Tap \"Open a socket that fails\", wait a few seconds, then tap \"Show what the delegates were told\".",
                 whatYouShouldSee: "\"Failing socket: ended with an error\", with no \"open\" or \"closed\" before it."),
            Step(id: "D4 · The task's own delegate",
                 whatToDo: "Tap \"Open with the task's delegate\", wait a few seconds, then tap \"Show what the delegates were told\".",
                 whatYouShouldSee: "\"Task's delegate: open\"."),
            Step(id: "D5 · Upload",
                 whatToDo: "Tap \"Upload 300 KB\", wait until it has had time to go (a few seconds), then tap \"Show what the delegates were told\".",
                 whatYouShouldSee: "\"Upload: Sent, 100%, told more than once\". Right after the tap it can read \"Sending\" with a lower number: tap Show again."),
        ],
        entries: [
            Entry(id: "delegates", title: "Delegates") { AnyView(Ri326DelegatesView()) },
        ]
    )
}
