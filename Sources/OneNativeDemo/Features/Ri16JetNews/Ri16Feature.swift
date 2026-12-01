import SwiftUI
import Ri16JetNews

/// ri-16: the iPhone run of OneNative's remaining-issues ticket 28 and 53 (a real Compose app, Google's JetNews, converted to SwiftUI). `Sources/Ri16JetNews/Generated/` is
/// OneNative's Swift, untouched, in a framework of its own (its names stay apart from ri-15's); its strings and images are the app's (`Localizable.xcstrings`,
/// `Ri16JetNews.xcassets`). The Kotlin it was converted from is in `shots/ri-16/` (JetNews, Apache License 2.0). Only `Ri16JetNewsRoot` (in the framework) and the host below are
/// written for the run.
struct Ri16HostView: View {
    var body: some View {
        Ri16JetNewsRoot()
    }
}

extension Feature {
    static let ri16JetNews = Feature(
        id: "ri-16",
        title: "JetNews, converted",
        ticket: "remaining-issues 28 / 53",
        summary: "Google's JetNews sample (a Compose app: a ViewModel per screen, a fake repository with a delay, Navigation 3 back stacks, a modal drawer, snackbars, pull to refresh) converted by OneNative to SwiftUI, untouched. Home lists the posts, a post opens its article, the drawer switches to Interests with its three tabs. Colours are SwiftUI's (JetNews's theme is not converted), the article's rich text shows as plain text, and on a wide screen the navigation rail is left out.",
        steps: [
            Step(id: "J1 · The start",
                 whatToDo: "Start the converted app and wait a second (the fake repository waits 0.8 s).",
                 whatYouShouldSee: "No crash. A bar with the JetNews logo on the left, the JetNews wordmark in the middle and a search icon on the right; below it the feed: a large top story with its picture, then posts with thumbnails, titles, authors and bookmark icons."),
            Step(id: "J2 · Search",
                 whatToDo: "Tap the search icon.",
                 whatYouShouldSee: "A toast: \"Search is not yet implemented in this configuration\", gone after a few seconds."),
            Step(id: "J3 · Pull to refresh",
                 whatToDo: "Pull the feed down and let go.",
                 whatYouShouldSee: "The system's refresh spinner, then the same feed (JetNews makes every fifth load fail on purpose: then the feed stays as it was, with no message, a known gap)."),
            Step(id: "J4 · Bookmark",
                 whatToDo: "Tap the bookmark icon of a post in the list, then tap it again.",
                 whatYouShouldSee: "The icon turns filled, then outlined again."),
            Step(id: "J5 · Open a post",
                 whatToDo: "Tap a post.",
                 whatYouShouldSee: "The article slides in: a back arrow and \"Published in …\" at the top, the header picture, the title, the author and the paragraphs (plain text), and at the bottom a bar with thumb up, bookmark, share and text-settings icons."),
            Step(id: "J6 · The post's actions",
                 whatToDo: "Tap the thumb up icon, close the dialog; tap the share icon, cancel; tap the bookmark icon.",
                 whatYouShouldSee: "Thumb up (and text settings) shows a \"Functionality not available\" dialog with Close; share opens the iOS share sheet with the post's link; bookmark turns filled."),
            Step(id: "J7 · Back",
                 whatToDo: "Tap the back arrow (or swipe back from the left edge).",
                 whatYouShouldSee: "Home again, in one step; the post you bookmarked in J6 shows a filled bookmark."),
            Step(id: "J8 · The drawer",
                 whatToDo: "Tap the JetNews logo at the top left; then tap \"Interests\".",
                 whatYouShouldSee: "A drawer slides in from the left over a dimmed screen: the JetNews logo, then Home (highlighted) and Interests with their icons. Interests closes the drawer and shows the Interests screen."),
            Step(id: "J9 · Interests",
                 whatToDo: "Tap a few topics; switch to the People and Publications tabs and tap a row there.",
                 whatYouShouldSee: "Three tabs (Topics, People, Publications) under the bar; a tapped row toggles its check mark; each tab shows its own list."),
            Step(id: "J10 · Home from the drawer",
                 whatToDo: "Open the drawer from the Interests screen's logo button and tap \"Home\".",
                 whatYouShouldSee: "The drawer closes and the feed is back, as it was."),
        ],
        entries: [
            Entry(id: "app", title: "Start the converted app") { AnyView(Ri16HostView()) },
        ]
    )
}
