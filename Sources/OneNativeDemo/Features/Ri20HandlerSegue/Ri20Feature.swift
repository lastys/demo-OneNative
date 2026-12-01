import SwiftUI
import UIKit

/// ri-20: the iPhone run of OneNative's remaining-issues ticket 16 (iOS handler logic, the last gaps).
/// `Original/` is the iOS original, written for the run and never touched by OneNative: a storyboard (`Ri20Main.storyboard`) with a navigation controller, a Home screen and a Detail screen,
/// and the two controllers. Home's text field takes only letters and digits (`CharacterSet.alphanumerics.inverted` in `shouldChangeCharactersIn`); its Continue button has a segue to Detail
/// that runs only when the field is not empty (`shouldPerformSegue(withIdentifier:sender:)`). The run records how iOS really behaves; OneNative's converted Compose (the Android app's
/// feature ri-20, from this same storyboard) is compared with it.
struct Ri20StoryboardHost: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        UIStoryboard(name: "Ri20Main", bundle: nil).instantiateInitialViewController() ?? UIViewController()
    }

    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}

extension Feature {
    static let ri20HandlerSegue = Feature(
        id: "ri-20",
        title: "A guarded segue and a character filter",
        ticket: "remaining-issues 16",
        summary: "iOS to Android: a storyboard whose Continue segue runs only when the text field is not empty (shouldPerformSegue), and whose field takes only letters and digits (CharacterSet.alphanumerics). The Swift and the storyboard are the original; the converted Compose runs in the Android app.",
        steps: [
            Step(id: "S1 · The guard",
                 whatToDo: "Open \"Code screen\". With the field empty tap \"Continue\".",
                 whatYouShouldSee: "Nothing happens: the screen stays on \"Code\" and no Detail screen appears."),
            Step(id: "S2 · The segue",
                 whatToDo: "Type abc123 in the field and tap \"Continue\".",
                 whatYouShouldSee: "The \"Detail\" screen slides in saying \"This is Detail\", with the bar's back button."),
            Step(id: "S3 · Back and the guard again",
                 whatToDo: "Go back (the bar's back button or the edge swipe), clear the field and tap \"Continue\" again.",
                 whatYouShouldSee: "Home again, with the text you typed. After you clear it, Continue does nothing once more."),
            Step(id: "C1 · Letters and digits only",
                 whatToDo: "Try to type a space, a dash, an exclamation mark and an underscore, then letters and digits (for example Ab-1 !2).",
                 whatYouShouldSee: "The space and the punctuation do not appear; only the letters and digits do (Ab12). Pasting text with punctuation in it is refused as a whole."),
            Step(id: "C2 · Deleting",
                 whatToDo: "With Ab12 in the field delete a character at a time.",
                 whatYouShouldSee: "Each delete works, down to an empty field."),
        ],
        entries: [
            Entry(id: "code", title: "Code screen") { AnyView(Ri20StoryboardHost().ignoresSafeArea()) },
        ]
    )
}
