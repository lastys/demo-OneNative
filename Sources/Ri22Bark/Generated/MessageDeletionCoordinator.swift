import Foundation

enum MessageDeletionCoordinator {
    static let realm = Realm()
    static let messages = realm.objects(Message::class).filter("id IN %@", ids)
    static let imageUrls = deleteInCurrentRealm(messages, `in` = realm)
    static let realm = `in`
    static let imageUrls = MessageImageCleaner.shared.imageUrls(messages)
}

