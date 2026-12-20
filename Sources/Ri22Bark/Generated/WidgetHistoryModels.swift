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
    var group: String? = nil
    var title: String? = nil
    var subtitle: String? = nil
    var body: String? = nil
    var image: String? = nil
    let createDate: Date
}

struct WidgetHistorySnapshot {
    let messages: [WidgetHistoryMessage]

    // from WidgetHistorySnapshot.availableGroups
    var availableGroups: [String] {
        return messages.reduce(into: []) { result, message in
            let group = message.group
            guard let group else {
                return
            }
            if (!(!group.isEmpty)) {
                return
            }
            if (!(!result.contains(group))) {
                return
            }
            return result.append(group)
        }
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

