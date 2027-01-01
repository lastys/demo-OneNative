import Foundation

extension Set {
    func addOrRemove(_ element: Element) -> Set<Element> {
        var copy = self
        if (!copy.insert(element).inserted) {
            copy.remove(element)
        }
        return copy
    }
}

struct IllegalArgumentException: Error {
    var message: String? = nil

    init(_ message: String? = nil) {
        self.message = message
    }
}

struct IllegalStateException: Error {
    var message: String? = nil

    init(_ message: String? = nil) {
        self.message = message
    }
}
