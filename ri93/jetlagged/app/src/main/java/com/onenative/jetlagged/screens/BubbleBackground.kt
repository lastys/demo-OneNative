package com.onenative.jetlagged.screens

import androidx.compose.animation.core.EaseInOut
import androidx.compose.animation.core.Easing
import androidx.compose.ui.geometry.Offset

data class BackgroundBubbleData(val startPosition: Offset = Offset.Zero, val endPosition: Offset = Offset.Zero, val durationMillis: Long = 2000, val easingFunction: Easing = EaseInOut, val radius: Float = 0.0f)

