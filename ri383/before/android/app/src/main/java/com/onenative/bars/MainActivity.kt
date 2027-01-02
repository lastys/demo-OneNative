package com.onenative.bars

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import com.onenative.bars.ui.theme.BarsTheme
import com.onenative.bars.screens.HomeViewScreen
class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        addOnConfigurationChangedListener { enableEdgeToEdge() }   // the theme can change while the activity is kept
        setContent {
            BarsTheme {
                HomeViewScreen() // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
            }
        }
    }
}