import SwiftUI
import UIKit

/// ri-325: the phone run of OneNative's remaining-issues ticket 325 (device features in a UIKit app, repeating events and the system's edit screens).
/// `Original/` is a small UIKit app written for this run: a controller that presents the mail and message composers and the contact picker, one that
/// holds an event store and a contact store (a weekly event, a change of its later weeks, the calendar's and the contacts' own screens), and one that
/// holds a central manager. On Android it is OneNative's whole converted app, untouched, built as an APK of its own (`ri325/android`, from OneNative
/// branch `remaining-issues-325-uikit-device-features`; its app delegate is `ri325/Ri325AppDelegate.swift`, which this app does not compile, as it has its
/// own `@main`). Only this file is written for the run: it shows the app's first controller in a navigation controller, as that delegate does.
extension Feature {
    static let ri325UIKitDevices = Feature(
        id: "ri-325",
        title: "Device features in a UIKit app",
        ticket: "remaining-issues 325",
        summary: "iOS to Android: UIKit screens that present the mail and message composers and the contact picker, hold a calendar, the contacts and Bluetooth, save a weekly event and change its later weeks, and open the calendar's and the contacts' own screens. On the iPhone the original Swift; on Android OneNative's converted app, an APK of its own (the ri-325 Android APK build). Delete the weekly event from your calendar at the end.",
        steps: [
            Step(id: "U1 · Mail",
                 whatToDo: "Open \"UIKit screens\", then \"Mail, messages and contacts\". Tap \"Send mail\", look at the mail, then cancel it or go back.",
                 whatYouShouldSee: "The mail app opens with ri325@example.com, the subject \"ri-325\" and the text \"Sent from a UIKit screen\". Back in the app the top text reads \"Mail finished: 0\" on the iPhone and \"Mail finished: -1\" on Android (Android does not say what the user did). Without a mail app: \"No mail app\"."),
            Step(id: "U2 · Message",
                 whatToDo: "Tap \"Send message\", look at the message, then cancel it or go back.",
                 whatYouShouldSee: "The messages app opens to 5550325 with \"Hello from ri-325\". Back in the app: \"Message finished: 0\" on the iPhone, \"Message finished: -1\" on Android."),
            Step(id: "U3 · Pick a contact",
                 whatToDo: "Tap \"Pick a contact\" and choose one. Then tap it again and go back without choosing.",
                 whatYouShouldSee: "The phone's contact picker; then \"Picked Given Family\" for the contact (on Android the app asks for the contacts after the choice); going back gives \"Picker cancelled\"."),
            Step(id: "U4 · Calendar",
                 whatToDo: "Go back and open \"Calendar and contacts\". Tap \"Count this week's events\" and allow the calendar.",
                 whatYouShouldSee: "The calendar dialog, then \"N events this week, M repeating\" with the numbers your calendar shows for the next seven days."),
            Step(id: "U5 · A weekly event",
                 whatToDo: "Tap \"Save a weekly event\". Open the phone's calendar app and look at the next weeks, then come back and tap \"Count this week's events\" again.",
                 whatYouShouldSee: "\"Saved, repeats: true\". In the calendar app \"ri-325 weekly\" starts in an hour, lasts half an hour and repeats every week, four times in all. The count has one more event, and it is counted as repeating."),
            Step(id: "U6 · Change the later weeks",
                 whatToDo: "Tap \"Move it and the later ones an hour\". Look at the four weeks in the calendar app.",
                 whatYouShouldSee: "\"Moved from the second week on\". The first week stays at its time; the second, third and fourth are an hour later. Still four in all."),
            Step(id: "U7 · The calendar's own screen",
                 whatToDo: "Tap \"New event in the calendar app\". Look at the new event, then cancel it.",
                 whatYouShouldSee: "The calendar's new event screen with \"ri-325 from the edit screen\", in two hours, an hour long. After cancelling: \"Calendar app closed: 0\" on the iPhone, \"Calendar app closed: -1\" on Android."),
            Step(id: "U8 · The contacts' own screens",
                 whatToDo: "Tap \"Count the contacts\" (allow the contacts). Tap \"New contact in the contacts app\", look, cancel. Then tap \"Show a contact in the contacts app\" and go back.",
                 whatYouShouldSee: "\"N contacts\". The contacts app's new contact with Ri Threetwofive and the mobile number 5550325; after cancelling, \"Contacts app closed\" and the Calendar screen again. Then the first contact's own page (\"Showing Name\"); back gives the Calendar screen."),
            Step(id: "U9 · Bluetooth",
                 whatToDo: "Go back and open \"Bluetooth\" with Bluetooth on, and allow it. Wait a few seconds. Then turn Bluetooth off.",
                 whatYouShouldSee: "\"Scanning\", then \"N found, last Name at -NN dBm\" as devices near the phone are found. With Bluetooth off: \"Bluetooth is off\". The app does not crash."),
        ],
        entries: [
            Entry(id: "uikit", title: "UIKit screens") { AnyView(Ri325Host().ignoresSafeArea()) },
        ]
    )
}

/// What `Ri325AppDelegate` does: the home controller in a navigation controller.
private struct Ri325Host: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        UINavigationController(rootViewController: Ri325HomeViewController())
    }

    func updateUIViewController(_ controller: UINavigationController, context: Context) {}
}
