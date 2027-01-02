package com.onenative.recyclerviewkotlin

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import com.onenative.recyclerviewkotlin.ui.theme.RecyclerViewKotlinTheme
import com.onenative.recyclerviewkotlin.screens.RecyclerViewKotlinAppRootViewScreen
class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        addOnConfigurationChangedListener { enableEdgeToEdge() }   // the theme can change while the activity is kept
        setContent {
            RecyclerViewKotlinTheme {
                RecyclerViewKotlinAppRootViewScreen() // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
            }
        }
    }
}