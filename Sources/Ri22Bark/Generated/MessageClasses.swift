import Foundation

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
    var rawValue: String!

    init() {
    }

    // from Message.type
    var type: BodyType {
        guard let bodyType = bodyType else { return BodyType.plainText }
        return BodyType.allCases.first { $0.rawValue == bodyType } ?? BodyType.plainText
    }
}

