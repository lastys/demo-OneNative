import Foundation

final class MarkdownParser: Hashable {
    static func == (lhs: MarkdownParser, rhs: MarkdownParser) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var configuration: Configuration

    init(configuration: Configuration = Configuration.default) {
        self.configuration = configuration
    }

    init(_ configuration: Configuration) {
        self.configuration = configuration
    }

    // from MarkdownParser.parse
    // declined (no iOS form): `String`
    // func parse(_ markdown: String) -> NSAttributedString {
    // let document = Document(parsing: markdown)
    // var walker = AttributedStringWalker(configuration: configuration)
    // walker.visit(document)
    // return walker.attributedString
    // }
}

