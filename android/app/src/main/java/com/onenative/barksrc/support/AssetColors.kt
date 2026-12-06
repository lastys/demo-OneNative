// onenative:generated-runtime
package com.onenative.barksrc.support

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
    val background = AssetColor(0xFFF5F5F5, 0xFF000000)
    val background_seconday = AssetColor(0xFFFFFFFF, 0xFF161616)
    val black = AssetColor(0xFF000000, 0xFFFFFFFF)
    val blue_base = AssetColor(0xFF2196F3, 0xFF2196F3)
    val blue_darken1 = AssetColor(0xFF1E88E5, 0xFF42A5F5)
    val blue_darken5 = AssetColor(0xFF222ED8, 0xFF462CE9)
    val command_color = AssetColor(0xFF8250DF, 0xFFD2A8FF)
    val darkText_primary = AssetColor(0xDEFFFFFF, 0xDE000000)
    val darkText_secondary = AssetColor(0x8AFFFFFF, 0x8A000000)
    val flag_color = AssetColor(0xFFCF222E, 0xFFFF7B72)
    val grey_base = AssetColor(0xFF9E9E9E, 0xFF616161)
    val grey_darken1 = AssetColor(0xFF757575, 0xFFBDBDBD)
    val grey_darken2 = AssetColor(0xFF616161, 0xFFE0E0E0)
    val grey_darken3 = AssetColor(0xFF424242, 0xFFEEEEEE)
    val grey_darken4 = AssetColor(0xFF212121, 0xFFF5F5F5)
    val grey_lighten1 = AssetColor(0xFFBDBDBD, 0xFF757575)
    val grey_lighten2 = AssetColor(0xFFD6D6D6, 0xFF5C5C5C)
    val grey_lighten3 = AssetColor(0xFFEEEEEE, 0xFF424242)
    val grey_lighten4 = AssetColor(0xFFF5F5F5, 0xFF212121)
    val grey_lighten5 = AssetColor(0xFFFAFAFA, 0xFF1C1C1C)
    val home_accent_blue = AssetColor(0xFFD6EAFF, 0xFF0F345C)
    val home_accent_orange = AssetColor(0xFFFFEED6, 0xFF5C3C0F)
    val home_accent_teal = AssetColor(0xFFDEF2F6, 0xFF1E444B)
    val home_code_panel = AssetColor(0xFFF1F3F6, 0xFF202226)
    val home_divider = AssetColor(0xFFD9DDE3, 0xFF30333A)
    val home_legacy_border = AssetColor(0xFFD6DAE1, 0xFF35383E)
    val home_legacy_button = AssetColor(0xFFF7F8FA, 0xFF1C1F24)
    val lightBlue_darken3 = AssetColor(0xFF0277BD, 0xFF81D4FA)
    val notification_copy_color = AssetColor(0xFF000000, 0xFFFFFFFF)
    val string_color = AssetColor(0xFF0A3069, 0xFFA5D6FF)
    val white = AssetColor(0xFFFFFFFF, 0xFF000000)

    private val all = mapOf("background" to background, "background_seconday" to background_seconday, "black" to black, "blue_base" to blue_base, "blue_darken1" to blue_darken1, "blue_darken5" to blue_darken5, "command_color" to command_color, "darkText_primary" to darkText_primary, "darkText_secondary" to darkText_secondary, "flag_color" to flag_color, "grey_base" to grey_base, "grey_darken1" to grey_darken1, "grey_darken2" to grey_darken2, "grey_darken3" to grey_darken3, "grey_darken4" to grey_darken4, "grey_lighten1" to grey_lighten1, "grey_lighten2" to grey_lighten2, "grey_lighten3" to grey_lighten3, "grey_lighten4" to grey_lighten4, "grey_lighten5" to grey_lighten5, "home_accent_blue" to home_accent_blue, "home_accent_orange" to home_accent_orange, "home_accent_teal" to home_accent_teal, "home_code_panel" to home_code_panel, "home_divider" to home_divider, "home_legacy_border" to home_legacy_border, "home_legacy_button" to home_legacy_button, "lightBlue_darken3" to lightBlue_darken3, "notification_copy_color" to notification_copy_color, "string_color" to string_color, "white" to white)

    fun named(name: String): AssetColor? = all[name]
}
