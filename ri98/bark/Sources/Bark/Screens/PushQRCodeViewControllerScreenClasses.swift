import Foundation

final class PushQRCodeViewController: Hashable {
    static func == (lhs: PushQRCodeViewController, rhs: PushQRCodeViewController) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init() {
    }
}

