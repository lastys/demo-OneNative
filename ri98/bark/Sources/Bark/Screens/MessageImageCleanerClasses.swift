import Foundation
import Kingfisher
import RealmSwift

final class MessageImageCleaner: Hashable {
    static func == (lhs: MessageImageCleaner, rhs: MessageImageCleaner) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    let cleanQueue: DispatchQueue = DispatchQueue(label: "me.fin.bark.message-image-clean", qos: DispatchQoS.utility)
    static let shared: MessageImageCleaner = MessageImageCleaner()
    lazy var imageCache: ImageCache? = {
        let groupUrl = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: "group.bark")
        guard let groupUrl else {
            return nil
        }
        return try? ImageCache(name: "shared", cacheDirectoryURL: groupUrl)
    }()

    init() {
    }

    // from MessageImageCleaner.imageUrls
    func imageUrls(_ `in`: Results<Message>) -> [String] {
        let messages = `in`
        return Array(Set(messages.compactMap { $0.image }))
    }

    // from MessageImageCleaner.removeUnreferencedImages
    func removeUnreferencedImages(_ imageUrls: [String]) async {
        let candidates = Set(imageUrls)
        if (!(!candidates.isEmpty)) {
            return
        }
        await withCheckedContinuation { (continuation: CheckedContinuation<Void, Never>) in
            cleanQueue.async() { 
                let cache = self.imageCache
                guard let cache else {
                    continuation.resume()
                    return
                }
                let realm = try? Realm()
                guard let realm else {
                    continuation.resume()
                    return
                }
                realm.refresh()
                let messages = realm.objects(Message.self)
                let group = DispatchGroup()
                for imageUrl in candidates {
                    let url = URL(string: imageUrl)
                    guard let url else {
                        continue
                    }
                    let aliases = Set([imageUrl, String(describing: url), imageUrl.removingPercentEncoding].compactMap { $0 })
                    if (!(messages.filter("image IN %@", aliases).isEmpty)) {
                        continue
                    }
                    group.enter()
                    cache.removeImage(forKey: url.cacheKey, fromMemory: true, fromDisk: true) { group.leave() }
                }
                group.notify(queue: self.cleanQueue) { continuation.resume() }
            }
        }
    }
}

