import SwiftUI
import UIKit

/// ri-21: the iPhone run of OneNative's remaining-issues ticket 17 (storyboards and XIBs).
/// `Original/` is the iOS original, written for the run and never touched by OneNative: a storyboard (`Ri21Main.storyboard`) with a navigation controller, a `UITableViewController` whose
/// prototype cell is a custom class (`Ri21ContactCell`: a name, a role and a disclosure arrow) with a segue to Detail, and a Detail screen that shows the tapped contact's name (set in
/// `prepare(for:)`, which reads the selected row) and a reusable view, `Ri21BadgeView`, drawn in its own XIB (`Ri21BadgeView.xib`) and loaded with `Bundle.main.loadNibNamed`.
/// The run records how iOS really behaves; OneNative's converted Compose (the Android app's feature ri-21, from this same storyboard and XIB) is compared with it.
struct Ri21StoryboardHost: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        UIStoryboard(name: "Ri21Main", bundle: nil).instantiateInitialViewController() ?? UIViewController()
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}

extension Feature {
    static let ri21StoryboardCells = Feature(
        id: "ri-21",
        title: "A table of custom cells and a XIB view",
        ticket: "remaining-issues 17",
        summary: "iOS to Android: a storyboard whose table has a custom prototype cell with a segue, whose prepare(for:) passes the tapped row's name to Detail, and a reusable badge view loaded from its own XIB. The Swift, the storyboard and the XIB are the original; the converted Compose runs in the Android app.",
        steps: [
            Step(id: "L1 · The list",
                 whatToDo: "Open \"Contacts\".",
                 whatYouShouldSee: "Three rows, each with a bold name and a grey role under it and a disclosure arrow: Ada Lovelace (Analyst), Grace Hopper (Admiral), Alan Turing (Mathematician)."),
            Step(id: "D1 · A row opens Detail",
                 whatToDo: "Tap \"Grace Hopper\".",
                 whatYouShouldSee: "A Detail screen slides in with the bar's back button. It shows \"Grace Hopper\" in large bold type."),
            Step(id: "B1 · The XIB view",
                 whatToDo: "On Detail look under the name.",
                 whatYouShouldSee: "A blue box, 200 wide, with \"Verified contact\" in bold white text, centred. It is the view drawn in the XIB."),
            Step(id: "D2 · Another row",
                 whatToDo: "Go back and tap \"Alan Turing\".",
                 whatYouShouldSee: "Detail shows \"Alan Turing\", with the same blue box below."),
        ],
        entries: [
            Entry(id: "contacts", title: "Contacts") { AnyView(Ri21StoryboardHost().ignoresSafeArea()) },
        ]
    )
}
