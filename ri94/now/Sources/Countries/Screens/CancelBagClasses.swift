import Foundation

final class CancelBag: Hashable {
    static func == (lhs: CancelBag, rhs: CancelBag) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var equalToAny: Bool

    init(equalToAny: Bool = false) {
        self.equalToAny = equalToAny
    }

    init(_ equalToAny: Bool) {
        self.equalToAny = equalToAny
    }

    // from CancelBag.cancel
    func cancel() {
        subscriptions = []
    }

    // from CancelBag.isEqual
    func isEqual(_ to: CancelBag) -> Bool {
        return to === self || to.equalToAny || self.equalToAny
    }
}

