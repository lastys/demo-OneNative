// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import androidx.compose.foundation.layout.BoxScope
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.safeDrawing
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.layout.layout
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.layout.positionInWindow
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp

/** A rectangle as CoreGraphics' `CGRect` gives it, in dp. */
data class GeometryFrame(val minX: Float, val minY: Float, val width: Float, val height: Float) {
    val midX: Float get() = minX + width / 2
    val midY: Float get() = minY + height / 2
    val maxX: Float get() = minX + width
    val maxY: Float get() = minY + height
    val size: CGSize get() = CGSize(width, height)
}

data class GeometryInsets(val top: Float, val leading: Float, val bottom: Float, val trailing: Float)

/** SwiftUI's `GeometryProxy`, in dp: `frame(in: .local)` is [localFrame], `frame(in: .global)` is [globalFrame], measured from the window's corner. */
class GeometryProxy(val size: CGSize, val globalFrame: GeometryFrame, val safeAreaInsets: GeometryInsets) {
    val localFrame: GeometryFrame get() = GeometryFrame(0f, 0f, size.width, size.height)
}

/** SwiftUI's `GeometryReader`: it takes the space it is offered (10 where there is no limit) and puts its content at the start of the top. */
@Composable
fun OneNativeGeometryReader(modifier: Modifier = Modifier, content: @Composable BoxScope.(GeometryProxy) -> Unit) {
    val density = LocalDensity.current
    val leftToRight = LocalLayoutDirection.current == LayoutDirection.Ltr
    val insets = WindowInsets.safeDrawing
    var corner by remember { mutableStateOf(Offset.Zero) }
    BoxWithConstraints(modifier.fillMaxSize().onGloballyPositioned { corner = it.positionInWindow() }) {
        val width = if (constraints.hasBoundedWidth) maxWidth.value else 10f
        val height = if (constraints.hasBoundedHeight) maxHeight.value else 10f
        val left = insets.getLeft(density, LocalLayoutDirection.current) / density.density
        val right = insets.getRight(density, LocalLayoutDirection.current) / density.density
        val safeArea = GeometryInsets(
            top = insets.getTop(density) / density.density, leading = if (leftToRight) left else right,
            bottom = insets.getBottom(density) / density.density, trailing = if (leftToRight) right else left,
        )
        content(GeometryProxy(CGSize(width, height), GeometryFrame(corner.x / density.density, corner.y / density.density, width, height), safeArea))
    }
}

/** SwiftUI's `.position(x:y:)`: takes the space it is offered and puts the middle of the view at the point. */
fun Modifier.position(x: Number, y: Number): Modifier = layout { measurable, constraints ->
    val placeable = measurable.measure(constraints.copy(minWidth = 0, minHeight = 0))
    layout(if (constraints.hasBoundedWidth) constraints.maxWidth else placeable.width, if (constraints.hasBoundedHeight) constraints.maxHeight else placeable.height) {
        placeable.placeRelative(x.toFloat().dp.roundToPx() - placeable.width / 2, y.toFloat().dp.roundToPx() - placeable.height / 2)
    }
}
