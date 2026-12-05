import Foundation

final class WidgetHistorySnapshotStore: Hashable {
    static func == (lhs: WidgetHistorySnapshotStore, rhs: WidgetHistorySnapshotStore) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    let accessQueue: DispatchQueue = DispatchQueue(label: "me.fin.bark.widget-history-snapshot", qos: DispatchQoS.utility)
    var encoder: JSONEncoder!
    var decoder: JSONDecoder!
    static let shared: WidgetHistorySnapshotStore = WidgetHistorySnapshotStore()

    init() {
    }

    // from WidgetHistorySnapshotStore.snapshotURL
    var snapshotURL: URL? {
        FileManager.default
        .containerURL(forSecurityApplicationGroupIdentifier: WidgetHistoryConstants.appGroupIdentifier)?.appendingPathComponent(WidgetHistoryConstants.snapshotFilename)
    }

    // from WidgetHistorySnapshotStore.refreshFromRealmAsync
    func refreshFromRealmAsync(_ limit: Int = WidgetHistoryConstants.snapshotRetentionLimit) {
        fatalError("Port from Swift: refreshFromRealmAsync")
    }

    // from WidgetHistorySnapshotStore.prependMessage
    func prependMessage(_ message: WidgetHistoryMessage, _ limit: Int = WidgetHistoryConstants.snapshotRetentionLimit) {
        fatalError("Port from Swift: prependMessage")
    }

    // from WidgetHistorySnapshotStore.syncFromMessagesLocked
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`else` with no block body. Original Kotlin:
    // val items = Array(messages.sortedWith(Comparator { a, b -> if (a.createDate > b.createDate) -1 else if (b.createDate > a.createDate) 1 else 0 }).take(limit))
    //         write(WidgetHistorySnapshot(messages = items))
    func syncFromMessagesLocked(_ messages: [WidgetHistoryMessage], _ limit: Int) {
        fatalError("TODO: port from Kotlin")
    }

    // from WidgetHistorySnapshotStore.prependMessageLocked
    func prependMessageLocked(_ message: WidgetHistoryMessage, _ limit: Int) {
        var items = load()?.messages ?? []
        items.removeAll() { $0.id == message.id }
        items.insert(message, at: 0)
        let deduplicated = items.sorted() { p0, p1 in p0.createDate > p1.createDate }.take(limit)
        write(WidgetHistorySnapshot(messages: deduplicated))
    }

    // from WidgetHistorySnapshotStore.load
    func load() -> WidgetHistorySnapshot? {
        let url = snapshotURL
        guard let url else {
            return nil
        }
        let data = runCatching { Data(contentsOf: url) }.getOrNull()
        guard let data else {
            return nil
        }
        return runCatching { decoder.decode(WidgetHistorySnapshot.self, from: data) }.getOrNull()
    }

    // from WidgetHistorySnapshotStore.write
    func write(_ snapshot: WidgetHistorySnapshot) {
        fatalError("Port from Swift: write")
    }

    // from WidgetHistorySnapshotStore.reloadWidget
    func reloadWidget() {
        fatalError("Port from Swift: reloadWidget")
    }
}

