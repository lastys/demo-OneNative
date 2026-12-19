package com.onenative.canvasunits

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.layout.size
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.unit.dp

@Composable
fun ComposeCanvasScreen() {
    Canvas(modifier = Modifier.size(width = 200.dp, height = 120.dp)) {
        drawRect(color = Color.Magenta, topLeft = Offset(60f, 60f), size = Size(300f, 180f))
        drawRect(color = Color.Green, topLeft = Offset(0f, size.height - 30f), size = Size(size.width, 30f))
        drawOval(color = Color.Blue, topLeft = Offset(420f, 60f), size = Size(120f, 120f), style = Stroke(width = 4.dp.toPx()))
    }
}
