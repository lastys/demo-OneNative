import Foundation

struct ProfileScreenState: Hashable {
    var userId: String
    var photo: String?
    var name: String
    var status: String
    var displayName: String
    var position: String
    var twitter: String = ""
    var timeZone: String?
    var commonChannels: String?

    // from ProfileScreenState.isMe
    func isMe() -> Bool {
        userId == meProfile.userId
    }
}

