import SwiftUI
import UIKit

/// ri-261: the phone run of OneNative's remaining-issues ticket 261 (table view controllers in an app built in code).
/// `Original/` is OneNative's UIKit probe (`OneNative.Tests/Fixtures/Projects/Probes/UiKit`), its classes renamed `Ri261…` because type names are shared by
/// the whole app: a menu and a form that are `UITableViewController`s, a page view controller, a search, a detail screen with a segmented control, screens laid
/// out with anchors and with SnapKit, and a grid with a diffable data source. On Android it is OneNative's whole converted app, untouched, built as an APK of its
/// own (`ri261/android`, from OneNative branch `remaining-issues-261-table-view-controllers-in-code`; its app delegate is `ri261/Ri261AppDelegate.swift`, which
/// this app does not compile, as it has its own `@main`). Only this file is written for the run: it shows the menu in a navigation controller, as that delegate does.
extension Feature {
    static let ri261TableControllers = Feature(
        id: "ri-261",
        title: "Table view controllers in an app built in code",
        ticket: "remaining-issues 261",
        summary: "iOS to Android: OneNative's UIKit probe, whose controllers run as they are written: a menu and a form that are table view controllers, swipe actions, pull to refresh, the photo picker, a page view controller, a search, a segmented control, and screens laid out with anchors. On the iPhone the original Swift; on Android OneNative's converted app, an APK of its own (the ri-261 Android APK build).",
        steps: [
            Step(id: "M1 · Menu",
                 whatToDo: "Open \"UIKit probe\".",
                 whatYouShouldSee: "A screen titled \"Menu\" with six rows: Counter, Fruit, Form, Pages, Welcome, Grid."),
            Step(id: "M2 · Counter",
                 whatToDo: "Tap \"Counter\". Tap \"Tap\" twice, then go back.",
                 whatYouShouldSee: "\"Hello\" in the middle of the screen with \"Tap\" under it; the text becomes \"Tapped 1\", then \"Tapped 2\"."),
            Step(id: "M3 · Search",
                 whatToDo: "Tap \"Fruit\". Type \"an\" in the search bar under the title, then clear it.",
                 whatYouShouldSee: "The rows Apple and Banana; with \"an\" only Banana; both again when the search is empty."),
            Step(id: "M4 · Detail",
                 whatToDo: "Tap \"Banana\". Move the slider, tap \"B\", put the app in the background and open it again.",
                 whatYouShouldSee: "A column with \"Banana\", a slider, the segments A and B (A chosen), and \"Delete\". The text shows the slider's value as \"NN%\". B becomes the chosen segment. Back in the app a spinner turns above \"Delete\"."),
            Step(id: "M5 · Delete",
                 whatToDo: "Tap \"Delete\", then \"No\"; tap it again, then \"Yes\".",
                 whatYouShouldSee: "An alert \"Delete?\" with Yes and No. No closes it; Yes closes it and goes back to the fruit list."),
            Step(id: "M6 · Form",
                 whatToDo: "Go back to the menu and tap \"Form\". Tap the camera button at the top right and pick a photo.",
                 whatYouShouldSee: "A screen titled \"Form\" with two rows. The phone's photo picker opens; after the choice the photo is in the second row. On Android the first row's text field is not drawn (a known gap of the runtime)."),
            Step(id: "M7 · Swipe",
                 whatToDo: "Swipe the first row of the form to the left, then tap \"Clear\".",
                 whatYouShouldSee: "A red \"Clear\" button at the right end of the row; tapping it closes the row."),
            Step(id: "M8 · Pull to refresh",
                 whatToDo: "Pull the form down at its top and let go.",
                 whatYouShouldSee: "A spinner at the top of the table. It keeps turning on both phones: the probe asks example.com for a list, which it does not get, and then never stops the spinner."),
            Step(id: "M9 · Pages",
                 whatToDo: "Go back to the menu and tap \"Pages\". Swipe to the left, then to the right.",
                 whatYouShouldSee: "A detail screen with \"1\"; the swipe to the left shows \"2\", the swipe to the right \"1\" again. On Android the page changes at once, without the scroll animation."),
            Step(id: "M10 · Welcome and Grid",
                 whatToDo: "Go back and tap \"Welcome\", then go back and tap \"Grid\".",
                 whatYouShouldSee: "\"Welcome\" in the middle of the screen. The grid shows two cells, \"a\" and \"b\", side by side on the iPhone; on Android it is empty: its diffable data source is not translated (the conversion report names it)."),
        ],
        entries: [
            Entry(id: "probe", title: "UIKit probe") { AnyView(Ri261Host().ignoresSafeArea()) },
        ]
    )
}

/// What `Ri261AppDelegate` does: the menu in a navigation controller.
private struct Ri261Host: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        UINavigationController(rootViewController: Ri261MenuController())
    }

    func updateUIViewController(_ controller: UINavigationController, context: Context) {}
}
