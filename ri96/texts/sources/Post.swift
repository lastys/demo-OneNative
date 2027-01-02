import Foundation

struct Post {
    var text: String
    var author: String?

    var length: Int { text.count }
    var units: Int { text.utf16.count }
    var isLong: Bool { text.count > 10 }
    var authorLength: Int { author?.count ?? 0 }
    var teaser: String { text.count > 2 ? String(text.prefix(2)) + "..." : text }
    var ending: String { String(text.suffix(2)) }
    var rest: String { String(text.dropFirst()) }
    var cut: String { String(text.dropLast(2)) }
    var words: [Int] { text.split(separator: " ").map { $0.count } }
    var longest: Int { text.components(separatedBy: " ").map { $0.count }.max() ?? 0 }
    var afterTwo: String {
        guard text.count >= 2 else { return "" }
        let at = text.index(text.startIndex, offsetBy: 2)
        return String(text[at...])
    }
    var allButOne: String {
        guard !text.isEmpty else { return "" }
        let at = text.index(text.startIndex, offsetBy: text.count - 1)
        return String(text[..<at])
    }
    var third: String {
        guard let at = text.index(text.startIndex, offsetBy: 3, limitedBy: text.endIndex) else { return "none" }
        return String(text[..<at])
    }
    var initials: String {
        text.split(separator: " ").map { String($0.prefix(1)) }.joined()
    }
}
