// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Outline
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.PathEffect
import androidx.compose.ui.graphics.PathMeasure
import androidx.compose.ui.graphics.Shape
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.StrokeJoin
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.LayoutDirection

/** A `Shape` the app draws itself: [path] is its `path(in:)`, in dp. It is a Compose `Shape` too, for `clip` and `background`. */
interface OwnShape : Shape {
    fun path(rect: CGRect): ShapePath

    override fun createOutline(size: Size, layoutDirection: LayoutDirection, density: Density): Outline = Outline.Generic(drawn(size, density.density))
}

private fun OwnShape.drawn(size: Size, density: Float): Path {
    val drawn = Path()
    for (part in path(CGRect(0f, 0f, size.width / density, size.height / density)).parts) when (part) {
        is ShapePath.Part.Move -> drawn.moveTo(part.to.x * density, part.to.y * density)
        is ShapePath.Part.Line -> drawn.lineTo(part.to.x * density, part.to.y * density)
        is ShapePath.Part.Quad -> drawn.quadraticTo(part.control.x * density, part.control.y * density, part.to.x * density, part.to.y * density)
        is ShapePath.Part.Cubic -> drawn.cubicTo(
            part.control1.x * density, part.control1.y * density, part.control2.x * density, part.control2.y * density, part.to.x * density, part.to.y * density,
        )
        ShapePath.Part.Close -> drawn.close()
    }
    return drawn
}

/** The part of the outline from [from] to [to] of its length, as `.trim(from:to:)`. */
private fun Path.trimmed(from: Float, to: Float): Path {
    if (from <= 0f && to >= 1f) return this
    val part = Path()
    val measure = PathMeasure()
    measure.setPath(this, false)
    measure.getSegment(measure.length * from.coerceIn(0f, 1f), measure.length * to.coerceIn(0f, 1f), part, true)
    return part
}

/** SwiftUI's `shape.fill(...)`. The shape may draw outside the view, as there. */
fun Modifier.fillShape(shape: OwnShape, brush: Brush, from: Float = 0f, to: Float = 1f): Modifier = drawBehind { drawPath(shape.drawn(size, density).trimmed(from, to), brush) }

fun Modifier.fillShape(shape: OwnShape, color: Color, from: Float = 0f, to: Float = 1f): Modifier = fillShape(shape, SolidColor(color), from, to)

/** SwiftUI's `shape.stroke(...)`: the line is centred on the outline. [width] and [dash] are in dp. */
fun Modifier.strokeShape(
    shape: OwnShape, brush: Brush, width: Float = 1f, from: Float = 0f, to: Float = 1f,
    cap: StrokeCap = StrokeCap.Butt, join: StrokeJoin = StrokeJoin.Miter, miter: Float = 10f, dash: List<Float> = emptyList(), dashPhase: Float = 0f,
): Modifier = drawBehind { drawLine(shape, brush, width, from, to, cap, join, miter, dash, dashPhase) }

fun Modifier.strokeShape(
    shape: OwnShape, color: Color, width: Float = 1f, from: Float = 0f, to: Float = 1f,
    cap: StrokeCap = StrokeCap.Butt, join: StrokeJoin = StrokeJoin.Miter, miter: Float = 10f, dash: List<Float> = emptyList(), dashPhase: Float = 0f,
): Modifier = strokeShape(shape, SolidColor(color), width, from, to, cap, join, miter, dash, dashPhase)

/** The same over what the view draws, as `.overlay(shape...)`. */
fun Modifier.fillShapeOver(shape: OwnShape, brush: Brush, from: Float = 0f, to: Float = 1f): Modifier = drawWithContent {
    drawContent()
    drawPath(shape.drawn(size, density).trimmed(from, to), brush)
}

fun Modifier.fillShapeOver(shape: OwnShape, color: Color, from: Float = 0f, to: Float = 1f): Modifier = fillShapeOver(shape, SolidColor(color), from, to)

fun Modifier.strokeShapeOver(
    shape: OwnShape, brush: Brush, width: Float = 1f, from: Float = 0f, to: Float = 1f,
    cap: StrokeCap = StrokeCap.Butt, join: StrokeJoin = StrokeJoin.Miter, miter: Float = 10f, dash: List<Float> = emptyList(), dashPhase: Float = 0f,
): Modifier = drawWithContent {
    drawContent()
    drawLine(shape, brush, width, from, to, cap, join, miter, dash, dashPhase)
}

fun Modifier.strokeShapeOver(
    shape: OwnShape, color: Color, width: Float = 1f, from: Float = 0f, to: Float = 1f,
    cap: StrokeCap = StrokeCap.Butt, join: StrokeJoin = StrokeJoin.Miter, miter: Float = 10f, dash: List<Float> = emptyList(), dashPhase: Float = 0f,
): Modifier = strokeShapeOver(shape, SolidColor(color), width, from, to, cap, join, miter, dash, dashPhase)

private fun DrawScope.drawLine(shape: OwnShape, brush: Brush, width: Float, from: Float, to: Float, cap: StrokeCap, join: StrokeJoin, miter: Float, dash: List<Float>, dashPhase: Float) {
    if (width <= 0f) return   // Compose draws a hairline for a width of 0, SwiftUI nothing
    // a dash pattern with an odd count is repeated, as Core Graphics does
    val lengths = (if (dash.size % 2 == 0) dash else dash + dash).map { it * density }
    val effect = if (lengths.isEmpty()) null else PathEffect.dashPathEffect(lengths.toFloatArray(), dashPhase * density)
    drawPath(shape.drawn(size, density).trimmed(from, to), brush, style = Stroke(width * density, miter, cap, join, effect))
}
