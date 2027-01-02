// onenative:generated-runtime
package com.onenative.jetlagged.screens

import android.content.res.Configuration
import androidx.compose.ui.graphics.Color

/** [dark] when the system shows the dark theme, else [light]. */
fun Color.Companion.adaptive(light: Color, dark: Color): Color {
    val mode = OneNativeAppContext.application.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK
    return if (mode == Configuration.UI_MODE_NIGHT_YES) dark else light
}
