// onenative:generated-runtime
package com.onenative.jetlagged.screens

import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.compose.ui.graphics.Color

/** The colours of iOS's `UIColor`, in the light or the dark theme. */
object IosColors {
    /** Set by the app's theme; what reads a colour while it is drawn is drawn again when this changes. */
    var isDark by mutableStateOf(false)

    private fun of(light: Long, dark: Long): Color = Color(if (isDark) dark else light)

    val systemBackground: Color get() = of(0xFFFFFFFF, 0xFF000000)
    val secondarySystemBackground: Color get() = of(0xFFF2F2F7, 0xFF1C1C1E)
    val tertiarySystemBackground: Color get() = of(0xFFFFFFFF, 0xFF2C2C2E)
    val systemGroupedBackground: Color get() = of(0xFFF2F2F7, 0xFF000000)
    val secondarySystemGroupedBackground: Color get() = of(0xFFFFFFFF, 0xFF1C1C1E)
    val tertiarySystemGroupedBackground: Color get() = of(0xFFF2F2F7, 0xFF2C2C2E)
    val label: Color get() = of(0xFF000000, 0xFFFFFFFF)
    val secondaryLabel: Color get() = of(0x993C3C43, 0x99EBEBF5)
    val tertiaryLabel: Color get() = of(0x4C3C3C43, 0x4CEBEBF5)
    val quaternaryLabel: Color get() = of(0x2E3C3C43, 0x29EBEBF5)
    val placeholderText: Color get() = of(0x4C3C3C43, 0x4CEBEBF5)
    val link: Color get() = of(0xFF007AFF, 0xFF0984FF)
    val separator: Color get() = of(0x4A3C3C43, 0x99545458)
    val opaqueSeparator: Color get() = of(0xFFC6C6C8, 0xFF38383A)
    val systemFill: Color get() = of(0x33787880, 0x5C787880)
    val secondarySystemFill: Color get() = of(0x29787880, 0x52787880)
    val tertiarySystemFill: Color get() = of(0x1F767680, 0x3D767680)
    val quaternarySystemFill: Color get() = of(0x14747480, 0x2E747480)
    val systemRed: Color get() = of(0xFFFF383C, 0xFFFF4245)
    val systemOrange: Color get() = of(0xFFFF8D28, 0xFFFF9230)
    val systemYellow: Color get() = of(0xFFFFCC00, 0xFFFFD600)
    val systemGreen: Color get() = of(0xFF34C759, 0xFF30D158)
    val systemMint: Color get() = of(0xFF00C8B3, 0xFF00DAC3)
    val systemTeal: Color get() = of(0xFF00C3D0, 0xFF00D2E0)
    val systemCyan: Color get() = of(0xFF00C0E8, 0xFF3CD3FE)
    val systemBlue: Color get() = of(0xFF0088FF, 0xFF0091FF)
    val systemIndigo: Color get() = of(0xFF6155F5, 0xFF6D7CFF)
    val systemPurple: Color get() = of(0xFFCB30E0, 0xFFDB34F2)
    val systemPink: Color get() = of(0xFFFF2D55, 0xFFFF375F)
    val systemBrown: Color get() = of(0xFFAC7F5E, 0xFFB78A66)
    val systemGray: Color get() = of(0xFF8E8E93, 0xFF8E8E93)
    val systemGray2: Color get() = of(0xFFAEAEB2, 0xFF636366)
    val systemGray3: Color get() = of(0xFFC7C7CC, 0xFF48484A)
    val systemGray4: Color get() = of(0xFFD1D1D6, 0xFF3A3A3C)
    val systemGray5: Color get() = of(0xFFE5E5EA, 0xFF2C2C2E)
    val systemGray6: Color get() = of(0xFFF2F2F7, 0xFF1C1C1E)
}
