package com.onenative.countriesswiftui

import com.onenative.countriesswiftui.screens.UIOpenURLContext
import com.onenative.countriesswiftui.screens.NotificationCenter
import com.onenative.countriesswiftui.screens.UIApplication
import com.onenative.countriesswiftui.screens.UIResponder
import com.onenative.countriesswiftui.screens.NSValue
import com.onenative.countriesswiftui.screens.CGRect
import com.onenative.countriesswiftui.screens.UNUserNotificationCenter
import com.onenative.countriesswiftui.screens.UNNotificationResponse
import com.onenative.countriesswiftui.screens.UNNotification
import com.onenative.countriesswiftui.screens.UNNotificationRequest
import com.onenative.countriesswiftui.screens.UNNotificationContent
import com.onenative.countriesswiftui.screens.AnyHashable
import kotlinx.coroutines.launch
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import com.onenative.countriesswiftui.ui.theme.CountriesSwiftUITheme
import com.onenative.countriesswiftui.screens.AppDelegate
import com.onenative.countriesswiftui.screens.rootView

// the app delegate adaptor's one instance, for the app's lifetime
private val appDelegate by lazy { AppDelegate() }

class MainActivity : ComponentActivity() {
    private fun openedLink(intent: android.content.Intent?) {
        val uri = intent?.data ?: return
        appDelegate.systemEventsHandler.sceneOpenURLContexts(setOf(UIOpenURLContext(uri)))
    }
    private fun openedNotification(intent: android.content.Intent?) {
        val extras = intent?.extras ?: return
        val payload: Map<AnyHashable, Any> = extras.keySet().mapNotNull { key -> extras.get(key)?.let { key to it } }.toMap()
        if (payload.isEmpty()) return
        val userInfo: Map<AnyHashable, Any> = payload + ("aps" to payload)
        val response = UNNotificationResponse(UNNotification(UNNotificationRequest(UNNotificationContent(userInfo))))
        val center = UNUserNotificationCenter.current()
        center.delegate?.userNotificationCenter(center, didReceive = response, withCompletionHandler = { })
        center.delegate?.let { delegate -> kotlinx.coroutines.MainScope().launch { delegate.userNotificationCenter(center, didReceive = response) } }
    }
    override fun onNewIntent(intent: android.content.Intent) {
        super.onNewIntent(intent)
        openedLink(intent)
        openedNotification(intent)
    }
    private var notificationPermissionResult: ((Boolean) -> Unit)? = null
    private val notificationPermissionLauncher = registerForActivityResult(androidx.activity.result.contract.ActivityResultContracts.RequestPermission()) { granted ->
        notificationPermissionResult?.invoke(granted)
        notificationPermissionResult = null
    }
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        openedLink(intent)
        window.decorView.post { openedNotification(intent) }
        androidx.core.view.ViewCompat.setOnApplyWindowInsetsListener(window.decorView) { view, insets ->
            val keyboard = insets.getInsets(androidx.core.view.WindowInsetsCompat.Type.ime()).bottom / resources.displayMetrics.density
            val shown = insets.isVisible(androidx.core.view.WindowInsetsCompat.Type.ime())
            NotificationCenter.default.post(if (shown) UIApplication.keyboardWillShowNotification else UIApplication.keyboardWillHideNotification,
                userInfo = mapOf(UIResponder.keyboardFrameEndUserInfoKey to NSValue(CGRect(0f, 0f, 0f, keyboard))))
            androidx.core.view.ViewCompat.onApplyWindowInsets(view, insets)
        }
        UNUserNotificationCenter.permissionRequester = {
            if (android.os.Build.VERSION.SDK_INT >= 33) kotlinx.coroutines.suspendCancellableCoroutine<Boolean> { continuation ->
                notificationPermissionResult = { continuation.resumeWith(Result.success(it)) }
                notificationPermissionLauncher.launch(android.Manifest.permission.POST_NOTIFICATIONS)
            } else androidx.core.app.NotificationManagerCompat.from(this).areNotificationsEnabled()
        }
        addOnConfigurationChangedListener { enableEdgeToEdge() }   // the theme can change while the activity is kept
        setContent {
            CountriesSwiftUITheme {
                appDelegate.rootView()
            }
        }
    }
    override fun onResume() {
        super.onResume()
        // from SceneDelegate.sceneDidBecomeActive
        appDelegate.systemEventsHandler.sceneDidBecomeActive()
    }
    override fun onPause() {
        super.onPause()
        // from SceneDelegate.sceneWillResignActive
        appDelegate.systemEventsHandler.sceneWillResignActive()
    }
}