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

    // declined (no iOS form): `String`
    // var text: String
    var spanStyles: [Range<SpanStyle>]

    // declined (no iOS form): `String`
    // init(text: String, spanStyles: [Range<SpanStyle>] = []) {
    // self.text = text
    // self.spanStyles = spanStyles
    // }

    // declined (no iOS form): `String`
    // init(_ text: String) {
    // self.init(text: text)
    // }

    // declined (no iOS form): `String`
    // init(stringLiteral value: String) {
    // self.init(text: value)
    // }

    // declined (no iOS form): `text`
    // var length: Int { text.count }

    /// The text with its spans, as SwiftUI shows it.
    var attributed: AttributedString {
        // declined (no iOS form): `text`
        // var result = AttributedString(text)
        for span in spanStyles {
            // declined (no iOS form): `text`
            // let low = max(0, min(span.start, text.count))
            // declined (no iOS form): `text`
            // let high = max(low, min(span.end, text.count))
            // declined (no iOS form): `high`
            // if low == high { continue }
            // declined (no iOS form): `result`
            // let from = result.index(result.startIndex, offsetByCharacters: low)
            // declined (no iOS form): `result`
            // let to = result.index(result.startIndex, offsetByCharacters: high)
            let style = span.item
            var intent: InlinePresentationIntent = []
            if let weight = style.fontWeight, weight == .bold || weight == .semibold || weight == .heavy || weight == .black { intent.insert(.stronglyEmphasized) }
            if style.fontStyle == .Italic { intent.insert(.emphasized) }
            if style.fontFamily?.isMonospace == true { intent.insert(.code) }
            // declined (no iOS form): `result`
            // if !intent.isEmpty { result[from..<to].inlinePresentationIntent = intent }
            // declined (no iOS form): `result`
            // if style.textDecoration?.underline == true { result[from..<to].underlineStyle = .single }
            // declined (no iOS form): `result`
            // if style.textDecoration?.lineThrough == true { result[from..<to].strikethroughStyle = .single }
            // declined (no iOS form): `result`
            // if let color = style.color { result[from..<to].foregroundColor = color }
            // declined (no iOS form): `result`
            // if let background = style.background { result[from..<to].backgroundColor = background }
        }
        // declined (no iOS form): `result`
        // return result
    }
}

extension Text {
    /// `Text(annotatedString)`.
    init(_ annotated: AnnotatedString) {
        self.init(annotated.attributed)
    }
}
