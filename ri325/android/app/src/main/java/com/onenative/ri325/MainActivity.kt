// onenative:generated-runtime
package com.onenative.ri325

import android.content.Intent
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import com.onenative.ri325.ui.theme.Ri325Theme

class MainActivity : ComponentActivity() {
    // The screen a launch or a notification tap asks for (`route` extra); routeRequest changes on every request so asking for the same screen twice navigates twice.
    private var route by mutableStateOf<String?>(null)
    private var routeRequest by mutableIntStateOf(0)

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        com.onenative.ri325.screens.OneNativeActivity.attach(this)
        addOnConfigurationChangedListener { enableEdgeToEdge() }   // the theme can change while the activity is kept
        route = intent.getStringExtra("route")
        setContent {
            Ri325Theme {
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