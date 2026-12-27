import SwiftUI

/// ri-247: the phone run of OneNative's remaining-issues ticket 247 (web sockets, network status and web login: what 235 left).
/// `Original/` is written for this run: a web socket's ping and state, the network status read with `for await path in monitor`, SwiftUI's
/// `@Environment(\.webAuthenticationSession)` login in the phone's real browser, and an array of closures given to a call in a view. In the
/// Android demo app the same screen is OneNative's converted Kotlin, untouched apart from its package (`ri247`, from OneNative branch
/// `remaining-issues-247-connected-services`). `Ri247AppParts.swift` is what the converted App also had: on Android its Kotlin is compiled, not run.
/// The socket talks to the public echo server `wss://echo.websocket.org`; the login page is httpbin.org's redirect to `ri247://done?code=SECRET42`.
extension Feature {
    static let ri247ConnectedServices = Feature(
        id: "ri-247",
        title: "Web socket, network and web login on a phone",
        ticket: "remaining-issues 247",
        summary: "iOS to Android: a web socket's ping and state against a public echo server, the network status as a sequence (airplane mode on and off), SwiftUI's web login in the phone's own browser, and a list of closures given to a call. On the iPhone the original Swift; in the Android demo app OneNative's converted Kotlin. The phone needs the internet, and on Android a browser such as Chrome.",
        steps: [
            Step(id: "W1 · Open the socket",
                 whatToDo: "Open \"Services\". Tap \"Open the socket\" and wait a few seconds.",
                 whatYouShouldSee: "The top text ends as \"Received: ri-247 hello\" (the echo server may first send a line of its own, \"Request served by …\")."),
            Step(id: "W2 · Ping and state",
                 whatToDo: "Tap \"Ping\", then \"Read the state\".",
                 whatYouShouldSee: "\"Ping: open\" and \"State: running\"."),
            Step(id: "W3 · Close",
                 whatToDo: "Tap \"Close the socket\", then \"Read the state\" and \"Ping\".",
                 whatYouShouldSee: "The top text reads \"Closed\", \"State: completed\" (on the iPhone it can read \"State: other\" for a moment: tap again) and \"Ping: failed\"."),
            Step(id: "W4 · Network",
                 whatToDo: "Look at the text under \"Close the socket\". Turn airplane mode on, wait, then off.",
                 whatYouShouldSee: "\"Online\" at first, \"Offline\" with airplane mode on, \"Online\" again after it."),
            Step(id: "W5 · Web login",
                 whatToDo: "Tap \"Sign in\". On the iPhone allow the sign-in dialog.",
                 whatYouShouldSee: "The phone's browser opens over the app for a moment (on Android a Custom Tab of Chrome or the default browser, not a page inside the app), closes by itself, and the text under \"Sign in\" reads \"code=SECRET42\"."),
            Step(id: "W6 · Web login closed",
                 whatToDo: "Turn airplane mode on, tap \"Sign in\", and close the browser page (the X, or back) without waiting. Turn airplane mode off.",
                 whatYouShouldSee: "The text under \"Sign in\" reads \"Cancelled\"."),
            Step(id: "W7 · A list of closures",
                 whatToDo: "Tap \"Run two jobs\".",
                 whatYouShouldSee: "\"Jobs: 12\" (each job adds 1, the end adds 10); \"Jobs: 24\" after a second tap."),
        ],
        entries: [
            Entry(id: "services", title: "Services") { AnyView(Ri247ServicesView()) },
        ]
    )
}
