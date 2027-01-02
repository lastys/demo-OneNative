import Foundation
import RealmSwift

enum MessageDeletionCoordinator {

    // from MessageDeletionCoordinator.delete
    @MainActor static func delete(ids: [String]) async {
        if (!(!ids.isEmpty)) {
            return
        }
        let realm = try! await Realm()
        let messages = realm.objects(Message.self).filter("id IN %@", ids)
        let imageUrls = deleteInCurrentRealm(messages: messages, in: realm)
        await removeImageCaches(imageUrls: imageUrls)
    }

    // from MessageDeletionCoordinator.removeImageCaches
    static func removeImageCaches(imageUrls: [String]) async {
        await MessageImageCleaner.shared.removeUnreferencedImages(imageUrls)
    }

    // from MessageDeletionCoordinator.deleteInCurrentRealm
    static func deleteInCurrentRealm(messages: Results<Message>, `in`: Realm) -> [String] {
        let realm = `in`
        let imageUrls = MessageImageCleaner.shared.imageUrls(messages)
        if (!(!messages.isEmpty)) {
            return []
        }
        try! realm.write {
                                realm.delete(messages)
                            }
        return imageUrls
    }
}

