package com.onenative.jetlagged.screens

import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.DrawStyle
import androidx.compose.ui.graphics.drawscope.clipPath
import androidx.compose.ui.graphics.drawscope.translate
import androidx.compose.ui.text.TextLayoutResult
import androidx.compose.ui.text.drawText
import androidx.compose.ui.unit.dp

fun DrawScope.drawSleepBar(roundedRectPath: Path, sleepGraphPath: Path, gradientBrush: Brush, roundedCornerStroke: DrawStyle, animationProgress: Float, textResult: TextLayoutResult, cornerRadiusStartPx: Float) {
    this.clipPath(path = roundedRectPath) {
        this.drawPath(path = sleepGraphPath, brush = gradientBrush)
        this.drawPath(path = sleepGraphPath, brush = gradientBrush, style = roundedCornerStroke)
    }
    this.translate(left = -animationProgress * (textResult.size.width + textPadding.dp.toPx())) {
        this.drawText(textLayoutResult = textResult, topLeft = Offset(x = textPadding.dp.toPx(), y = cornerRadiusStartPx))
    }
}

fun SleepType.heightSleepType(): Float {
    return when (this) {
        SleepType.Awake -> 0.0f
        SleepType.REM -> 0.25f
        SleepType.Light -> 0.5f
        SleepType.Deep -> 0.75f
    }
}

val textPadding: Float = 4.0f

