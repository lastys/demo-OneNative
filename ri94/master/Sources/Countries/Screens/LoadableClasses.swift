import Foundation

final class ValueIsMissingError: Hashable {
    static func == (lhs: ValueIsMissingError, rhs: ValueIsMissingError) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init() {
    }

    // from ValueIsMissingError.message
    var message: String {
        OneNativeAppContext.application.getString("data_is_missing")
    }
}

