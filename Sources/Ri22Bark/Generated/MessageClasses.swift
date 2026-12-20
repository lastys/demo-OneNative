import Foundation
import RealmSwift
import SwiftyJSON

class Message: Object {

    // declined (no iOS form): `String`
    // override static func primaryKey() -> String? { "id" }


    // declined (no iOS form): `String`
    // @objc dynamic var id: String = UUID().uuidString
    // declined (no iOS form): `String`
    // @objc dynamic var title: String? = nil
    // declined (no iOS form): `String`
    // @objc dynamic var subtitle: String? = nil
    // declined (no iOS form): `String`
    // @objc dynamic var body: String? = nil
    // declined (no iOS form): `String`
    // @objc dynamic var bodyType: String? = nil
    // declined (no iOS form): `String`
    // @objc dynamic var url: String? = nil
    // declined (no iOS form): `String`
    // @objc dynamic var image: String? = nil
    // declined (no iOS form): `String`
    // @objc dynamic var group: String? = nil
    @objc dynamic var createDate: Date? = nil
    @objc dynamic var expireDate: Date? = nil

    // from Message.type
    var type: BodyType {
        guard let bodyType = bodyType else { return BodyType.plainText }
        return BodyType.allCases.first(where: { $0.rawValue == bodyType }) ?? BodyType.plainText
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

