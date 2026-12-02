import Foundation

final class WatchMessage: Hashable {
    static func == (lhs: WatchMessage, rhs: WatchMessage) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var id: String
    var title: String?
    var subtitle: String?
    var markdown: String?
    var body: String?
    var url: String?
    var image: String?
    var group: String
    var createDate: Date
    var expireDate: Date?

    init(id: String, title: String?, subtitle: String?, markdown: String?, body: String?, url: String?, image: String?, group: String, createDate: Date, expireDate: Date?) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.markdown = markdown
        self.body = body
        self.url = url
        self.image = image
        self.group = group
        self.createDate = createDate
        self.expireDate = expireDate
    }

    init(_ id: String, _ title: String?, _ subtitle: String?, _ markdown: String?, _ body: String?, _ url: String?, _ image: String?, _ group: String, _ createDate: Date, _ expireDate: Date?) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.markdown = markdown
        self.body = body
        self.url = url
        self.image = image
        self.group = group
        self.createDate = createDate
        self.expireDate = expireDate
    }
}

