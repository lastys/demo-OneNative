import Foundation

final class MessageItemModel: Hashable {
    static func == (lhs: MessageItemModel, rhs: MessageItemModel) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var id: String = ""
    var group: String? = nil
    var attributedText: NSAttributedString? = nil
    var dateText: String? = nil
    var image: String? = nil
    var createDate: Date? = nil
    var expireDate: Date? = nil
    var dateStyle: MessageListCellDateStyle = MessageListCellDateStyle.relative {
        didSet {
            dateStyleDidSet()
        }
    }

    init(message: Message) {
    }

    init(_ message: Message) {
    }

    // from MessageItemModel.dateStyleDidSet
    func dateStyleDidSet() {
        var dateText: String? = nil
        switch dateStyle {
        case MessageListCellDateStyle.relative:
            dateText = createDate?.agoFormatString()
        case MessageListCellDateStyle.exact:
            dateText = createDate?.formatString("yyyy-MM-dd HH:mm")
        }
        if let expireDate = expireDate {
            dateText = [dateText, expireDate.expiryTimeSinceNow].compactMap { $0 }
            .joined(separator: " · ")
        }
        self.dateText = dateText
    }
}

