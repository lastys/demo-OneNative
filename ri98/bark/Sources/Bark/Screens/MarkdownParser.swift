import Foundation
import Markdown
import UIKit

struct AttributedStringWalker: MarkupWalker {
    let configuration: MarkdownParser.Configuration
    var attributes: [NSAttributedString.Key: Any] = [:]
    var listStack: [ListStackTuple] = []
    var attributedString: NSMutableAttributedString = NSMutableAttributedString()

    // from AttributedStringWalker.visitDocument
    mutating func visitDocument(_ document: Document) {
        for child in document.children {
            visit(child)
        }
    }

    // from AttributedStringWalker.visitParagraph
    mutating func visitParagraph(_ paragraph: Paragraph) {
        if (attributedString.length > 0 && !(paragraph.parent is ListItem) && !attributedString.string.hasSuffix("\n\n")) {
            attributedString.append(NSAttributedString(string: "\n\n", attributes: attributes))
        }
        for child in paragraph.children {
            visit(child)
        }
    }

    // from AttributedStringWalker.visitText
    mutating func visitText(_ text: Text) {
        attributedString.append(NSAttributedString(string: text.string, attributes: attributes))
    }

    // from AttributedStringWalker.visitStrong
    mutating func visitStrong(_ strong: Strong) {
        let originalAttributes = attributes
        defer { attributes = originalAttributes }
        let originalFont = attributes[NSAttributedString.Key.font] as? UIFont ?? configuration.baseFont
        attributes[NSAttributedString.Key.font] = originalFont.bold()
        for child in strong.children {
            visit(child)
        }
    }

    // from AttributedStringWalker.visitEmphasis
    mutating func visitEmphasis(_ emphasis: Emphasis) {
        let originalAttributes = attributes
        defer { attributes = originalAttributes }
        let originalFont = attributes[NSAttributedString.Key.font] as? UIFont ?? configuration.baseFont
        attributes[NSAttributedString.Key.font] = originalFont.italic()
        for child in emphasis.children {
            visit(child)
        }
    }

    // from AttributedStringWalker.visitStrikethrough
    mutating func visitStrikethrough(_ strikethrough: Strikethrough) {
        let originalAttributes = attributes
        defer { attributes = originalAttributes }
        attributes[NSAttributedString.Key.strikethroughStyle] = NSUnderlineStyle.single.rawValue
        for child in strikethrough.children {
            visit(child)
        }
    }

    // from AttributedStringWalker.visitLink
    mutating func visitLink(_ link: Link) {
        let originalAttributes = attributes
        defer { attributes = originalAttributes }
        attributes[NSAttributedString.Key.foregroundColor] = configuration.linkColor
        attributes[NSAttributedString.Key.underlineStyle] = NSUnderlineStyle.single.rawValue
        if let destination = link.destination {
            attributes[NSAttributedString.Key.link] = destination
        }
        for child in link.children {
            visit(child)
        }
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
    mutating func visitCodeBlock(_ codeBlock: CodeBlock) {
        if (attributedString.length > 0 && !attributedString.string.hasSuffix("\n\n")) {
            attributedString.append(NSAttributedString(string: "\n\n", attributes: attributes))
        }
        var currentAttributes = attributes
        currentAttributes[NSAttributedString.Key.font] = UIFont.monospacedSystemFont(ofSize: configuration.baseFont.pointSize, weight: UIFont.Weight.regular)
        currentAttributes[NSAttributedString.Key.foregroundColor] = configuration.codeBlockTextColor
        currentAttributes[NSAttributedString.Key.backgroundColor] = configuration.codeBackgroundColor
        attributedString.append(NSAttributedString(string: codeBlock.code, attributes: currentAttributes))
        attributedString.append(NSAttributedString(string: "\n", attributes: [NSAttributedString.Key.font: configuration.baseFont]))
    }

    // from AttributedStringWalker.visitHeading
    mutating func visitHeading(_ heading: Heading) {
        if (attributedString.length > 0 && !attributedString.string.hasSuffix("\n\n")) {
            attributedString.append(NSAttributedString(string: "\n\n", attributes: attributes))
        }
        let originalAttributes = attributes
        defer { attributes = originalAttributes }
        let level = heading.level
        var size = configuration.baseFont.pointSize
        var weight = UIFont.Weight.bold
        switch level {
        case 1:
            size += 6
            weight = UIFont.Weight.heavy
        case 2:
            size += 4
            weight = UIFont.Weight.bold
        case 3:
            size += 2
            weight = UIFont.Weight.semibold
        default:
            break
        }
        attributes[NSAttributedString.Key.font] = UIFont.systemFont(ofSize: size, weight: weight)
        for child in heading.children {
            visit(child)
        }
    }

    // from AttributedStringWalker.visitBlockQuote
    mutating func visitBlockQuote(_ blockQuote: BlockQuote) {
        if (attributedString.length > 0) {
            attributedString.append(NSAttributedString(string: "\n", attributes: attributes))
        }
        let originalAttributes = attributes
        defer { attributes = originalAttributes }
        attributes[NSAttributedString.Key.foregroundColor] = configuration.quoteColor
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.firstLineHeadIndent = 10
        paragraphStyle.headIndent = 10
        attributes[NSAttributedString.Key.paragraphStyle] = paragraphStyle
        for child in blockQuote.children {
            visit(child)
        }
    }

    // from AttributedStringWalker.visitOrderedList
    mutating func visitOrderedList(_ orderedList: OrderedList) {
        if (attributedString.length > 0 && listStack.isEmpty) {
            attributedString.append(NSAttributedString(string: "\n", attributes: attributes))
        }
        listStack.append(ListStackTuple(type: AttributedStringWalker.ListType.ordered, index: Int(orderedList.startIndex)))
        for child in orderedList.children {
            visit(child)
        }
        listStack.removeLast()
    }

    // from AttributedStringWalker.visitUnorderedList
    mutating func visitUnorderedList(_ unorderedList: UnorderedList) {
        if (attributedString.length > 0 && listStack.isEmpty) {
            attributedString.append(NSAttributedString(string: "\n", attributes: attributes))
        }
        listStack.append(ListStackTuple(type: AttributedStringWalker.ListType.unordered, index: 0))
        for child in unorderedList.children {
            visit(child)
        }
        listStack.removeLast()
    }

    // from AttributedStringWalker.visitListItem
    mutating func visitListItem(_ listItem: ListItem) {
        let originalAttributes = attributes
        defer { attributes = originalAttributes }
        let level = CGFloat(listStack.count - 1)
        let indent: CGFloat = 20
        let baseIndent = level * indent
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.firstLineHeadIndent = baseIndent
        paragraphStyle.headIndent = baseIndent + indent
        paragraphStyle.paragraphSpacingBefore = 4
        attributes[NSAttributedString.Key.paragraphStyle] = paragraphStyle
        var prefix = ""
        if let last = listStack.last {
            if (last.type == AttributedStringWalker.ListType.ordered) {
                prefix = "\(last.index). "
            } else {
                if (listItem.checkbox == nil) {
                    prefix = "• "
                }
            }
        }
        if (attributedString.length > 0) {
            attributedString.append(NSAttributedString(string: "\n", attributes: attributes))
        }
        attributedString.append(NSAttributedString(string: "\(prefix)", attributes: attributes))
        if let checkbox = listItem.checkbox {
            let text = checkbox == ListItem.Checkbox.checked ? "☑ " : "☐ "
            attributedString.append(NSAttributedString(string: text, attributes: attributes))
        }
        for child in listItem.children {
            visit(child)
        }
        if (!listStack.isEmpty) {
            var last = listStack[listStack.count - 1]
            if (last.type == AttributedStringWalker.ListType.ordered) {
                last.index += 1
                listStack[listStack.count - 1] = last
            }
        }
    }

    // from AttributedStringWalker.visitImage
    mutating func visitImage(_ image: Image) {
        let originalAttributes = attributes
        defer { attributes = originalAttributes }
        attributes[NSAttributedString.Key.foregroundColor] = configuration.linkColor
        attributes[NSAttributedString.Key.underlineStyle] = NSUnderlineStyle.single.rawValue
        if let source = image.source {
            attributes[NSAttributedString.Key.link] = source
        }
        let altText = image.plainText.isEmpty ? "image".localized : image.plainText
        attributedString.append(NSAttributedString(string: "[\(altText)]", attributes: attributes))
    }

    // from AttributedStringWalker.visitSoftBreak
    mutating func visitSoftBreak(_ softBreak: SoftBreak) {
        attributedString.append(NSAttributedString(string: " ", attributes: attributes))
    }

    // from AttributedStringWalker.visitLineBreak
    mutating func visitLineBreak(_ lineBreak: LineBreak) {
        attributedString.append(NSAttributedString(string: "\n", attributes: attributes))
    }

    // from AttributedStringWalker.invoke
    static func invoke(configuration: MarkdownParser.Configuration) -> AttributedStringWalker {
        let selfConfiguration: MarkdownParser.Configuration
        var selfAttributes: [NSAttributedString.Key: Any]
        selfConfiguration = configuration
        selfAttributes = [NSAttributedString.Key.font: configuration.baseFont, NSAttributedString.Key.foregroundColor: configuration.baseColor]
        return AttributedStringWalker(configuration: selfConfiguration, attributes: selfAttributes)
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

