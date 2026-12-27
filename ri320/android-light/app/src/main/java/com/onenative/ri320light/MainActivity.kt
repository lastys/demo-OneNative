// onenative:generated-runtime
package com.onenative.ri320light

import android.content.Intent
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import com.onenative.ri320light.ui.theme.Ri320LightTheme

class MainActivity : ComponentActivity() {
    // The screen a launch or a notification tap asks for (`route` extra); routeRequest changes on every request so asking for the same screen twice navigates twice.
    private var route by mutableStateOf<String?>(null)
    private var routeRequest by mutableIntStateOf(0)

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge(androidx.activity.SystemBarStyle.light(android.graphics.Color.TRANSPARENT, android.graphics.Color.TRANSPARENT), androidx.activity.SystemBarStyle.light(android.graphics.Color.argb(0xe6, 0xFF, 0xFF, 0xFF), android.graphics.Color.argb(0x80, 0x1b, 0x1b, 0x1b)))
        addOnConfigurationChangedListener { enableEdgeToEdge(androidx.activity.SystemBarStyle.light(android.graphics.Color.TRANSPARENT, android.graphics.Color.TRANSPARENT), androidx.activity.SystemBarStyle.light(android.graphics.Color.argb(0xe6, 0xFF, 0xFF, 0xFF), android.graphics.Color.argb(0x80, 0x1b, 0x1b, 0x1b))) }   // the theme can change while the activity is kept
        route = intent.getStringExtra("route")
        setContent {
            Ri320LightTheme {
                AppShell(route, routeRequest)
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        route = intent.getStringExtra("route")
        routeRequest++
    }
}