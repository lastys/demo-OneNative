import Foundation

final class MessageItemModel: Hashable {
    static func == (lhs: MessageItemModel, rhs: MessageItemModel) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    // declined (no iOS form): `String`
    // var id: String = ""
    // declined (no iOS form): `String`
    // var group: String? = nil
    var attributedText: NSAttributedString? = nil
    // declined (no iOS form): `String`
    // var dateText: String? = nil
    // declined (no iOS form): `String`
    // var image: String? = nil
    var createDate: Date? = nil
    var expireDate: Date? = nil
    var dateStyle: MessageListCellDateStyle = MessageListCellDateStyle.relative

    init(message: Message) {
    }

    init(_ message: Message) {
    }

    // from MessageItemModel.dateStyleDidSet
    func dateStyleDidSet() {
        // declined (no iOS form): `String` has no iOS counterpart. The Swift that was here:
        // var dateText: String?
        // let subject0 = dateStyle
        // switch subject0 {
        // case MessageListCellDateStyle.relative:
        // dateText = createDate?.agoFormatString()
        // case MessageListCellDateStyle.exact:
        // dateText = createDate?.formatString("yyyy-MM-dd HH:mm")
        // }
        // if let expireDate = expireDate {
        // dateText = [dateText, expireDate.expiryTimeSinceNow].compactMap { $0 }.joined(separator: " · ")
        // }
        // self.dateText = dateText
        // 
        fatalError("declined (no iOS form): String")
    }
}

