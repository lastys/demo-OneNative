import Foundation
import Markdown
import UIKit

struct AttributedStringWalker: MarkupWalker {
    let configuration: MarkdownParser.Configuration
    var attributes: [NSAttributedString.Key: Any] = [:]
    var listStack: [ListStackTuple] = []
    var attributedString: NSMutableAttributedString = NSMutableAttributedString()

    // from AttributedStringWalker.visitDocument
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses a loop. Original Kotlin:
    // for (child in document.children) {
    //             visit(child)
    //         }
    mutating func visitDocument(_ document: Document) {
        fatalError("TODO: port from Kotlin")
    }

    // from AttributedStringWalker.visitParagraph
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses a loop. Original Kotlin:
    // if (attributedString.length > 0 && !(paragraph.parent is ListItem) && !attributedString.string.hasSuffix("\n\n")) {
    //             attributedString.append(NSAttributedString(string = "\n\n", attributes = attributes))
    //         }
    //         for (child in paragraph.children) {
    //             visit(child)
    //         }
    mutating func visitParagraph(_ paragraph: Paragraph) {
        fatalError("TODO: port from Kotlin")
    }

    // from AttributedStringWalker.visitText
    mutating func visitText(_ text: Text) {
        attributedString.append(NSAttributedString(string: text.string, attributes: attributes))
    }

    // from AttributedStringWalker.visitStrong
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses `try`/`catch`. Original Kotlin:
    // val originalAttributes = attributes
    //         try {
    //             val originalFont = attributes[NSAttributedString.Key.font] as? UIFont ?: configuration.baseFont
    //             attributes[NSAttributedString.Key.font] = originalFont.bold()
    //             for (child in strong.children) {
    //                 visit(child)
    //             }
    //         } finally {
    //             attributes = originalAttributes.toMutableMap()
    //         }
    mutating func visitStrong(_ strong: Strong) {
        fatalError("TODO: port from Kotlin")
    }

    // from AttributedStringWalker.visitEmphasis
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses `try`/`catch`. Original Kotlin:
    // val originalAttributes = attributes
    //         try {
    //             val originalFont = attributes[NSAttributedString.Key.font] as? UIFont ?: configuration.baseFont
    //             attributes[NSAttributedString.Key.font] = originalFont.italic()
    //             for (child in emphasis.children) {
    //                 visit(child)
    //             }
    //         } finally {
    //             attributes = originalAttributes.toMutableMap()
    //         }
    mutating func visitEmphasis(_ emphasis: Emphasis) {
        fatalError("TODO: port from Kotlin")
    }

    // from AttributedStringWalker.visitStrikethrough
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses `try`/`catch`. Original Kotlin:
    // val originalAttributes = attributes
    //         try {
    //             attributes[NSAttributedString.Key.strikethroughStyle] = NSUnderlineStyle.single.rawValue
    //             for (child in strikethrough.children) {
    //                 visit(child)
    //             }
    //         } finally {
    //             attributes = originalAttributes.toMutableMap()
    //         }
    mutating func visitStrikethrough(_ strikethrough: Strikethrough) {
        fatalError("TODO: port from Kotlin")
    }

    // from AttributedStringWalker.visitLink
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses `try`/`catch`. Original Kotlin:
    // val originalAttributes = attributes
    //         try {
    //             attributes[NSAttributedString.Key.foregroundColor] = configuration.linkColor
    //             attributes[NSAttributedString.Key.underlineStyle] = NSUnderlineStyle.single.rawValue
    //             run {
    //                 val destination = link.destination
    //                 if (destination != null) {
    //                     attributes[NSAttributedString.Key.link] = destination
    //                 }
    //             }
    //             for (child in link.children) {
    //                 visit(child)
    //             }
    //         } finally {
    //             attributes = originalAttributes.toMutableMap()
    //         }
    mutating func visitLink(_ link: Link) {
        fatalError("TODO: port from Kotlin")
    }

    // from AttributedStringWalker.visitInlineCode
    mutating func visitInlineCode(_ inlineCode: InlineCode) {
        var currentAttributes = attributes
        currentAttributes[NSAttributedString.Key.font] = UIFont.monospacedSystemFont(ofSize: configuration.baseFont.pointSize, weight: UIFont.Weight.regular)
        currentAttributes[NSAttributedString.Key.foregroundColor] = configuration.codeTextColor
        currentAttributes[NSAttributedString.Key.backgroundColor] = configuration.codeBackgroundColor
        attributedString.append(NSAttributedString(string: inlineCode.code, attributes: currentAttributes))
    }

    // from AttributedStringWalker.visitCodeBlock
    // ONENATIVE-REVIEW (confidence: low): not translated — a Kotlin collection-builder call (e.g. `listOf(...)`, `mapOf(...)`) with no Swift equivalent this pass translates. Original Kotlin:
    // if (attributedString.length > 0 && !attributedString.string.hasSuffix("\n\n")) {
    //             attributedString.append(NSAttributedString(string = "\n\n", attributes = attributes))
    //         }
    //         var currentAttributes = attributes
    //         currentAttributes[NSAttributedString.Key.font] = UIFont.monospacedSystemFont(ofSize = configuration.baseFont.pointSize, weight = UIFont.Weight.regular)
    //         currentAttributes[NSAttributedString.Key.foregroundColor] = configuration.codeBlockTextColor
    //         currentAttributes[NSAttributedString.Key.backgroundColor] = configuration.codeBackgroundColor
    //         attributedString.append(NSAttributedString(string = codeBlock.code, attributes = currentAttributes))
    //         attributedString.append(NSAttributedString(string = "\n", attributes = mapOf(NSAttributedString.Key.font to configuration.baseFont)))
    mutating func visitCodeBlock(_ codeBlock: CodeBlock) {
        fatalError("TODO: port from Kotlin")
    }

    // from AttributedStringWalker.visitHeading
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses `try`/`catch`. Original Kotlin:
    // if (attributedString.length > 0 && !attributedString.string.hasSuffix("\n\n")) {
    //             attributedString.append(NSAttributedString(string = "\n\n", attributes = attributes))
    //         }
    //         val originalAttributes = attributes
    //         try {
    //             val level = heading.level
    //             var size = configuration.baseFont.pointSize
    //             var weight = UIFont.Weight.bold
    //             when (level) {
    //                 1 -> {
    //                     size += 6
    //                     weight = UIFont.Weight.heavy
    //                 }
    //                 2 -> {
    //                     size += 4
    //                     weight = UIFont.Weight.bold
    //                 }
    //                 3 -> {
    //                     size += 2
    //                     weight = UIFont.Weight.semibold
    //                 }
    //                 else -> {
    //                 }
    //             }
    //             attributes[NSAttributedString.Key.font] = UIFont.systemFont(ofSize = size, weight = weight)
    //             for (child in heading.children) {
    //                 visit(child)
    //             }
    //         } finally {
    //             attributes = originalAttributes.toMutableMap()
    //         }
    mutating func visitHeading(_ heading: Heading) {
        fatalError("TODO: port from Kotlin")
    }

    // from AttributedStringWalker.visitBlockQuote
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses `try`/`catch`. Original Kotlin:
    // if (attributedString.length > 0) {
    //             attributedString.append(NSAttributedString(string = "\n", attributes = attributes))
    //         }
    //         val originalAttributes = attributes
    //         try {
    //             attributes[NSAttributedString.Key.foregroundColor] = configuration.quoteColor
    //             val paragraphStyle = NSMutableParagraphStyle()
    //             paragraphStyle.firstLineHeadIndent = 10
    //             paragraphStyle.headIndent = 10
    //             attributes[NSAttributedString.Key.paragraphStyle] = paragraphStyle
    //             for (child in blockQuote.children) {
    //                 visit(child)
    //             }
    //         } finally {
    //             attributes = originalAttributes.toMutableMap()
    //         }
    mutating func visitBlockQuote(_ blockQuote: BlockQuote) {
        fatalError("TODO: port from Kotlin")
    }

    // from AttributedStringWalker.visitOrderedList
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses a loop. Original Kotlin:
    // if (attributedString.length > 0 && listStack.isEmpty()) {
    //             attributedString.append(NSAttributedString(string = "\n", attributes = attributes))
    //         }
    //         listStack.add(ListStackTuple(type = AttributedStringWalker.ListType.ordered, index = Int(orderedList.startIndex)))
    //         for (child in orderedList.children) {
    //             visit(child)
    //         }
    //         listStack.removeLast()
    mutating func visitOrderedList(_ orderedList: OrderedList) {
        fatalError("TODO: port from Kotlin")
    }

    // from AttributedStringWalker.visitUnorderedList
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses a loop. Original Kotlin:
    // if (attributedString.length > 0 && listStack.isEmpty()) {
    //             attributedString.append(NSAttributedString(string = "\n", attributes = attributes))
    //         }
    //         listStack.add(ListStackTuple(type = AttributedStringWalker.ListType.unordered, index = 0))
    //         for (child in unorderedList.children) {
    //             visit(child)
    //         }
    //         listStack.removeLast()
    mutating func visitUnorderedList(_ unorderedList: UnorderedList) {
        fatalError("TODO: port from Kotlin")
    }

    // from AttributedStringWalker.visitListItem
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses `try`/`catch`. Original Kotlin:
    // val originalAttributes = attributes
    //         try {
    //             val level = (listStack.count - 1).toFloat()
    //             val indent: CGFloat = 20f
    //             val baseIndent = level * indent
    //             val paragraphStyle = NSMutableParagraphStyle()
    //             paragraphStyle.firstLineHeadIndent = baseIndent
    //             paragraphStyle.headIndent = baseIndent + indent
    //             paragraphStyle.paragraphSpacingBefore = 4
    //             attributes[NSAttributedString.Key.paragraphStyle] = paragraphStyle
    //             var prefix = ""
    //             run {
    //                 val last = listStack.lastOrNull()
    //                 if (last != null) {
    //                     if (last.type == AttributedStringWalker.ListType.ordered) {
    //                         prefix = "${last.index}. "
    //                     } else {
    //                         if (listItem.checkbox == null) {
    //                             prefix = "• "
    //                         }
    //                     }
    //                 }
    //             }
    //             if (attributedString.length > 0) {
    //                 attributedString.append(NSAttributedString(string = "\n", attributes = attributes))
    //             }
    //             attributedString.append(NSAttributedString(string = "${prefix}", attributes = attributes))
    //             run {
    //                 val checkbox = listItem.checkbox
    //                 if (checkbox != null) {
    //                     val text = if (checkbox == ListItem.Checkbox.checked) "☑ " else "☐ "
    //                     attributedString.append(NSAttributedString(string = text, attributes = attributes))
    //                 }
    //             }
    //             for (child in listItem.children) {
    //                 visit(child)
    //             }
    //             if (!listStack.isEmpty()) {
    //                 var last = listStack[listStack.count - 1]
    //                 if (last.type == AttributedStringWalker.ListType.ordered) {
    //                     last.index += 1
    //                     listStack[listStack.count - 1] = last
    //                 }
    //             }
    //         } finally {
    //             attributes = originalAttributes.toMutableMap()
    //         }
    mutating func visitListItem(_ listItem: ListItem) {
        fatalError("TODO: port from Kotlin")
    }

    // from AttributedStringWalker.visitImage
    // ONENATIVE-REVIEW (confidence: low): not translated — the body uses `try`/`catch`. Original Kotlin:
    // val originalAttributes = attributes
    //         try {
    //             attributes[NSAttributedString.Key.foregroundColor] = configuration.linkColor
    //             attributes[NSAttributedString.Key.underlineStyle] = NSUnderlineStyle.single.rawValue
    //             run {
    //                 val source = image.source
    //                 if (source != null) {
    //                     attributes[NSAttributedString.Key.link] = source
    //                 }
    //             }
    //             val altText = if (image.plainText.isEmpty()) "image".localized else image.plainText
    //             attributedString.append(NSAttributedString(string = "[${altText}]", attributes = attributes))
    //         } finally {
    //             attributes = originalAttributes.toMutableMap()
    //         }
    mutating func visitImage(_ image: Image) {
        fatalError("TODO: port from Kotlin")
    }

    // from AttributedStringWalker.visitSoftBreak
    mutating func visitSoftBreak(_ softBreak: SoftBreak) {
        attributedString.append(NSAttributedString(string: " ", attributes: attributes))
    }

    // from AttributedStringWalker.visitLineBreak
    mutating func visitLineBreak(_ lineBreak: LineBreak) {
        attributedString.append(NSAttributedString(string: "\n", attributes: attributes))
    }
}

extension MarkdownParser {
    struct Configuration {
        var baseFont: UIFont = UIFont.systemFont(ofSize: 14)
        var baseColor: UIColor = BKColor.grey.darken4
        var linkColor: UIColor = BKColor.blue.base
        var codeTextColor: UIColor = BKColor.blue.base
        var codeBackgroundColor: UIColor = BKColor.grey.lighten4
        var codeBlockTextColor: UIColor = BKColor.grey.darken4
        var quoteColor: UIColor = BKColor.grey.base
        static let `default` = Configuration()
        static let clear = Configuration(baseFont: UIFont.systemFont(ofSize: 14), baseColor: UIColor.black, linkColor: UIColor.blue, codeTextColor: UIColor.blue, codeBackgroundColor: UIColor.clear, codeBlockTextColor: UIColor.black, quoteColor: UIColor.gray)
    }
}

extension AttributedStringWalker {
    struct ListStackTuple: Hashable {
        var type: ListType
        var index: Int
    }

    enum ListType {
        case ordered
        case unordered
    }
}

