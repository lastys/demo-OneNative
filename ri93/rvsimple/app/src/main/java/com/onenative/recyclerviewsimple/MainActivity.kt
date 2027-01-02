package com.onenative.recyclerviewsimple

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import com.onenative.recyclerviewsimple.ui.theme.RecyclerViewSimpleTheme
import com.onenative.recyclerviewsimple.screens.RecyclerViewSimpleAppRootViewScreen
class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        addOnConfigurationChangedListener { enableEdgeToEdge() }   // the theme can change while the activity is kept
        setContent {
            RecyclerViewSimpleTheme {
                RecyclerViewSimpleAppRootViewScreen() // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
            }
        }
    }
}