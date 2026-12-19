import Foundation

enum Sections {
    case Topics
    case People
    case Publications

    var titleResId: String {
        switch self {
        case .Topics: return "interests_section_topics"
        case .People: return "interests_section_people"
        case .Publications: return "interests_section_publications"
        }
    }
}

