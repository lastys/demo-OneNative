import Combine
import EventKit

/// ri-249: the calendar's permission dialog on a phone.
final class Ri249Agenda: ObservableObject {
    @Published var message = "Nothing yet"

    private let store = EKEventStore()

    func ask() {
        store.requestAccess(to: .event) { granted, _ in
            DispatchQueue.main.async {
                self.message = granted ? "Calendar access: yes" : "Calendar access: no"
            }
        }
    }

    func countToday() {
        guard EKEventStore.authorizationStatus(for: .event) == .fullAccess || EKEventStore.authorizationStatus(for: .event) == .authorized else {
            message = "No calendar access"
            return
        }
        let today = store.predicateForEvents(withStart: Date(), end: Date().addingTimeInterval(86400), calendars: nil)
        message = "Events in the next day: \(store.events(matching: today).count)"
    }
}
