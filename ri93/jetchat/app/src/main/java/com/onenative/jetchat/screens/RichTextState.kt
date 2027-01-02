package com.onenative.jetchat.screens

import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.text.style.TextDecoration

enum class InlineStyle {
    Bold,
    Italic,
    Underline,
    Strikethrough,
    LargeFont;

    val spanStyle: SpanStyle
        get() {
            return when (this) {
                InlineStyle.Bold -> SpanStyle(fontWeight = Font.Weight.bold)
                InlineStyle.Italic -> SpanStyle(fontStyle = FontStyle.Italic)
                InlineStyle.Underline -> SpanStyle(textDecoration = TextDecoration.Underline)
                InlineStyle.Strikethrough -> SpanStyle(textDecoration = TextDecoration.LineThrough)
                InlineStyle.LargeFont -> SpanStyle(fontSize = 28)
            }
        }
}

