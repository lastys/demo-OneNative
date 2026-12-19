package com.onenative.canvasunits.screens

import androidx.compose.foundation.Canvas
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.drawscope.scale
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.drawText
import androidx.compose.ui.text.rememberTextMeasurer

/** `draw(_:)` of BadgeView (UIKit), as Compose drawing; size the composable like the view's frame. */
@Composable
fun BadgeViewCanvas(modifier: Modifier) {
    val textMeasurer = rememberTextMeasurer()
    var touchPoint by remember { mutableStateOf(Offset(50f, 40f)) }
    Canvas(modifier = modifier.pointerInput(Unit) {
        awaitPointerEventScope {
            while (true) {
                val change = awaitPointerEvent().changes.first()
                if (change.pressed) {
                    touchPoint = change.position / density
                }
            }
        }
    }) {
        scale(scale = density, pivot = Offset.Zero) {
            val size = this.size / density
            drawRect(color = Color.Red, topLeft = Offset(20f, 20f), size = Size(100f, 60f))
            drawRect(color = Color.Green, topLeft = Offset(0f, size.height - 10), size = Size(size.width, 10f))
            drawOval(color = Color.Blue, topLeft = Offset((touchPoint.x - 10).toFloat(), (touchPoint.y - 10).toFloat()), size = Size(20f, 20f))
            drawText(textMeasurer = textMeasurer, text = "Hi", topLeft = Offset(140f, 20f), style = TextStyle(color = Color.Black, fontSize = 40f.toSp()))
        }
    }
}
