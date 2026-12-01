import SwiftUI

/// fcd-10: the iOS column of the full-screen cover scenario sheet (OneNative, fullscreen-cover-destination ticket 10).
/// The Android side was converted from the Navigation demo whose screens are in Original/, unchanged.
extension Feature {
    static let fcd10FullScreenCover = Feature(
        id: "fcd-10",
        title: "Full-screen cover",
        ticket: "fullscreen-cover-destination 10",
        summary: "The Navigation demo's menu presents every demo with .fullScreenCover(item:). Record how iOS really shows, closes and stacks covers; the Android conversion is compared with it.",
        steps: [
            Step(id: "P1 · Cover covers everything",
                 whatToDo: "Start the Navigation demo. Tap \"Browse the Catalog\".",
                 whatYouShouldSee: "The Catalog covers the whole screen, the status bar and the bottom edge included; nothing of the menu shows at the edges."),
            Step(id: "P2 · Close, then reopen",
                 whatToDo: "In the Catalog tap the round X (top right). Then open \"Your Account\", close it, and open \"Order Alerts\".",
                 whatYouShouldSee: "Each X brings back the menu; every demo opens again after a close."),
            Step(id: "P3 · The cover shows the item tapped",
                 whatToDo: "Open three different rows of the menu, one after the other (close in between).",
                 whatYouShouldSee: "Each row opens its own screen (Catalog, Your Account, Messages…), never the previous one."),
            Step(id: "P4 · Close closes only the cover",
                 whatToDo: "Open \"Track Your Order\" and tap the X on its first screen (\"Order Summary\").",
                 whatYouShouldSee: "Only the cover closes (its X calls dismiss()); the menu is back as it was, not closed or reset with it."),
            Step(id: "P5 · No swipe to dismiss",
                 whatToDo: "Open any demo and swipe down from the middle of the screen.",
                 whatYouShouldSee: "Nothing closes (a full-screen cover has no swipe-down, unlike a sheet)."),
            Step(id: "P6 · onDismiss runs once",
                 whatToDo: "Start the Cover lab. Open a cover and close it; do it three times.",
                 whatYouShouldSee: "\"onDismiss has run\" goes up by exactly 1 each time, after the cover has gone."),
            Step(id: "P7 · Animation",
                 whatToDo: "Open and close any demo while watching the menu behind it.",
                 whatYouShouldSee: "The cover slides up from the bottom and back down; the menu does not move."),
            Step(id: "P8a · Push inside a cover",
                 whatToDo: "Open \"Browse the Catalog\", tap \"Dune\", then use the back button, then the X.",
                 whatYouShouldSee: "Back returns to the Catalog (the cover stays); the X then closes the cover."),
            Step(id: "P8b · Sheet and cover inside a cover",
                 whatToDo: "In the Cover lab: open a cover, tap \"Open a sheet\", close the sheet; tap \"Open a second cover\", close it, then close the first.",
                 whatYouShouldSee: "The sheet is a sheet (the cover shows behind it) and closing it leaves the cover; the second cover sits on top of the first, and they close in order."),
            Step(id: "P9 · Rotation",
                 whatToDo: "Open \"Browse the Catalog\", tap \"Dune\", then rotate the phone to landscape and back.",
                 whatYouShouldSee: "The cover stays open on Dune's details through both rotations."),
            Step(id: "P10 · The menu stays alive",
                 whatToDo: "Scroll the menu down to \"About OneNative\", open it, close it.",
                 whatYouShouldSee: "The menu is at the same scroll position as before: it was not rebuilt behind the cover."),
        ],
        entries: [
            Entry(id: "demo", title: "Start the Navigation demo") { AnyView(ContentView()) },
            Entry(id: "lab", title: "Start the Cover lab") { AnyView(Fcd10CoverLab()) },
        ]
    )
}
