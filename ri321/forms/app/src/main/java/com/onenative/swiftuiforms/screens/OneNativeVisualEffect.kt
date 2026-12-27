// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import androidx.compose.foundation.layout.Box
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.layout.onGloballyPositioned
import androidx.compose.ui.layout.positionInWindow
import androidx.compose.ui.platform.LocalDensity

/** SwiftUI's `.visualEffect { content, proxy in … }`: the look of a view that reads its own size and place. */
@Composable
fun OneNativeVisualEffect(content: @Composable (GeometryProxy) -> Unit) {
    val density = LocalDensity.current.density
    var frame by remember { mutableStateOf(GeometryFrame(0f, 0f, 0f, 0f)) }
    Box(Modifier.onGloballyPositioned { frame = it.positionInWindow().let { at -> GeometryFrame(at.x / density, at.y / density, it.size.width / density, it.size.height / density) } }) {
        content(GeometryProxy(frame.size, frame, GeometryInsets(0f, 0f, 0f, 0f)))
    }
}
