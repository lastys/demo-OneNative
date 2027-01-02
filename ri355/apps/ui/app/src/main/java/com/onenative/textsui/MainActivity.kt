package com.onenative.textsui

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import com.onenative.textsui.ui.theme.TextsUiTheme
import com.onenative.textsui.screens.ContentViewScreen
class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        addOnConfigurationChangedListener { enableEdgeToEdge() }   // the theme can change while the activity is kept
        setContent {
            TextsUiTheme {
                ContentViewScreen() // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
            }
        }
    }
}