package com.onenative.original

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import com.onenative.original.ui.theme.OriginalTheme
import com.onenative.original.screens.RecipesViewScreen
class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        addOnConfigurationChangedListener { enableEdgeToEdge() }   // the theme can change while the activity is kept
        setContent {
            OriginalTheme {
                RecipesViewScreen() // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
            }
        }
    }
}