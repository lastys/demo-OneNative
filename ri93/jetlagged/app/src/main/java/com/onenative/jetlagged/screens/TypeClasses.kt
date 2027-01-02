package com.onenative.jetlagged.screens

import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.sp

val SmallHeadingStyle: TextStyle by lazy { TextStyle(fontSize = 16.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 0.5.sp, fontFamily = fontFamily) }
val TitleBarStyle: TextStyle by lazy { TextStyle(fontSize = 22.sp, fontWeight = FontWeight.Bold, letterSpacing = 0.5.sp, fontFamily = fontFamily) }
val TitleStyle: TextStyle by lazy { TextStyle(fontSize = 36.sp, fontWeight = FontWeight.Medium, letterSpacing = 0.5.sp, fontFamily = fontFamily) }
val HeadingStyle: TextStyle by lazy { TextStyle(fontSize = 24.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 0.5.sp, fontFamily = fontFamily) }
val fontFamily: FontFamily = FontFamily.Default
val LegendHeadingStyle: TextStyle = TextStyle(fontSize = 10.sp, fontWeight = FontWeight.SemiBold, letterSpacing = 0.5.sp, fontFamily = fontFamily)

