import Foundation

enum WidgetHistoryConstants {
    static let appGroupIdentifier = "group.bark"
    static let snapshotFilename = "recent_messages_snapshot.json"
    static let widgetKind = "RecentMessagesWidget"
    static let displayLimit = 3
    static let snapshotRetentionLimit = 100
    static let bodyCharacterLimit = 500
}

struct WidgetHistoryMessage: Hashable, Codable {
    let id: String
    var group: String? = nil
    var title: String? = nil
    var subtitle: String? = nil
    var body: String? = nil
    var image: String? = nil
    let createDate: Date

    // from WidgetHistoryMessage.invoke
    static func invoke(id: String, group: String?, title: String?, subtitle: String?, body: String?, image: String?, createDate: Date) -> WidgetHistoryMessage {
        let selfId: String
        let selfGroup: String?
        let selfTitle: String?
        let selfSubtitle: String?
        let selfBody: String?
        let selfImage: String?
        let selfCreateDate: Date
        selfId = id
        selfGroup = group
        selfTitle = title
        selfSubtitle = subtitle
        selfBody = body?.trimmedForWidget()
        selfImage = image
        selfCreateDate = createDate
        return WidgetHistoryMessage(id: selfId, group: selfGroup, title: selfTitle, subtitle: selfSubtitle, body: selfBody, image: selfImage, createDate: selfCreateDate)
    }

    // from WidgetHistoryMessage.invoke
    static func invoke(id: String, group: String?, title: String?, subtitle: String?, body: String?, bodyType: String?, image: String?, createDate: Date) -> WidgetHistoryMessage {
        let normalizedBody: String?
        do {
            let body = body
            if let body = body, bodyType == "markdown" {
                normalizedBody = MarkdownParser(configuration: MarkdownParser.Configuration.clear).parse(body).string.replacingOccurrences(of: "\n\n+", with: "\n", options: .regularExpression)
            } else {
                normalizedBody = body
            }
        }
        return invoke(id: id, group: group, title: title, subtitle: subtitle, body: normalizedBody, image: image, createDate: createDate)
    }

    // from WidgetHistoryMessage.invoke
    static func invoke(message: Message) -> WidgetHistoryMessage {
        return invoke(id: message.id, group: message.group, title: message.title, subtitle: message.subtitle, body: message.body, bodyType: message.bodyType, image: message.image, createDate: message.createDate ?? Date())
    }
}

struct WidgetHistorySnapshot: Hashable, Codable {
    var messages: [WidgetHistoryMessage]

    // from WidgetHistorySnapshot.availableGroups
    var availableGroups: [String] {
        return [].also { result in
            messages.forEach { message in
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
                result.append(group)
            }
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
        return Array(filteredMessages.prefix(limit))
    }
}

