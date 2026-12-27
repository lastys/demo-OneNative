// onenative:generated-runtime
package com.onenative.ri261

import com.onenative.ri261.screens.NotificationCenter
import com.onenative.ri261.screens.UIApplication
import com.onenative.ri261.screens.UIResponder
import com.onenative.ri261.screens.NSValue
import com.onenative.ri261.screens.CGRect
import android.content.Intent
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import com.onenative.ri261.ui.theme.Ri261Theme

class MainActivity : ComponentActivity() {
    private var wasStopped = false
    // The screen a launch or a notification tap asks for (`route` extra); routeRequest changes on every request so asking for the same screen twice navigates twice.
    private var route by mutableStateOf<String?>(null)
    private var routeRequest by mutableIntStateOf(0)

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        com.onenative.ri261.support.NotTranslated.context = applicationContext
        enableEdgeToEdge()
        lifecycle.addObserver(androidx.lifecycle.LifecycleEventObserver { _, event ->
            val name = when (event) {
                androidx.lifecycle.Lifecycle.Event.ON_RESUME -> com.onenative.ri261.support.UIApplication.didBecomeActiveNotification
                androidx.lifecycle.Lifecycle.Event.ON_PAUSE -> com.onenative.ri261.support.UIApplication.willResignActiveNotification
                androidx.lifecycle.Lifecycle.Event.ON_STOP -> com.onenative.ri261.support.UIApplication.didEnterBackgroundNotification
                androidx.lifecycle.Lifecycle.Event.ON_START -> if (wasStopped) com.onenative.ri261.support.UIApplication.willEnterForegroundNotification else null
                else -> null
            }
            if (event == androidx.lifecycle.Lifecycle.Event.ON_STOP) wasStopped = true
            if (name != null) com.onenative.ri261.screens.NotificationCenter.default.post(name)
        })
        addOnConfigurationChangedListener { enableEdgeToEdge() }   // the theme can change while the activity is kept
        route = intent.getStringExtra("route")
        setContent {
            Ri261Theme {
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