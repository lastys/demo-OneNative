package com.onenative.jetnews.screens

import androidx.compose.foundation.lazy.LazyListState
import androidx.compose.material3.ColorScheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Typography
import androidx.compose.runtime.Composable
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.ParagraphStyle
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.text.style.TextIndent
import androidx.compose.ui.unit.sp
import androidx.compose.ui.graphics.Color
val ColorScheme.codeBlockBackground: Color
    get() = onSurface.opacity(0.15)

@Composable
fun ParagraphType.getTextAndParagraphStyle(): ParagraphStyling {
    val typography = MaterialTheme.typography
            var textStyle: TextStyle = typography.bodyLarge
            var paragraphStyle = ParagraphStyle()
            var trailingPadding: Float = 24.0f
    when (this) {
        ParagraphType.caption -> {
            textStyle = typography.labelMedium
        }
        ParagraphType.title -> {
            textStyle = typography.headlineLarge
        }
        ParagraphType.subhead -> {
            textStyle = typography.headlineSmall
            trailingPadding = 16f
        }
        ParagraphType.text -> {
            textStyle = typography.bodyLarge.copy(lineHeight = 28.sp)
        }
        ParagraphType.header -> {
            textStyle = typography.headlineMedium
            trailingPadding = 16f
        }
        ParagraphType.codeBlock -> {
            textStyle = typography.bodyLarge.copy(
            fontFamily = FontFamily.Monospace
            )
        }
        ParagraphType.quote -> {
            textStyle = typography.bodyLarge
        }
        ParagraphType.bullet -> {
            paragraphStyle = ParagraphStyle(textIndent = TextIndent(firstLine = 8.sp))
        }
    }
            return ParagraphStyling(textStyle = textStyle, paragraphStyle = paragraphStyle, trailingPadding = trailingPadding)
}

fun Markup.toAnnotatedStringItem(typography: Typography, codeBlockBackground: Color): AnnotatedString.Range<SpanStyle> {
    return when (this.type) {
        MarkupType.italic -> {
            AnnotatedString.Range(
            typography.bodyLarge.copy(fontStyle = FontStyle.Italic).toSpanStyle(),
            start,
            end
            )
        }
        MarkupType.link -> {
            AnnotatedString.Range(
            typography.bodyLarge.copy(textDecoration = TextDecoration.Underline).toSpanStyle(),
            start,
            end
            )
        }
        MarkupType.bold -> {
            AnnotatedString.Range(
            typography.bodyLarge.copy(fontWeight = FontWeight.Bold).toSpanStyle(),
            start,
            end
            )
        }
        MarkupType.code -> {
            AnnotatedString.Range(
            typography.bodyLarge
            .copy(fontFamily = FontFamily.Monospace, background = codeBlockBackground).toSpanStyle(),
            start,
            end
            )
        }
    }
}

val LazyListState.isScrolled: Boolean
    get() = (firstVisibleItemIndex > 0 || firstVisibleItemScrollOffset > 0)

