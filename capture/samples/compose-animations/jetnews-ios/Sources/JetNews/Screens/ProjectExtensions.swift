import Foundation
import RxSwift
import SwiftUI

extension MaterialColorScheme {
    var codeBlockBackground: Color {
        return onSurface.opacity(0.15)
    }
}

extension ParagraphType {
    func getTextAndParagraphStyle() -> ParagraphStyling {
        let typography = MaterialTheme.typography
        var textStyle: MaterialTextStyle = typography.bodyLarge
        var paragraphStyle = ParagraphStyle()
        var trailingPadding: CGFloat = 24
        switch self {
        case ParagraphType.caption:
            textStyle = typography.labelMedium
        case ParagraphType.title:
            textStyle = typography.headlineLarge
        case ParagraphType.subhead:
            textStyle = typography.headlineSmall
            trailingPadding = 16
        case ParagraphType.text:
            textStyle = typography.bodyLarge.copy(lineHeight: 28)
        case ParagraphType.header:
            textStyle = typography.headlineMedium
            trailingPadding = 16
        case ParagraphType.codeBlock:
            textStyle = typography.bodyLarge.copy(
                        fontFamily: FontFamily.Monospace,
                    )
        case ParagraphType.quote:
            textStyle = typography.bodyLarge
        case ParagraphType.bullet:
            paragraphStyle = ParagraphStyle(textIndent: TextIndent(firstLine: 8))
        }
        return ParagraphStyling(textStyle: textStyle, paragraphStyle: paragraphStyle, trailingPadding: trailingPadding)
    }
}

extension Markup {
    func toAnnotatedStringItem(_ typography: Typography, _ codeBlockBackground: Color) -> AnnotatedString.Range<SpanStyle> {
        switch self.type {
        case MarkupType.italic:
            return AnnotatedString.Range(
                        typography.bodyLarge.copy(fontStyle: FontStyle.Italic).toSpanStyle(),
                        start,
                        end,
                    )
        case MarkupType.link:
            return AnnotatedString.Range(
                        typography.bodyLarge.copy(textDecoration: TextDecoration.Underline).toSpanStyle(),
                        start,
                        end,
                    )
        case MarkupType.bold:
            return AnnotatedString.Range(
                        typography.bodyLarge.copy(fontWeight: Font.Weight.bold).toSpanStyle(),
                        start,
                        end,
                    )
        case MarkupType.code:
            return AnnotatedString.Range(
                        typography.bodyLarge
                            .copy(fontFamily: FontFamily.Monospace, background: codeBlockBackground).toSpanStyle(),
                        start,
                        end,
                    )
        }
    }
}

extension LazyListState {
    var isScrolled: Bool {
        return (firstVisibleItemIndex > 0 || firstVisibleItemScrollOffset > 0)
    }
}
