package com.onenative.ri320light.ui.theme

import android.app.Activity
import android.os.Build
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.dynamicDarkColorScheme
import androidx.compose.material3.dynamicLightColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext

private val DarkColorScheme = darkColorScheme(
    background = Color.Black,
    surface = Color.Black,
    primary = Purple80,
    secondary = PurpleGrey80,
    tertiary = Pink80
)

private val LightColorScheme = lightColorScheme(
    background = Color.White,
    surface = Color.White,
    primary = Purple40,
    secondary = PurpleGrey40,
    tertiary = Pink40
)

/**
 * Material You: uses the device's wallpaper-derived dynamic color palette on Android 12+
 * (API 31+), falling back to the static palette above on older versions.
 */
@Composable
fun Ri320LightTheme(
    darkTheme: Boolean = false,   // the Info.plist's UIUserInterfaceStyle
    dynamicColor: Boolean = true,
    ofWindow: Boolean = true,
    content: @Composable () -> Unit
) {
    if (ofWindow && com.onenative.ri320light.support.UIColor.isDark != darkTheme) com.onenative.ri320light.support.UIColor.isDark = darkTheme
    val systemBackground = if (darkTheme) Color.Black else Color.White   // iOS's, not the wallpaper's
    val colorScheme = when {
        dynamicColor && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S -> {
            val context = LocalContext.current
            if (darkTheme) dynamicDarkColorScheme(context) else dynamicLightColorScheme(context)
        }
        darkTheme -> DarkColorScheme
        else -> LightColorScheme
    }

    MaterialTheme(
        colorScheme = colorScheme.copy(background = systemBackground, surface = systemBackground),
        typography = Typography,
        content = { WindowColors(ofWindow, content) }
    )
}

/** The window behind the content has the theme's background, and text its colour; a theme inside another one ([ofWindow] is false) changes the text alone. */
@Composable
private fun WindowColors(ofWindow: Boolean, content: @Composable () -> Unit) {
    val background = MaterialTheme.colorScheme.background
    val view = androidx.compose.ui.platform.LocalView.current
    if (ofWindow && !view.isInEditMode) androidx.compose.runtime.SideEffect {
        (view.context as? android.app.Activity)?.window?.setBackgroundDrawable(android.graphics.drawable.ColorDrawable(background.toArgb()))
    }
    androidx.compose.runtime.CompositionLocalProvider(androidx.compose.material3.LocalContentColor provides MaterialTheme.colorScheme.onBackground, content = content)
}
