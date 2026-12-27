import SwiftUI
import UIKit

/// ri-225: the phone run of OneNative's remaining-issues ticket 225 (lists, pages, search and controls of UIKit screens built in code).
/// `Original/` is a small UIKit app written for this run, five controllers built in code: a menu table, a table with a search controller whose rows start
/// empty, a screen of controls (a slider, a segmented control, a spinner, an alert, and an observer of the app becoming active), a page view controller of
/// three of those screens, and a two-column collection with a compositional layout, list cells and a diffable data source. On Android it is OneNative's
/// Kotlin for them, untouched (`android/.../ri225`, from OneNative branch `remaining-issues-225-code-built-lists`): each controller is a Compose screen,
/// read as the storyboard scene that shows the same. Only this file is written for the run: it shows the menu in a navigation controller.
extension Feature {
    static let ri225UIKitLists = Feature(
        id: "ri-225",
        title: "Lists, pages and search of UIKit screens in code",
        ticket: "remaining-issues 225",
        summary: "iOS to Android: UIKit screens built in code, with a search over a list, a screen of controls that also reacts when the app becomes active again, three pages to swipe through and a grid of two columns. On the iPhone the original Swift; on Android the Compose screens OneNative converted them to, untouched.",
        steps: [
            Step(id: "S1 · Search",
                 whatToDo: "Open \"UIKit screens\", then \"Fruit\". Look at the list, then type \"an\" in the search field, then clear it.",
                 whatYouShouldSee: "Apple, Banana, Cherry and Grape. With \"an\" only Banana is left (on the iPhone pull the list down a little if the search field is hidden). Cleared, all four again."),
            Step(id: "S2 · Controls",
                 whatToDo: "Tap Cherry. Drag the slider to the middle. Tap the segment B, then A.",
                 whatYouShouldSee: "A screen with \"Cherry\" at the top. The text follows the slider as a percent, about \"50%\" in the middle. B gives \"B\", A gives \"A\"."),
            Step(id: "S3 · Active again",
                 whatToDo: "On the same screen, go to the phone's home screen, then open the demo app again.",
                 whatYouShouldSee: "The text reads \"Active again\" and the spinner turns. Opening the screen itself does not do this: only coming back to the app."),
            Step(id: "S4 · The alert",
                 whatToDo: "Tap Delete, then No. Tap Delete again, then Yes.",
                 whatYouShouldSee: "An alert \"Delete?\" with Yes and No. No closes it and stays; Yes closes it and goes back to the list of fruit."),
            Step(id: "S5 · Pages",
                 whatToDo: "Go back to the menu and open \"Pages\". Swipe to the left twice, then to the right once.",
                 whatYouShouldSee: "\"Page 1\", then \"Page 2\", then \"Page 3\" (a fourth swipe does nothing), then \"Page 2\" again. Each page has the same controls as S2. Delete then Yes on a page goes back to the menu."),
            Step(id: "S6 · Grid",
                 whatToDo: "Go back to the menu and open \"Grid\".",
                 whatYouShouldSee: "Two columns of rows about 80 points high: One and Two, Three and Four, then Five alone on the left. Each text is at the left of its cell with a small margin."),
        ],
        entries: [
            Entry(id: "uikit", title: "UIKit screens") { AnyView(Ri225Host().ignoresSafeArea()) },
        ]
    )
}

/// The menu in a navigation controller, as an app delegate would show it.
private struct Ri225Host: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        UINavigationController(rootViewController: Ri225MenuController())
    }

    func updateUIViewController(_ controller: UINavigationController, context: Context) {}
}
