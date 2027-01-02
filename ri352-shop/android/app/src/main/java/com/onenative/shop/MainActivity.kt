package com.onenative.shop

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import com.onenative.shop.ui.theme.ShopTheme
import com.onenative.shop.screens.ContentViewScreen
class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        addOnConfigurationChangedListener { enableEdgeToEdge() }   // the theme can change while the activity is kept
        setContent {
            ShopTheme {
                ContentViewScreen() // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
            }
        }
    }
}