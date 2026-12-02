import Foundation

enum WidgetHistoryConstants {
    static let appGroupIdentifier = "group.bark"
    static let snapshotFilename = "recent_messages_snapshot.json"
    static let widgetKind = "RecentMessagesWidget"
    static let displayLimit = 3
    static let snapshotRetentionLimit = 100
    static let bodyCharacterLimit = 500
}

struct WidgetHistoryMessage: Hashable {
    let id: String
    let group: String?
    let title: String?
    let subtitle: String?
    let body: String?
    let image: String?
    let createDate: Date
}

struct WidgetHistorySnapshot {
    let messages: [WidgetHistoryMessage]

    // from WidgetHistorySnapshot.availableGroups
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`when` shape this translator doesn't recognize (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported). Original Kotlin:
    // return messages.reduce(into = mutableListOf<String>()) { result, message ->
    //                 val group = message.group
    //                 if (group == null) {
    //                     return@reduce
    //                 }
    //                 if (!(!group.isEmpty())) {
    //                     return@reduce
    //                 }
    //                 if (!(!result.contains(group))) {
    //                     return@reduce
    //                 }
    //                 result.append(group)
    //             }
    var availableGroups: [String] {
        fatalError("TODO: port from Kotlin")
    }

    // from WidgetHistorySnapshot.recentMessages
    func recentMessages(`in`: String?, limit: Int = WidgetHistoryConstants.displayLimit) -> [WidgetHistoryMessage] {
        let group = `in`
        let filteredMessages: [WidgetHistoryMessage]
        if (group != nil) {
            let group = group!
            filteredMessages = messages.filter { $0.group == group }
        } else {
            filteredMessages = messages
        }
        return Array(Array(filteredMessages.prefix(limit)))
    }
}

