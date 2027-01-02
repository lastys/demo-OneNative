// onenative:generated-runtime
package com.onenative.jetlagged.screens

import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.painter.ColorPainter
import androidx.compose.ui.graphics.painter.Painter
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource

/** The app's image with this [name]; nothing when there is none. */
@Composable
fun namedPainter(name: String): Painter {
    val context = LocalContext.current
    val id = context.resources.getIdentifier(name.lowercase().replace(Regex("[^a-z0-9_]"), "_"), "drawable", context.packageName)
    return if (id == 0) ColorPainter(Color.Transparent) else painterResource(id)
}
