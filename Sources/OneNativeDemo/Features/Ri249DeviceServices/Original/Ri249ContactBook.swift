import Combine
import Contacts

/// ri-249: the contacts of ticket 249 on a phone: the permission dialogs, and a contact saved, renamed and deleted.
final class Ri249ContactBook: ObservableObject {
    @Published var message = "Nothing yet"
    @Published var count = 0

    private let store = CNContactStore()

    func ask() {
        store.requestAccess(for: .contacts) { granted, _ in
            DispatchQueue.main.async {
                self.message = granted ? "Access: yes" : "Access: no"
            }
        }
    }

    func countTests() {
        do {
            let found = try store.unifiedContacts(matching: CNContact.predicateForContacts(matchingName: "Ri249"), keysToFetch: [CNContactGivenNameKey as CNKeyDescriptor, CNContactFamilyNameKey as CNKeyDescriptor, CNContactPhoneNumbersKey as CNKeyDescriptor])
            count = found.count
            message = found.map { "\($0.givenName) \($0.familyName) \($0.phoneNumbers.count) numbers" }.joined(separator: ", ")
        } catch {
            message = "Count failed: \(error.localizedDescription)"
        }
    }

    func add() {
        let contact = CNMutableContact()
        contact.givenName = "Ri249"
        contact.familyName = "Tester"
        contact.phoneNumbers = [CNLabeledValue(label: CNLabelPhoneNumberMobile, value: CNPhoneNumber(stringValue: "+15550100"))]
        contact.emailAddresses = [CNLabeledValue(label: CNLabelHome, value: "ri249@example.com" as NSString)]
        let request = CNSaveRequest()
        request.add(contact, toContainerWithIdentifier: nil)
        do {
            try store.execute(request)
            message = "Saved, identifier set: \(!contact.identifier.isEmpty)"
        } catch {
            message = "Save failed: \(error.localizedDescription)"
        }
    }

    func rename() {
        do {
            let found = try store.unifiedContacts(matching: CNContact.predicateForContacts(matchingName: "Ri249"), keysToFetch: [CNContactGivenNameKey as CNKeyDescriptor, CNContactFamilyNameKey as CNKeyDescriptor])
            guard let first = found.first, let mutable = first.mutableCopy() as? CNMutableContact else {
                message = "No Ri249 contact"
                return
            }
            mutable.familyName = "Renamed"
            let request = CNSaveRequest()
            request.update(mutable)
            try store.execute(request)
            message = "Renamed"
        } catch {
            message = "Rename failed: \(error.localizedDescription)"
        }
    }

    func removeAll() {
        do {
            let found = try store.unifiedContacts(matching: CNContact.predicateForContacts(matchingName: "Ri249"), keysToFetch: [CNContactGivenNameKey as CNKeyDescriptor])
            let request = CNSaveRequest()
            for contact in found {
                request.delete(contact.mutableCopy() as! CNMutableContact)
            }
            try store.execute(request)
            message = "Deleted \(found.count)"
        } catch {
            message = "Delete failed: \(error.localizedDescription)"
        }
    }
}
