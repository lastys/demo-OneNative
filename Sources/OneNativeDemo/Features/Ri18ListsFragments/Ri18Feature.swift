import SwiftUI

/// ri-18: the iPhone run of OneNative's remaining-issues ticket 14 (Android Fragments and RecyclerView, the last gaps).
/// `Generated/` is OneNative's output, untouched, for two small Android samples written for the run: `shots/ri-18/android-sample/` (three RecyclerView screens: people whose phone is a nullable
/// String, a feed with two view types and row clicks, and a horizontal list whose orientation is set after the manager is built) and `shots/ri-18/android-sample-navigation/` (a nav graph with two
/// Fragments, Home and Detail, and the actions between them). The conversion reports are beside them. The generated Swift was syntax-checked with tree-sitter; this run is the first on a device.
/// Nothing here is written for the run except this file.
extension Feature {
    static let ri18ListsFragments = Feature(
        id: "ri-18",
        title: "RecyclerView lists and Fragment navigation",
        ticket: "remaining-issues 14",
        summary: "Android to iOS: RecyclerView screens (a nullable text, two view types with row clicks, a horizontal list) and a two-Fragment navigation graph, converted by OneNative; the Swift is its output, untouched.",
        steps: [
            Step(id: "L1 · A nullable text",
                 whatToDo: "Open \"People list\". Read the three rows, then tap \"Ann Lee\", then \"Bo Chan\".",
                 whatYouShouldSee: "Ann Lee shows 555-0100 and Cy Wong 555-0102 under the name. Bo Chan's second line is empty: no \"Optional(...)\", \"nil\" or \"null\". Tapping a row writes its name on the line at the top (it starts as \"Tap a row\")."),
            Step(id: "L2 · Two view types and clicks",
                 whatToDo: "Open \"Feed with two row types\". Look at the rows, tap \"Today\", then tap \"Ann Lee\", then \"Cy Wong\".",
                 whatYouShouldSee: "\"Today\" and \"Yesterday\" are bold section headings; each message row has a sender and a preview line under it. Tapping a heading does nothing. Tapping a message writes the sender's name on the line at the top."),
            Step(id: "L3 · A horizontal list",
                 whatToDo: "Open \"Horizontal list\". Swipe the row of tags left and right, then tap \"Compose\".",
                 whatYouShouldSee: "The six tags (Kotlin, Swift, Compose, SwiftUI, Android, iOS) sit in one row that scrolls sideways, not in a column. Tapping a tag writes it on the line at the top."),
            Step(id: "N1 · Fragment navigation",
                 whatToDo: "Open \"Two Fragments with a graph\". Read the first screen, tap \"Go to Detail\", then tap \"Back to Home\". Do it again and this time use the back button of the bar.",
                 whatYouShouldSee: "The first screen is titled Home and says \"This is Home\". \"Go to Detail\" pushes a screen titled Detail that says \"This is Detail\", with the bar's back button. \"Back to Home\" and the bar's back button both return to Home as it was."),
            Step(id: "R1 · Rotation",
                 whatToDo: "On each screen rotate the phone to landscape and back.",
                 whatYouShouldSee: "Each screen keeps its content and the line at the top; the navigation screen stays on the page it was on."),
        ],
        entries: [
            Entry(id: "people", title: "People list") { AnyView(ActivityPeopleView()) },
            Entry(id: "feed", title: "Feed with two row types") { AnyView(ActivityFeedView()) },
            Entry(id: "tags", title: "Horizontal list") { AnyView(ActivityTagsView()) },
            Entry(id: "navigation", title: "Two Fragments with a graph") { AnyView(NavGraphNavHostView()) },
        ]
    )
}
