// onenative:generated-runtime
package com.onenative.bark

import com.onenative.bark.screens.UNUserNotificationCenter
import android.content.Intent
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import com.onenative.bark.ui.theme.BarkTheme

class MainActivity : ComponentActivity() {
    private var notificationPermissionResult: ((Boolean) -> Unit)? = null
    private val notificationPermissionLauncher = registerForActivityResult(androidx.activity.result.contract.ActivityResultContracts.RequestPermission()) { granted ->
        notificationPermissionResult?.invoke(granted)
        notificationPermissionResult = null
    }
    // The screen a launch or a notification tap asks for (`route` extra); routeRequest changes on every request so asking for the same screen twice navigates twice.
    private var route by mutableStateOf<String?>(null)
    private var routeRequest by mutableIntStateOf(0)

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        UNUserNotificationCenter.permissionRequester = {
            if (android.os.Build.VERSION.SDK_INT >= 33) kotlinx.coroutines.suspendCancellableCoroutine<Boolean> { continuation ->
                notificationPermissionResult = { continuation.resumeWith(Result.success(it)) }
                notificationPermissionLauncher.launch(android.Manifest.permission.POST_NOTIFICATIONS)
            } else androidx.core.app.NotificationManagerCompat.from(this).areNotificationsEnabled()
        }
        com.onenative.bark.screens.CodeScanner.attach(this)
        com.onenative.bark.screens.DocumentPicker.attach(this)
        route = intent.getStringExtra("route")
        setContent {
            BarkTheme {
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