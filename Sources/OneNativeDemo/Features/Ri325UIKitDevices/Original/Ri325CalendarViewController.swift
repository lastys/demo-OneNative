import UIKit
import EventKit
import EventKitUI
import Contacts
import ContactsUI

/// A controller that holds an event store and a contact store, saves a repeating event, and opens the calendar's and the contacts' own screens.
class Ri325CalendarViewController: UIViewController, EKEventEditViewDelegate, CNContactViewControllerDelegate {
    private let store = EKEventStore()
    private let contacts = CNContactStore()
    private var saved: EKEvent?
    private let statusLabel = UILabel()
    private let loadButton = UIButton(type: .system)
    private let weeklyButton = UIButton(type: .system)
    private let laterButton = UIButton(type: .system)
    private let editButton = UIButton(type: .system)
    private let countButton = UIButton(type: .system)
    private let newContactButton = UIButton(type: .system)
    private let showContactButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Calendar"
        view.backgroundColor = .white
        statusLabel.text = "Not loaded"
        statusLabel.numberOfLines = 0
        loadButton.setTitle("Count this week's events", for: .normal)
        weeklyButton.setTitle("Save a weekly event", for: .normal)
        laterButton.setTitle("Move it and the later ones an hour", for: .normal)
        editButton.setTitle("New event in the calendar app", for: .normal)
        countButton.setTitle("Count the contacts", for: .normal)
        newContactButton.setTitle("New contact in the contacts app", for: .normal)
        showContactButton.setTitle("Show a contact in the contacts app", for: .normal)
        loadButton.addTarget(self, action: #selector(loadEvents), for: .touchUpInside)
        weeklyButton.addTarget(self, action: #selector(saveWeekly), for: .touchUpInside)
        laterButton.addTarget(self, action: #selector(moveLater), for: .touchUpInside)
        editButton.addTarget(self, action: #selector(editEvent), for: .touchUpInside)
        countButton.addTarget(self, action: #selector(countContacts), for: .touchUpInside)
        newContactButton.addTarget(self, action: #selector(newContact), for: .touchUpInside)
        showContactButton.addTarget(self, action: #selector(showContact), for: .touchUpInside)
        statusLabel.frame = CGRect(x: 20, y: 110, width: 320, height: 66)
        loadButton.frame = CGRect(x: 20, y: 190, width: 320, height: 44)
        weeklyButton.frame = CGRect(x: 20, y: 240, width: 320, height: 44)
        laterButton.frame = CGRect(x: 20, y: 290, width: 320, height: 44)
        editButton.frame = CGRect(x: 20, y: 340, width: 320, height: 44)
        countButton.frame = CGRect(x: 20, y: 390, width: 320, height: 44)
        newContactButton.frame = CGRect(x: 20, y: 440, width: 320, height: 44)
        showContactButton.frame = CGRect(x: 20, y: 490, width: 320, height: 44)
        view.addSubview(statusLabel)
        view.addSubview(loadButton)
        view.addSubview(weeklyButton)
        view.addSubview(laterButton)
        view.addSubview(editButton)
        view.addSubview(countButton)
        view.addSubview(newContactButton)
        view.addSubview(showContactButton)
    }

    @objc private func loadEvents() {
        store.requestFullAccessToEvents { [weak self] granted, _ in
            guard let self = self else { return }
            guard granted else {
                DispatchQueue.main.async { self.statusLabel.text = "No calendar access" }
                return
            }
            let start = Date()
            let end = start.addingTimeInterval(7 * 24 * 3600)
            let predicate = self.store.predicateForEvents(withStart: start, end: end, calendars: nil)
            let events = self.store.events(matching: predicate)
            let repeating = events.filter { $0.hasRecurrenceRules }.count
            DispatchQueue.main.async { self.statusLabel.text = "\(events.count) events this week, \(repeating) repeating" }
        }
    }

    @objc private func saveWeekly() {
        store.requestFullAccessToEvents { [weak self] granted, _ in
            guard let self = self, granted else { return }
            let event = EKEvent(eventStore: self.store)
            event.title = "ri-325 weekly"
            event.startDate = Date().addingTimeInterval(3600)
            event.endDate = event.startDate.addingTimeInterval(1800)
            event.calendar = self.store.defaultCalendarForNewEvents
            event.addRecurrenceRule(EKRecurrenceRule(recurrenceWith: .weekly, interval: 1, end: EKRecurrenceEnd(occurrenceCount: 4)))
            do {
                try self.store.save(event, span: .thisEvent)
                self.saved = event
                DispatchQueue.main.async { self.statusLabel.text = "Saved, repeats: \(event.hasRecurrenceRules)" }
            } catch {
                DispatchQueue.main.async { self.statusLabel.text = error.localizedDescription }
            }
        }
    }

    @objc private func moveLater() {
        guard let first = saved else {
            statusLabel.text = "Save the weekly event first"
            return
        }
        let predicate = store.predicateForEvents(withStart: first.startDate.addingTimeInterval(6 * 24 * 3600), end: first.startDate.addingTimeInterval(8 * 24 * 3600), calendars: nil)
        guard let second = store.events(matching: predicate).first(where: { $0.title == "ri-325 weekly" }) else {
            statusLabel.text = "No second week found"
            return
        }
        second.startDate = second.startDate.addingTimeInterval(3600)
        second.endDate = second.endDate.addingTimeInterval(3600)
        do {
            try store.save(second, span: .futureEvents)
            statusLabel.text = "Moved from the second week on"
        } catch {
            statusLabel.text = error.localizedDescription
        }
    }

    @objc private func editEvent() {
        let event = EKEvent(eventStore: store)
        event.title = "ri-325 from the edit screen"
        event.startDate = Date().addingTimeInterval(7200)
        event.endDate = event.startDate.addingTimeInterval(3600)
        let controller = EKEventEditViewController()
        controller.eventStore = store
        controller.event = event
        controller.editViewDelegate = self
        present(controller, animated: true)
    }

    @objc private func countContacts() {
        contacts.requestAccess(for: .contacts) { [weak self] granted, _ in
            guard let self = self, granted else { return }
            let request = CNContactFetchRequest(keysToFetch: [CNContactGivenNameKey as CNKeyDescriptor])
            var count = 0
            try? self.contacts.enumerateContacts(with: request) { _, _ in count += 1 }
            DispatchQueue.main.async { self.statusLabel.text = "\(count) contacts" }
        }
    }

    @objc private func newContact() {
        let contact = CNMutableContact()
        contact.givenName = "Ri"
        contact.familyName = "Threetwofive"
        contact.phoneNumbers = [CNLabeledValue(label: CNLabelPhoneNumberMobile, value: CNPhoneNumber(stringValue: "5550325"))]
        let controller = CNContactViewController(forNewContact: contact)
        controller.delegate = self
        navigationController?.pushViewController(controller, animated: true)
    }

    @objc private func showContact() {
        contacts.requestAccess(for: .contacts) { [weak self] granted, _ in
            guard let self = self, granted else { return }
            let request = CNContactFetchRequest(keysToFetch: [CNContactViewController.descriptorForRequiredKeys()])
            var first: CNContact?
            try? self.contacts.enumerateContacts(with: request) { contact, stop in
                first = contact
                stop.pointee = true
            }
            DispatchQueue.main.async {
                guard let contact = first else {
                    self.statusLabel.text = "No contact on the phone"
                    return
                }
                self.statusLabel.text = "Showing \(contact.givenName)"
                self.navigationController?.pushViewController(CNContactViewController(for: contact), animated: true)
            }
        }
    }

    func eventEditViewController(_ controller: EKEventEditViewController, didCompleteWith action: EKEventEditViewAction) {
        statusLabel.text = "Calendar app closed: \(action.rawValue)"
        controller.dismiss(animated: true)
    }

    func contactViewController(_ viewController: CNContactViewController, didCompleteWith contact: CNContact?) {
        statusLabel.text = "Contacts app closed"
        navigationController?.popToViewController(self, animated: true)
    }
}
