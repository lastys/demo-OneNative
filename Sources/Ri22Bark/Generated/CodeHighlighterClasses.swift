import Foundation

enum CodeHighlighter {

    // from CodeHighlighter.highlight
    // ONENATIVE-REVIEW (confidence: low): not translated — the expression uses a local declaration (this isn't a single expression). Original Kotlin:
    // buildAnnotatedString {
    //         append(text)
    //         val quotedRanges = Regex("\"[^\"]*\"|'[^']*'").findAll(text).map { it.range }.toList()
    //         quotedRanges.forEach { addStyle(SpanStyle(color = AssetColors.named("string_color")!!.resolve()), it.first, it.last + 1) }
    //         Regex("^curl").findAll(text).forEach { addStyle(SpanStyle(color = AssetColors.named("command_color")!!.resolve()), it.range.first, it.range.last + 1) }
    //         Regex("(?<=\\s)-{1,2}[A-Za-z][A-Za-z-]*").findAll(text).filter { m -> quotedRanges.none { q -> q.first <= m.range.last && m.range.first <= q.last } }.forEach { addStyle(SpanStyle(color = AssetColors.named("flag_color")!!.resolve()), it.range.first, it.range.last + 1) }
    //     }
    static func highlight(_ text: String) -> String {
        fatalError("TODO: port from Kotlin")
    }
}

