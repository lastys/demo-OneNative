import SwiftUI

/// ri-327: the phone run of OneNative's remaining-issues ticket 327 (web sockets, uploads, the network status, background refresh and web login in a UIKit app).
/// `Original/` is written for this run: plain classes as a UIKit app writes them, with completion handlers. In the Android demo app the same classes are OneNative's
/// Kotlin, converted in UIKit app mode and untouched apart from their package (`ri327`, from OneNative branch `remaining-issues-327-connected-services-in-uikit`),
/// with the support library and runtimes that conversion writes. The screen on both sides is written for the run and only calls them.
/// The socket talks to the public echo server `wss://echo.websocket.org`, the upload goes to httpbin.org, and the login page is httpbin.org's redirect to `ri327://done?code=SECRET327`.
extension Feature {
    static let ri327UiKitServices = Feature(
        id: "ri-327",
        title: "Web socket, upload, network and web login in a UIKit app",
        ticket: "remaining-issues 327",
        summary: "iOS to Android: a UIKit app's web socket, upload, network status and web login, in plain classes with completion handlers. On the iPhone the original Swift; in the Android demo app OneNative's Kotlin, converted in UIKit app mode. The phone needs the internet, and on Android a browser such as Chrome. The iPhone is the reference: Android should read the same.",
        steps: [
            Step(id: "U1 · Open the socket",
                 whatToDo: "Open \"UIKit services\". Tap \"Open the socket\" and wait a few seconds.",
                 whatYouShouldSee: "The top text ends as \"Received: ri-327 hello\" (the echo server may first send a line of its own, \"Request served by …\")."),
            Step(id: "U2 · Ping and state",
                 whatToDo: "Tap \"Ping\", then \"Read the state\".",
                 whatYouShouldSee: "\"Ping: open\" and \"State: running\"."),
            Step(id: "U3 · Close",
                 whatToDo: "Tap \"Close the socket\", wait a second, then tap \"Read the state\" and \"Ping\".",
                 whatYouShouldSee: "The top text reads \"Closed\", \"State: completed\" (on the iPhone it can read \"State: other\" for a moment: tap again) and \"Ping: failed\"."),
            Step(id: "U4 · Network",
                 whatToDo: "Look at the text under \"Close the socket\". Turn airplane mode on, wait, then off (with Wi-Fi on).",
                 whatYouShouldSee: "\"Online, Wi-Fi\" (\"Online\" on mobile data) at first, \"Offline\" with airplane mode on, and the first text again after it."),
            Step(id: "U5 · Upload",
                 whatToDo: "Tap \"Upload\" and wait a few seconds.",
                 whatYouShouldSee: "\"Upload: 200, echoed\"."),
            Step(id: "U6 · Web login",
                 whatToDo: "Tap \"Sign in\". On the iPhone allow the sign-in dialog.",
                 whatYouShouldSee: "The phone's browser opens over the app for a moment (on Android a Custom Tab of Chrome or the default browser, not a page inside the app), closes by itself, and the text under \"Sign in\" reads \"code=SECRET327\"."),
            Step(id: "U7 · Web login closed",
                 whatToDo: "Turn airplane mode on, tap \"Sign in\", and close the browser page (the X, or back) without waiting. Turn airplane mode off.",
                 whatYouShouldSee: "The text under \"Sign in\" reads \"Cancelled\"."),
        ],
        entries: [
            Entry(id: "services", title: "UIKit services") { AnyView(Ri327ServicesView()) },
        ]
    )
}
