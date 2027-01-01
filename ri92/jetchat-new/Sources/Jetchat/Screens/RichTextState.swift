import SwiftUI

enum InlineStyle {
    case Bold
    case Italic
    case Underline
    case Strikethrough
    case LargeFont

    var spanStyle: SpanStyle {
        switch self {
        case .Bold: return SpanStyle(fontWeight: Font.Weight.bold)
        case .Italic: return SpanStyle(fontStyle: FontStyle.Italic)
        case .Underline: return SpanStyle(textDecoration: TextDecoration.Underline)
        case .Strikethrough: return SpanStyle(textDecoration: TextDecoration.LineThrough)
        case .LargeFont: return SpanStyle(fontSize: 28)
        }
    }
}

