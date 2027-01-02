package com.onenative.jetchat.screens

import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.unit.sp

enum class InlineStyle {
    Bold,
    Italic,
    Underline,
    Strikethrough,
    LargeFont;

    val spanStyle: SpanStyle
        get() {
            return when (this) {
                InlineStyle.Bold -> SpanStyle(fontWeight = FontWeight.Bold)
                InlineStyle.Italic -> SpanStyle(fontStyle = FontStyle.Italic)
                InlineStyle.Underline -> SpanStyle(textDecoration = TextDecoration.Underline)
                InlineStyle.Strikethrough -> SpanStyle(textDecoration = TextDecoration.LineThrough)
                InlineStyle.LargeFont -> SpanStyle(fontSize = 28.sp)
            }
        }
}

