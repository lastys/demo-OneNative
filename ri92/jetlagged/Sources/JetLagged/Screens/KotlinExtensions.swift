import Foundation

struct IllegalArgumentException: Error {
    var message: String? = nil

    init(_ message: String? = nil) {
        self.message = message
    }
}
