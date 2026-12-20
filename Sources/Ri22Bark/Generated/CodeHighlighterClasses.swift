import Foundation
import SwiftUI

enum CodeHighlighter {

    // from CodeHighlighter.highlight
    static func highlight(_ text: String) -> AnnotatedString {
        var result = AnnotatedString(text)
        let quotedRanges = oneNativeRegexMatches("\"[^\"]*\"|'[^']*'", in: text).map { $0.range }
        for it in quotedRanges { result.spanStyles.append(.init(SpanStyle(color: Color("string_color")), it.first, it.last + 1)) }
        for it in oneNativeRegexMatches("^curl", in: text) { result.spanStyles.append(.init(SpanStyle(color: Color("command_color")), it.range.first, it.range.last + 1)) }
        for it in oneNativeRegexMatches("(?<=\\s)-{1,2}[A-Za-z][A-Za-z-]*", in: text) where !quotedRanges.contains(where: { q in q.first <= it.range.last && it.range.first <= q.last }) { result.spanStyles.append(.init(SpanStyle(color: Color("flag_color")), it.range.first, it.range.last + 1)) }
        return result
    }
}

