import SwiftUI
import UIKit

/// ri-50: the iPhone run of OneNative's remaining-issues ticket 50 (storyboards with several scenes, view classes with their own XIB).
/// `Original/` is the iOS original, written for the run and never touched by OneNative: `Ri50Library.storyboard` names no initial view controller, so it is a library of
/// scenes that code instantiates by storyboard identifier (as Wikipedia's LibrariesUsed and WMFReferencePanels are). Ri50ListViewController opens Ri50DetailViewController by a
/// show segue; Ri50AboutViewController is joined to no scene. `Ri50BadgeView.xib` is a view class's own XIB in the `instantiate(withOwner: nil)` shape: its top-level view names
/// the class. The Android app's ri-50 entries are OneNative's Compose for the same files (`shots/ri-50/conversion-report.md`).

/// A scene of the library, by its storyboard identifier. The list sits in a navigation controller whose bar is hidden, so its show segue pushes as in an app (the converted app draws no bar).
struct Ri50SceneHost: UIViewControllerRepresentable {
    let identifier: String
    let inNavigation: Bool

    func makeUIViewController(context: Context) -> UIViewController {
        let scene = UIStoryboard(name: "Ri50Library", bundle: nil).instantiateViewController(withIdentifier: identifier)
        guard inNavigation else { return scene }
        let navigation = UINavigationController(rootViewController: scene)
        navigation.setNavigationBarHidden(true, animated: false)
        return navigation
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}

/// The XIB's view at its XIB size (240 x 80) in an outlined box, loaded as a view class loads its own nib.
struct Ri50BadgeHost: UIViewRepresentable {
    func makeUIView(context: Context) -> UIView {
        let badge = UINib(nibName: "Ri50BadgeView", bundle: nil).instantiate(withOwner: nil).first as! Ri50BadgeView
        badge.layer.borderWidth = 1
        badge.layer.borderColor = UIColor.systemGray.cgColor
        return badge
    }

    func updateUIView(_ uiView: UIView, context: Context) {}
}

extension Feature {
    static let ri50StoryboardSceneLibrary = Feature(
        id: "ri-50",
        title: "A storyboard of scenes, and a view's own XIB",
        ticket: "remaining-issues 50",
        summary: "iOS to Android: a storyboard with no initial view controller, whose scenes the app instantiates by identifier. Two of them are joined by a show segue, one is joined to none. And a view class's own XIB. The storyboard, the XIB and the Swift are the original; the converted Compose runs in the Android app's ri-50.",
        steps: [
            Step(id: "L1 · The list",
                 whatToDo: "Open \"Open the list\".",
                 whatYouShouldSee: "\"Libraries\" at the top left, 20 in from the left edge and 20 below the status bar area, and an \"Open detail\" button 20 below it, at the same left edge."),
            Step(id: "S1 · The segue",
                 whatToDo: "Tap \"Open detail\".",
                 whatYouShouldSee: "The Detail screen slides in from the right: \"Detail\" and, 20 below it, \"Opened by a show segue\", both 40 in from the left edge and starting 40 below the status bar area."),
            Step(id: "A1 · A scene no segue joins",
                 whatToDo: "Go back to the launcher and open \"Open About\".",
                 whatYouShouldSee: "\"About\" at the top left and \"A scene no segue joins\" at the bottom left, 20 above the home indicator area. Nothing opens anything else."),
            Step(id: "B1 · The view's own XIB",
                 whatToDo: "Open \"Show the badge view\".",
                 whatYouShouldSee: "A white box with a grey outline, 240 wide and 80 high, centred: \"New\" in its top left corner and \"3 items\" in its bottom right corner, each 12 in from the side."),
            Step(id: "C1 · Beside Android",
                 whatToDo: "Open the same three entries in the Android demo app's ri-50 (or ask Claude for the emulator pictures).",
                 whatYouShouldSee: "The same arrangement on both. The views sit lower on the iPhone by the height of its status bar area, and the Android button is 48 high instead of 44 (a known difference, ticket 81). Note anything else that differs."),
        ],
        entries: [
            Entry(id: "list", title: "Open the list") { AnyView(Ri50SceneHost(identifier: "Ri50ListViewController", inNavigation: true).ignoresSafeArea()) },
            Entry(id: "about", title: "Open About") { AnyView(Ri50SceneHost(identifier: "Ri50AboutViewController", inNavigation: false).ignoresSafeArea()) },
            Entry(id: "badge", title: "Show the badge view") {
                AnyView(ZStack { Color(white: 0.93).ignoresSafeArea(); Ri50BadgeHost().frame(width: 240, height: 80) })
            },
        ]
    )
}
