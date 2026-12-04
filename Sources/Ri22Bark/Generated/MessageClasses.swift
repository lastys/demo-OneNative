import Foundation
import SwiftyJSON

final class Message: Hashable {
    static func == (lhs: Message, rhs: Message) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var title: String? = nil
    var subtitle: String? = nil
    var body: String? = nil
    var bodyType: String? = nil
    var url: String? = nil
    var image: String? = nil
    var group: String? = nil
    var createDate: Date? = nil
    var expireDate: Date? = nil

    init() {
    }

    // from Message.type
    var type: BodyType {
        guard let bodyType = bodyType else { return BodyType.plainText }
        return BodyType.allCases.first { $0.rawValue == bodyType } ?? BodyType.plainText
    }
}

// from global.Message
func MessageFunction(_ json: JSON) -> Message? {
    let instance = Message()
    let id = json["id"].string
    guard let id else {
        return nil
    }
    let createDate = json["createDate"].int64
    guard let createDate else {
        return nil
    }
    instance.id = id
    instance.title = json["title"].string
    instance.subtitle = json["subtitle"].string
    instance.body = json["body"].string
    instance.bodyType = json["bodyType"].string
    instance.url = json["url"].string
    instance.image = json["image"].string
    instance.group = json["group"].string
    instance.createDate = Date(timeIntervalSince1970: TimeInterval(createDate))
    if let expireDate = json["expireDate"].int64 {
        instance.expireDate = Date(timeIntervalSince1970: TimeInterval(expireDate))
    }
    return instance
}

