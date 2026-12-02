import Foundation

final class BKColor: Hashable {
    static func == (lhs: BKColor, rhs: BKColor) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init() {
    }
}

