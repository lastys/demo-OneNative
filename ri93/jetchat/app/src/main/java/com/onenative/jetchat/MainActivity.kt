package com.onenative.jetchat

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import com.onenative.jetchat.ui.theme.JetchatTheme
import com.onenative.jetchat.screens.JetchatAppViewScreen
class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        addOnConfigurationChangedListener { enableEdgeToEdge() }   // the theme can change while the activity is kept
        setContent {
            JetchatTheme {
                JetchatAppViewScreen() // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
            }
        }
    }
}