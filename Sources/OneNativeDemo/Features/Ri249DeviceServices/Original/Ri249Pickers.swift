import ContactsUI
import SwiftUI

/// ri-249: the contact picker, for a whole contact.
struct Ri249ContactPicker: UIViewControllerRepresentable {
    @Binding var name: String

    func makeUIViewController(context: Context) -> CNContactPickerViewController {
        let picker = CNContactPickerViewController()
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: CNContactPickerViewController, context: Context) {}

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    final class Coordinator: NSObject, CNContactPickerDelegate {
        let parent: Ri249ContactPicker

        init(_ parent: Ri249ContactPicker) {
            self.parent = parent
        }

        func contactPicker(_ picker: CNContactPickerViewController, didSelect contact: CNContact) {
            parent.name = "\(contact.givenName) \(contact.familyName), \(contact.phoneNumbers.count) numbers"
        }

        func contactPickerDidCancel(_ picker: CNContactPickerViewController) {
            parent.name = "Cancelled"
        }
    }
}

/// ri-249: the contact picker, for one phone number (ticket 249's `didSelect contactProperty`).
struct Ri249NumberPicker: UIViewControllerRepresentable {
    @Binding var number: String

    func makeUIViewController(context: Context) -> CNContactPickerViewController {
        let picker = CNContactPickerViewController()
        picker.delegate = context.coordinator
        picker.displayedPropertyKeys = [CNContactPhoneNumbersKey]
        return picker
    }

    func updateUIViewController(_ uiViewController: CNContactPickerViewController, context: Context) {}

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    final class Coordinator: NSObject, CNContactPickerDelegate {
        let parent: Ri249NumberPicker

        init(_ parent: Ri249NumberPicker) {
            self.parent = parent
        }

        func contactPicker(_ picker: CNContactPickerViewController, didSelect contactProperty: CNContactProperty) {
            if let phone = contactProperty.value as? CNPhoneNumber {
                parent.number = "\(contactProperty.contact.givenName): \(phone.stringValue)"
            }
        }

        func contactPickerDidCancel(_ picker: CNContactPickerViewController) {
            parent.number = "Cancelled"
        }
    }
}
