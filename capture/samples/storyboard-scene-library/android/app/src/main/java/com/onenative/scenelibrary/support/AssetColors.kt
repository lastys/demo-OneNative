// onenative:generated-runtime
package com.onenative.scenelibrary.support

import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color

/** A color-set of the iOS asset catalog: a light value and an optional dark one. */
class AssetColor(private val light: Long, private val dark: Long? = null) : UIColor(light) {
    /** A UIColor reads the appearance at the moment it is used, as an iOS dynamic color does. */
    override val argb: Long get() = if (dark != null && (android.content.res.Resources.getSystem().configuration.uiMode and android.content.res.Configuration.UI_MODE_NIGHT_MASK) == android.content.res.Configuration.UI_MODE_NIGHT_YES) dark else light
    @Composable fun resolve(): Color = Color(if (dark != null && isSystemInDarkTheme()) dark else light)
}

object AssetColors {

    private val all = emptyMap<String, AssetColor>()

    fun named(name: String): AssetColor? = all[name]
}
