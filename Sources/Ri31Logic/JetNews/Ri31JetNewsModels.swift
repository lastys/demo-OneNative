import Foundation

struct InterestSection: Hashable {
    var title: String
    var interests: [String]
}

struct InterestsUiState: Hashable {
    var topics: [InterestSection] = []
    var people: [String] = []
    var publications: [String] = []
    var loading: Bool = false
}

struct Markup: Hashable {
    var type: MarkupType
    var start: Int
    var end: Int
    var href: String? = nil
}

enum MarkupType: Hashable, CaseIterable {
    case link
    case code
    case italic
    case bold
}

struct Metadata: Hashable {
    var author: PostAuthor
    var date: String
    var readTimeMinutes: Int
}

struct Paragraph: Hashable {
    var type: ParagraphType
    var text: String
    var markups: [Markup] = []
}

enum ParagraphType: Hashable, CaseIterable {
    case title
    case caption
    case header
    case subhead
    case text
    case codeBlock
    case quote
    case bullet
}

struct PostAuthor: Hashable {
    var name: String
    var url: String? = nil
}

struct Publication: Hashable {
    var name: String
    var logoUrl: String
}

struct TopicSelection: Hashable {
    var section: String
    var topic: String
}

