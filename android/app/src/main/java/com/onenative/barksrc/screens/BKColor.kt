package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class BKColor {
    enum class grey {
        ;

        companion object {
            val base = AssetColors.named("grey_base")!!
            val darken1 = AssetColors.named("grey_darken1")!!
            val darken2 = AssetColors.named("grey_darken2")!!
            val darken3 = AssetColors.named("grey_darken3")!!
            val darken4 = AssetColors.named("grey_darken4")!!
            val lighten1 = AssetColors.named("grey_lighten1")!!
            val lighten2 = AssetColors.named("grey_lighten2")!!
            val lighten3 = AssetColors.named("grey_lighten3")!!
            val lighten4 = AssetColors.named("grey_lighten4")!!
            val lighten5 = AssetColors.named("grey_lighten5")!!
        }
    }
    enum class blue {
        ;

        companion object {
            val base = AssetColors.named("blue_base")!!
            val darken1 = AssetColors.named("blue_darken1")!!
            val darken5 = AssetColors.named("blue_darken5")!!
        }
    }
    enum class lightBlue {
        ;

        companion object {
            val darken3 = AssetColors.named("lightBlue_darken3")!!
        }
    }
    enum class background {
        ;

        companion object {
            val primary = AssetColors.named("background")!!
            val secondary = AssetColors.named("background_seconday")!!
        }
    }
    enum class home {
        ;

        companion object {
            val legacyButton = AssetColors.named("home_legacy_button")!!
            val legacyBorder = AssetColors.named("home_legacy_border")!!
            val legacyAccentBlue = AssetColors.named("home_accent_blue")!!
            val legacyAccentTeal = AssetColors.named("home_accent_teal")!!
            val legacyAccentOrange = AssetColors.named("home_accent_orange")!!
            val codePanel = AssetColors.named("home_code_panel")!!
            val divider = AssetColors.named("home_divider")!!
        }
    }
    companion object {
        val white = AssetColors.named("white")!!
        val black = AssetColors.named("black")!!
    }
}

