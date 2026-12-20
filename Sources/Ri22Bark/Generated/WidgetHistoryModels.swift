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
    // declined (no iOS form): `String`
    // let id: String
    // declined (no iOS form): `String`
    // var group: String? = nil
    // declined (no iOS form): `String`
    // var title: String? = nil
    // declined (no iOS form): `String`
    // var subtitle: String? = nil
    // declined (no iOS form): `String`
    // var body: String? = nil
    // declined (no iOS form): `String`
    // var image: String? = nil
    let createDate: Date
}

struct WidgetHistorySnapshot {
    let messages: [WidgetHistoryMessage]

    // from WidgetHistorySnapshot.availableGroups
    // declined (no iOS form): `String`
    // var availableGroups: [String] {
    // return messages.reduce(into: []) { result, message in
    // let group = message.group
    // guard let group else {
    // return
    // }
    // if (!(!group.isEmpty)) {
    // return
    // }
    // if (!(!result.contains(group))) {
    // return
    // }
    // return result.append(group)
    // }
    // }

    // from WidgetHistorySnapshot.recentMessages
    // declined (no iOS form): `String`
    // func recentMessages(`in`: String?, limit: Int = WidgetHistoryConstants.displayLimit) -> [WidgetHistoryMessage] {
    // let group = `in`
    // let filteredMessages: [WidgetHistoryMessage]
    // if (group != nil) {
    // let group = group!
    // filteredMessages = messages.filter { $0.group == group }
    // } else {
    // filteredMessages = messages
    // }
    // return Array(Array(filteredMessages.prefix(limit)))
    // }
}

