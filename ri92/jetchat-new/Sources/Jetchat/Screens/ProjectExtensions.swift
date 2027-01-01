import Foundation
import RxSwift

extension NavBackStack where Key == NavKey {
    func openConversation(_ channel: String) {
        removeAll { !($0 is Conversation) }
        self[0] = Conversation(channel: channel)
    }
    func openProfile(_ userId: String) {
        let profile = Profile(userId: userId)
        if (lastOrNull() != profile) {
            add(profile)
        }
    }
}
