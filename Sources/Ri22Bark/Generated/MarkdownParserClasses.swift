import Foundation
import UIKit

final class MarkdownParser: Hashable {
    static func == (lhs: MarkdownParser, rhs: MarkdownParser) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var configuration: Configuration
    var baseFont: UIFont!
    static let `default`: Configuration = Configuration()
    static let clear: Configuration = Configuration(baseFont: UIFont.preferredFont(ofSize: 14), baseColor: UIColor.black, linkColor: UIColor.blue, codeTextColor: UIColor.blue, codeBackgroundColor: UIColor.clear, codeBlockTextColor: UIColor.black, quoteColor: UIColor.gray)

    init(configuration: Configuration = Configuration.default) {
        self.configuration = configuration
    }

    init(_ configuration: Configuration) {
        self.configuration = configuration
    }

    // from MarkdownParser.parse
    func parse(_ markdown: String) -> NSAttributedString {
        let document = Document(parsing: markdown)
        var walker = AttributedStringWalker(configuration: configuration)
        walker.visit(document)
        return walker.attributedString
    }
}

