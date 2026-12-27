import SwiftUI

/// ri-249: the phone run of OneNative's remaining-issues ticket 249 (Bluetooth, calendar, contacts and mail: what 234 left).
/// `Original/` is a screen written for this run: the permission dialogs of the contacts and the calendar, a test contact saved, renamed and deleted
/// (`CNMutableContact`, `CNSaveRequest`), the contact picker for a whole contact and for one phone number (`didSelect contactProperty`), and a mail
/// with an attachment (`addAttachmentData`). In the Android demo app the same screen is OneNative's converted Kotlin, untouched apart from its
/// package (`ri249`, from OneNative branch `remaining-issues-249-device-apis-what-234-left`). Only this file is written for the run.
extension Feature {
    static let ri249DeviceServices = Feature(
        id: "ri-249",
        title: "Contacts, calendar and mail on a phone",
        ticket: "remaining-issues 249",
        summary: "iOS to Android: the permission dialogs of the contacts and the calendar, a contact saved, renamed and deleted, the contact picker for a contact and for one number, and a mail with an attachment. On the iPhone the original Swift; in the Android demo app OneNative's converted Kotlin. Use a phone you can add a test contact to: the run deletes it at the end.",
        steps: [
            Step(id: "D1 · Contacts dialog, refuse",
                 whatToDo: "Open \"Devices\". Tap \"Ask for the contacts\" and refuse in the dialog.",
                 whatYouShouldSee: "The system's contacts dialog. After refusing, the top text reads \"Access: no\". On Android a second tap may show the dialog once more; after a second refusal Android shows none."),
            Step(id: "D2 · Contacts dialog, allow",
                 whatToDo: "Allow the contacts in the phone's settings for the demo app (or reinstall it), open \"Devices\" again and tap \"Ask for the contacts\"; allow.",
                 whatYouShouldSee: "\"Access: yes\"."),
            Step(id: "D3 · Turn the phone with a dialog open",
                 whatToDo: "With the contacts not yet allowed (or with the calendar in D5), tap the ask button and turn the phone while the dialog is open, then answer it.",
                 whatYouShouldSee: "The dialog stays or comes back once; the answer is shown in the text above the button. The app does not crash."),
            Step(id: "D4 · Save, count, rename, delete",
                 whatToDo: "Tap \"Save a test contact\", then \"Count the test contacts\", then \"Rename the test contact\", then \"Count\" again, then \"Delete the test contacts\" and \"Count\" once more. Open the phone's Contacts app between the steps if you like.",
                 whatYouShouldSee: "\"Saved, identifier set: true\"; Count reads \"Ri249 Tester 1 numbers\"; after Rename, Count reads \"Ri249 Renamed 1 numbers\" (the number is kept); \"Deleted 1\"; the last Count reads an empty text. On Android the first Save asks to write the contacts."),
            Step(id: "D5 · Calendar dialog",
                 whatToDo: "Tap \"Ask for the calendar\": refuse once, then allow (in the settings if no dialog shows), then tap \"Count today's events\".",
                 whatYouShouldSee: "\"Calendar access: no\", then \"Calendar access: yes\", then \"Events in the next day: N\" with the number your calendar shows for the next 24 hours."),
            Step(id: "D6 · Pick a contact",
                 whatToDo: "Tap \"Pick a contact\" and choose a contact with a phone number. Then open it again and go back without choosing.",
                 whatYouShouldSee: "The phone's contact picker; then \"Given Family, N numbers\" for the contact; going back gives \"Cancelled\"."),
            Step(id: "D7 · Pick a number",
                 whatToDo: "Tap \"Pick a number\" and choose one phone number.",
                 whatYouShouldSee: "The picker shows phone numbers (on Android the list of numbers), and the text reads \"Given: the number\" you chose."),
            Step(id: "D8 · Mail a report",
                 whatToDo: "Tap \"Mail a report\" (it is grey without a mail account). Look at the mail, then cancel it.",
                 whatYouShouldSee: "The mail app opens with ri249@example.com, the subject \"ri-249 report\", the text, and ri249-report.csv attached (two lines). On Android only mail apps are offered."),
        ],
        entries: [
            Entry(id: "devices", title: "Devices") { AnyView(Ri249DevicesView()) },
        ]
    )
}
