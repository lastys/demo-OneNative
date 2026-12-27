// onenative:generated-runtime
package com.onenative.ri256

import android.content.Intent
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import com.onenative.ri256.ui.theme.Ri256Theme

class MainActivity : ComponentActivity() {
    // The screen a launch or a notification tap asks for (`route` extra); routeRequest changes on every request so asking for the same screen twice navigates twice.
    private var route by mutableStateOf<String?>(null)
    private var routeRequest by mutableIntStateOf(0)

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        com.onenative.ri256.support.NotTranslated.context = applicationContext
        enableEdgeToEdge()
        addOnConfigurationChangedListener { enableEdgeToEdge() }   // the theme can change while the activity is kept
        route = intent.getStringExtra("route")
        setContent {
            Ri256Theme {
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