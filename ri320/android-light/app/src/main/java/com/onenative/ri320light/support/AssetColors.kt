// onenative:generated-runtime
package com.onenative.ri320light.support

import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color

/** A color-set of the iOS asset catalog: a light value and an optional dark one. */
class AssetColor(private val light: Long, private val dark: Long? = null) : UIColor(light) {
    /** A UIColor reads the appearance at the moment it is used, as an iOS dynamic color does. */
    override val argb: Long get() = if (dark != null && UIColor.isDark) dark else light
    @Composable fun resolve(): Color = Color(argb)
}

object AssetColors {

    private val all = emptyMap<String, AssetColor>()

    fun named(name: String): AssetColor? = all[name]
}
