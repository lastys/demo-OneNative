import Foundation

final class MessageStore: Hashable {
    static func == (lhs: MessageStore, rhs: MessageStore) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    static let shared: MessageStore = MessageStore()
    static let pageSize: Int = 50

    init() {
    }

    // from MessageStore.context
    var context: Any? {
        fatalError("Port from Swift: context")
    }

    // from MessageStore.save
    func save(_ message: WatchMessage) {
        fatalError("Port from Swift: save")
    }

    // from MessageStore.fetchPage
    func fetchPage(_ filter: MessageFilter, _ before: PageCursor?, _ limit: Int = MessageStore.pageSize) -> ([MessageItem], Bool) {
        fatalError("Port from Swift: fetchPage")
    }

    // from MessageStore.fetchGroups
    func fetchGroups() -> [WatchGroup] {
        fatalError("Port from Swift: fetchGroups")
    }

    // from MessageStore.pruneExpired
    func pruneExpired(_ now: Date) -> Int {
        fatalError("Port from Swift: pruneExpired")
    }

    // from MessageStore.deleteMessages
    func deleteMessages(_ filter: MessageFilter, _ startDate: Date, _ endDate: Date) -> Int {
        fatalError("Port from Swift: deleteMessages")
    }

    // from MessageStore.deleteMessages
    func deleteMessages(_ predicate: Any?, _ batchSize: Int? = nil) -> Int {
        fatalError("Port from Swift: deleteMessages")
    }

    // from MessageStore.upsertGroup
    func upsertGroup(_ key: String, _ date: Date, _ `in`: Any?) {
        fatalError("Port from Swift: upsertGroup")
    }

    // from MessageStore.reconcileGroups
    func reconcileGroups(_ `in`: Any?) {
        fatalError("Port from Swift: reconcileGroups")
    }

    // from MessageStore.pagePredicate
    func pagePredicate(_ filter: MessageFilter, _ before: PageCursor?) -> Any? {
        fatalError("Port from Swift: pagePredicate")
    }

    // from MessageStore.cursorPredicate
    func cursorPredicate(_ cursor: PageCursor) -> Any? {
        fatalError("Port from Swift: cursorPredicate")
    }
}

indirect enum MessageFilter: Hashable {
    case all
    case group(String)
}

