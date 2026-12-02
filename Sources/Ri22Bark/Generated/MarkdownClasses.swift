import Foundation

final class BlockQuote: Hashable {
    static func == (lhs: BlockQuote, rhs: BlockQuote) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }
}

final class CodeBlock: Hashable {
    static func == (lhs: CodeBlock, rhs: CodeBlock) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }

    // from CodeBlock.code
    // ONENATIVE-REVIEW (confidence: low): not translated — the expression uses a `when` expression. Original Kotlin:
    // when (node) { is CmFencedCodeBlock -> node.literal; is CmIndentedCodeBlock -> node.literal; else -> "" }
    var code: String {
        fatalError("TODO: port from Kotlin")
    }
}

final class Document: Hashable {
    static func == (lhs: Document, rhs: Document) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }
}

final class Emphasis: Hashable {
    static func == (lhs: Emphasis, rhs: Emphasis) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }
}

final class Heading: Hashable {
    static func == (lhs: Heading, rhs: Heading) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }

    // from Heading.level
    var level: Int {
        (node as! CmHeading).level
    }
}

final class Image: Hashable {
    static func == (lhs: Image, rhs: Image) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }

    // from Image.source
    var source: String? {
        (node as! CmImage).destination
    }
}

final class InlineCode: Hashable {
    static func == (lhs: InlineCode, rhs: InlineCode) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }

    // from InlineCode.code
    var code: String {
        (node as! CmCode).literal
    }
}

final class LineBreak: Hashable {
    static func == (lhs: LineBreak, rhs: LineBreak) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }
}

final class Link: Hashable {
    static func == (lhs: Link, rhs: Link) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }

    // from Link.destination
    var destination: String? {
        (node as! CmLink).destination
    }
}

final class ListItem: Hashable {
    static func == (lhs: ListItem, rhs: ListItem) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }

    // from ListItem.checkbox
    // ONENATIVE-REVIEW (confidence: low): not translated — the expression uses an `if` expression. Original Kotlin:
    // (node.firstChild?.firstChild as? TaskListItemMarker)?.let { if (it.isChecked) Checkbox.checked else Checkbox.unchecked }
    var checkbox: Checkbox? {
        fatalError("TODO: port from Kotlin")
    }
}

final class OrderedList: Hashable {
    static func == (lhs: OrderedList, rhs: OrderedList) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }

    // from OrderedList.startIndex
    var startIndex: Int {
        (node as! CmOrderedList).startNumber
    }
}

final class Paragraph: Hashable {
    static func == (lhs: Paragraph, rhs: Paragraph) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }
}

final class SoftBreak: Hashable {
    static func == (lhs: SoftBreak, rhs: SoftBreak) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }
}

final class Strikethrough: Hashable {
    static func == (lhs: Strikethrough, rhs: Strikethrough) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }
}

final class Strong: Hashable {
    static func == (lhs: Strong, rhs: Strong) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }
}

final class Text: Hashable {
    static func == (lhs: Text, rhs: Text) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }

    // from Text.string
    var string: String {
        (node as! CmText).literal
    }
}

final class UnorderedList: Hashable {
    static func == (lhs: UnorderedList, rhs: UnorderedList) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }


    init(node: Node) {
    }

    init(_ node: Node) {
    }
}

