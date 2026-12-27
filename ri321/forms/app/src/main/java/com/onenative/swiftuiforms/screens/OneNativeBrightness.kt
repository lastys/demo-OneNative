// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.graphics.ColorFilter
import androidx.compose.ui.graphics.ColorMatrix
import androidx.compose.ui.graphics.Paint
import androidx.compose.ui.graphics.drawscope.drawIntoCanvas
import androidx.compose.ui.unit.dp

/** SwiftUI's `.brightness(amount)`: -1 is black, 0 is as it was, 1 is white. */
fun Modifier.brightness(amount: Number): Modifier = drawWithContent {
    val more = amount.toFloat() * 255f
    if (more == 0f) {
        drawContent()
    } else {
        val paint = Paint()
        paint.colorFilter = ColorFilter.colorMatrix(ColorMatrix(floatArrayOf(
            1f, 0f, 0f, 0f, more,
            0f, 1f, 0f, 0f, more,
            0f, 0f, 1f, 0f, more,
            0f, 0f, 0f, 1f, 0f,
        )))
        drawIntoCanvas { canvas ->
            canvas.saveLayer(Rect(Offset.Zero, size).inflate(64.dp.toPx()), paint)   // room for a shadow
            drawContent()
            canvas.restore()
        }
    }
}
