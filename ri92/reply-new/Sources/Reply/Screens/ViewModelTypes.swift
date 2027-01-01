import Foundation

struct Account: Hashable {
    var id: Int64
    var uid: Int64
    var firstName: String
    var lastName: String
    var email: String
    var altEmail: String
    var avatar: String
    var isCurrentAccount: Bool = false
}

struct Email: Hashable {
    var id: Int64
    var sender: Account
    var recipients: [Account] = []
    var subject: String
    var body: String
    var attachments: [EmailAttachment] = []
    var isImportant: Bool = false
    var isStarred: Bool = false
    var mailbox: MailboxType = MailboxType.inbox
    var createdAt: String
    var threads: [Email] = []
}

struct EmailAttachment: Hashable {
    var resId: String
    var contentDesc: String
}

protocol EmailsRepository {
    func getAllEmails() -> AsyncStream<[Email]>
    func getCategoryEmails(_ category: MailboxType) -> AsyncStream<[Email]>
    func getAllFolders() -> [String]
    func getEmailFromId(_ id: Int64) -> AsyncStream<Email?>
}

enum MailboxType: Hashable, CaseIterable {
    case inbox
    case drafts
    case sent
    case spam
    case trash
}

enum ReplyContentType: Hashable, CaseIterable {
    case singlePane
    case dualPane
}

struct ReplyHomeUIState: Hashable {
    var emails: [Email] = []
    var selectedEmails: Set<Int64> = []
    var openedEmail: Email? = nil
    var isDetailOnlyOpen: Bool = false
    var loading: Bool = false
    var error: String? = nil
}

struct ReplyTopLevelDestination: Hashable {
    var route: Route
    var selectedIcon: String
    var unselectedIcon: String
    var iconTextId: Int
}

enum Route: Hashable {
    case inbox
    case articles
    case directMessages
    case groups
}

