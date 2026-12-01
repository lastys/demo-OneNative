package com.onenative.fcd10in.screens

import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.sp

val Color.Companion.paper: Color get() = Color(0xFFF7F1E6)
val Color.Companion.surfaceCard: Color get() = Color(0xFFFFFFFF)
val Color.Companion.surfaceSunken: Color get() = Color(0xFFEEE6D6)
val Color.Companion.hairline: Color get() = Color(0xFFE8DECB)
val Color.Companion.inkPrimary: Color get() = Color(0xFF221E1A)
val Color.Companion.inkSoft: Color get() = Color(0xFF746A5C)
val Color.Companion.inkFaint: Color get() = Color(0xFFBFB3A0)
val Color.Companion.accentSoft: Color get() = Color(0xFFF3E0D3)
val Color.Companion.successGreen: Color get() = Color(0xFF3F6B46)
val Color.Companion.dangerRed: Color get() = Color(0xFF9C3B2E)
fun TextStyle.Companion.display(size: Float, weight: FontWeight = FontWeight.SemiBold): TextStyle =
    TextStyle(fontSize = size.sp, fontWeight = weight, fontFamily = FontFamily.Serif)
