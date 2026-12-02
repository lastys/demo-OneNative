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
    var dateStyle: MessageListCellDateStyle = MessageListCellDateStyle.relative

    init(message: Message) {
    }

    init(_ message: Message) {
    }

    // from MessageItemModel.dateStyleDidSet
    // ONENATIVE-REVIEW (confidence: low): not translated — an `if`/`when` shape this translator doesn't recognize (only `if (cond) { }` and `when (subject) { }` AS STATEMENTS, not as expressions, are supported). Original Kotlin:
    // var dateText: String?
    //         when (val subject0 = dateStyle) {
    //             MessageListCellDateStyle.relative -> {
    //                 dateText = createDate?.agoFormatString()
    //             }
    //             MessageListCellDateStyle.exact -> {
    //                 dateText = createDate?.formatString(format = "yyyy-MM-dd HH:mm")
    //             }
    //         }
    //         run {
    //             val expireDate = expireDate
    //             if (expireDate != null) {
    //                 dateText = listOf(dateText, expireDate.expiryTimeSinceNow).mapNotNull { it }.joinToString(" · ")
    //             }
    //         }
    //         this.dateText = dateText
    func dateStyleDidSet() {
        fatalError("TODO: port from Kotlin")
    }
}

