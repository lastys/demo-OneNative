import SwiftUI

// Compose's styled text in Swift (OneNative, remaining-issues 53).

/// Compose's `AnnotatedString`: the text and the spans over it (by character offset).
struct AnnotatedString: Hashable, ExpressibleByStringLiteral {
    struct Range<Item: Hashable>: Hashable {
        var item: Item
        var start: Int
        var end: Int

        init(_ item: Item, _ start: Int, _ end: Int) {
            self.item = item
            self.start = start
            self.end = end
        }
    }

    var text: String
    var spanStyles: [Range<SpanStyle>]

    init(text: String, spanStyles: [Range<SpanStyle>] = []) {
        self.text = text
        self.spanStyles = spanStyles
    }

    init(_ text: String) {
        self.init(text: text)
    }

    init(stringLiteral value: String) {
        self.init(text: value)
    }

    var length: Int { text.count }

    /// The text with its spans, as SwiftUI shows it.
    var attributed: AttributedString {
        var result = AttributedString(text)
        for span in spanStyles {
            let low = max(0, min(span.start, text.count))
            let high = max(low, min(span.end, text.count))
            if low == high { continue }
            let from = result.index(result.startIndex, offsetByCharacters: low)
            let to = result.index(result.startIndex, offsetByCharacters: high)
            let style = span.item
            var intent: InlinePresentationIntent = []
            if let weight = style.fontWeight, weight == .bold || weight == .semibold || weight == .heavy || weight == .black { intent.insert(.stronglyEmphasized) }
            if style.fontStyle == .Italic { intent.insert(.emphasized) }
            if style.fontFamily?.isMonospace == true { intent.insert(.code) }
            if !intent.isEmpty { result[from..<to].inlinePresentationIntent = intent }
            if style.textDecoration?.underline == true { result[from..<to].underlineStyle = .single }
            if style.textDecoration?.lineThrough == true { result[from..<to].strikethroughStyle = .single }
            if let color = style.color { result[from..<to].foregroundColor = color }
            if let background = style.background { result[from..<to].backgroundColor = background }
        }
        return result
    }
}

/// Kotlin's `IntRange` of a match (`it.range.first`, `it.range.last`, both inclusive), in characters (remaining-issues 55).
struct OneNativeIntRange: Hashable {
    var first: Int
    var last: Int
}

/// A match of Kotlin's `Regex(pattern).findAll(text)`: its range and its text.
struct OneNativeRegexMatch: Hashable {
    var range: OneNativeIntRange
    var value: String
}

/// `Regex(pattern).findAll(text)`, with each match's range in characters (what `AnnotatedString`'s spans count); a pattern that does not compile matches nothing.
func oneNativeRegexMatches(_ pattern: String, in text: String) -> [OneNativeRegexMatch] {
    guard let regex = try? NSRegularExpression(pattern: pattern) else { return [] }
    return regex.matches(in: text, range: NSRange(text.startIndex..., in: text)).compactMap { match in
        guard let range = Range(match.range, in: text), !range.isEmpty else { return nil }
        let first = text.distance(from: text.startIndex, to: range.lowerBound)
        return OneNativeRegexMatch(range: OneNativeIntRange(first: first, last: first + text[range].count - 1), value: String(text[range]))
    }
}

extension Text {
    /// `Text(annotatedString)`.
    init(_ annotated: AnnotatedString) {
        self.init(annotated.attributed)
    }
}
