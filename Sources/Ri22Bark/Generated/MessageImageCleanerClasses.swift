import Foundation

final class MessageImageCleaner: Hashable {
    static func == (lhs: MessageImageCleaner, rhs: MessageImageCleaner) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    let cleanQueue: DispatchQueue = DispatchQueue(label: "me.fin.bark.message-image-clean", qos: DispatchQoS.utility)
    static let shared: MessageImageCleaner = MessageImageCleaner()

    init() {
    }

    // from MessageImageCleaner.imageCache
    var imageCache: Any? {
        fatalError("Port from Swift: imageCache")
    }

    // from MessageImageCleaner.imageUrls
    // declined (no iOS form): `String`
    // func imageUrls(_ `in`: Results<Message>) -> [String] {
    // let messages = `in`
    // return Array(Set(messages.compactMap { $0.image }))
    // }

    // from MessageImageCleaner.removeUnreferencedImages
    // declined (no iOS form): `String`
    // func removeUnreferencedImages(_ imageUrls: [String]) {
    // fatalError("Port from Swift: removeUnreferencedImages")
    // }
}

