import Foundation

enum MessageDeletionCoordinator {

    // from MessageDeletionCoordinator.delete
    // declined (no iOS form): `String`
    // static func delete(ids: [String]) {
    // fatalError("Port from Swift: delete")
    // }

    // from MessageDeletionCoordinator.removeImageCaches
    // declined (no iOS form): `String`
    // static func removeImageCaches(imageUrls: [String]) {
    // MessageImageCleaner.shared.removeUnreferencedImages(imageUrls)
    // }

    // from MessageDeletionCoordinator.deleteInCurrentRealm
    // declined (no iOS form): `String`
    // static func deleteInCurrentRealm(messages: Results<Message>, `in`: Realm) -> [String] {
    // let realm = `in`
    // let imageUrls = MessageImageCleaner.shared.imageUrls(messages)
    // if (!(!messages.isEmpty)) {
    // return []
    // }
    // try! realm.write {
    // realm.delete(messages)
    // }
    // return imageUrls
    // }
}

