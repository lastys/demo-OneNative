package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

import kotlinx.coroutines.launch
import kotlinx.coroutines.flow.map
/** Apple's `UNAuthorizationStatus` (remaining-issues 26). */
enum class UNAuthorizationStatus { notDetermined, denied, authorized, provisional, ephemeral }

/** Apple's `UIBackgroundFetchResult` (remaining-issues 26). */
enum class UIBackgroundFetchResult { newData, noData, failed }

/** Swift's `AnyHashable`: any value that can key a dictionary (remaining-issues 26). */
typealias AnyHashable = Any

/** A scene's request to open a URL (a link that starts the app) (remaining-issues 26). */
class UIOpenURLContext(val url: android.net.Uri)

/** SwiftUI's `ViewModifier` as a value a project passes around (remaining-issues 26). */
interface ViewModifier

/**
 * SwiftUI's `EnvironmentValues`, the environment a modifier resolves in: the locale of this device. [Diff] is the EnvironmentOverrides package's set of the values that changed (remaining-issues 26).
 */
class EnvironmentValues(val locale: java.util.Locale = java.util.Locale.getDefault()) {
    class Diff(val rawValue: Int) {
        constructor(vararg parts: Diff) : this(parts.fold(0) { all, part -> all or part.rawValue })
        fun isDisjoint(with: Diff): Boolean = rawValue and with.rawValue == 0
        fun contains(member: Diff): Boolean = rawValue and member.rawValue == member.rawValue
        companion object {
            val locale = Diff(1)
            val sizeCategory = Diff(2)
            val colorScheme = Diff(4)
            val layoutDirection = Diff(8)
        }
    }
}

/**
 * EnvironmentOverrides' `.attachEnvironmentOverrides(onChange:)`: tells [onChange] which values of the environment changed, here the configuration's locale, font scale, night mode and layout
 * direction, each time the configuration changes while the content is shown (remaining-issues 26).
 */

// ONENATIVE-REVIEW (confidence: low): not translated — it uses `arrayOfNulls`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// val configuration = androidx.compose.ui.platform.LocalConfiguration.current
// val previous = androidx.compose.runtime.remember { arrayOfNulls<android.content.res.Configuration>(1) }
// androidx.compose.runtime.LaunchedEffect(configuration) {
// val before = previous[0]
// previous[0] = android.content.res.Configuration(configuration)
// if (before != null) {
// var changed = 0
// if (before.locales != configuration.locales) changed = changed or EnvironmentValues.Diff.locale.rawValue
// if (before.fontScale != configuration.fontScale) changed = changed or EnvironmentValues.Diff.sizeCategory.rawValue
// if ((before.uiMode and android.content.res.Configuration.UI_MODE_NIGHT_MASK) != (configuration.uiMode and android.content.res.Configuration.UI_MODE_NIGHT_MASK)) changed = changed or EnvironmentValues.Diff.colorScheme.rawValue
// if (before.layoutDirection != configuration.layoutDirection) changed = changed or EnvironmentValues.Diff.layoutDirection.rawValue
// if (changed != 0) onChange(EnvironmentValues.Diff(changed))
// }
// }
// content()
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `AttachEnvironmentOverrides`, which has no Android counterpart in this project. Original Kotlin as generated:
// @androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
// TODO("Port from Swift: AttachEnvironmentOverrides")
// }
@androidx.compose.runtime.Composable fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
    TODO("Port from Swift: AttachEnvironmentOverrides")
}

class URLQueryItem(val name: String, val value: String?)

/** Foundation's `URLComponents` of a URL: its host and its query items (remaining-issues 26). */
class URLComponents internal constructor(val host: String?, val queryItems: List<URLQueryItem>?)

/** `URLComponents(url:resolvingAgainstBaseURL:)`, Swift's failable init: null for a URL that is not hierarchical (remaining-issues 26). */
fun URLComponents(url: android.net.Uri, resolvingAgainstBaseURL: Boolean = true): URLComponents? {
    if (url.isOpaque) return null
    val items = url.queryParameterNames.flatMap { name -> url.getQueryParameters(name).map { URLQueryItem(name, it) } }
    return URLComponents(url.host, if (url.query == null) null else items)
}

class CGRect(val x: Float, val y: Float, val width: Float, val height: Float)

/** Apple's `NSValue`, for the rectangle a keyboard notification carries (remaining-issues 26). */
class NSValue(val cgRectValue: CGRect)

/** Apple's `UIResponder`: the key of the keyboard's final frame in a notification's `userInfo` (remaining-issues 26). */
object UIResponder {
    const val keyboardFrameEndUserInfoKey = "UIKeyboardFrameEndUserInfoKey"
}

/** Apple's `Notification`: a name, and the values it carries (remaining-issues 26). */
class Notification(val name: String, val userInfo: Map<AnyHashable, Any>? = null)

/**
 * Apple's `NotificationCenter` in process: [publisher] is a flow of the notifications posted under a name; the activity posts the system's own (the keyboard's, from the window insets)
 * (remaining-issues 26).
 */
class NotificationCenter private constructor() {
    private val subjects = java.util.concurrent.ConcurrentHashMap<String, kotlinx.coroutines.flow.MutableSharedFlow<Notification>>()
    private fun subject(name: String) = subjects.getOrPut(name) { kotlinx.coroutines.flow.MutableSharedFlow(extraBufferCapacity = 64) }

    fun publisher(name: String): kotlinx.coroutines.flow.Flow<Notification> = subject(name)

    fun post(name: String, userInfo: Map<AnyHashable, Any>? = null) { subject(name).tryEmit(Notification(name, userInfo)) }

    companion object {
        val default = NotificationCenter()
    }
}

/** Combine's `sink`: collects the flow on the main dispatcher until the returned job is cancelled (`store(in:)` keeps it) (remaining-issues 26). */
fun <T> kotlinx.coroutines.flow.Flow<T>.sink(receiveValue: (T) -> Unit): kotlinx.coroutines.Job =
    kotlinx.coroutines.CoroutineScope(kotlinx.coroutines.Dispatchers.Main).launch { collect { receiveValue(it) } }

/** Apple's `UNAuthorizationOptions`, an option set: `UNAuthorizationOptions(alert, sound)` is `[.alert, .sound]` (remaining-issues 26). */
class UNAuthorizationOptions(val rawValue: Int) {
    constructor(vararg options: UNAuthorizationOptions) : this(options.fold(0) { all, option -> all or option.rawValue })
    companion object {
        val badge = UNAuthorizationOptions(1)
        val sound = UNAuthorizationOptions(2)
        val alert = UNAuthorizationOptions(4)
    }
}

/** Apple's `UNNotificationPresentationOptions`, an option set (remaining-issues 26). */
class UNNotificationPresentationOptions(val rawValue: Int) {
    constructor(vararg options: UNNotificationPresentationOptions) : this(options.fold(0) { all, option -> all or option.rawValue })
    companion object {
        val badge = UNNotificationPresentationOptions(1)
        val sound = UNNotificationPresentationOptions(2)
        val list = UNNotificationPresentationOptions(4)
        val banner = UNNotificationPresentationOptions(8)
    }
}

/** What the user allowed this app to show (remaining-issues 26). */
class UNNotificationSettings(val authorizationStatus: UNAuthorizationStatus)

class UNNotificationContent(val userInfo: Map<AnyHashable, Any> = emptyMap())
class UNNotificationRequest(val content: UNNotificationContent = UNNotificationContent())
class UNNotification(val request: UNNotificationRequest = UNNotificationRequest())
class UNNotificationResponse(val notification: UNNotification = UNNotification())

/** Apple's delegate of the notification center: what to show a notification that arrives with the app open, and what to do when one is opened (remaining-issues 26). */
interface UNUserNotificationCenterDelegate {
    fun userNotificationCenter(center: UNUserNotificationCenter, willPresent: UNNotification, withCompletionHandler: (UNNotificationPresentationOptions) -> Unit) {
        withCompletionHandler(UNNotificationPresentationOptions())
    }
    fun userNotificationCenter(center: UNUserNotificationCenter, didReceive: UNNotificationResponse, withCompletionHandler: () -> Unit) {
        withCompletionHandler()
    }
}

/**
 * Apple's notification center over Android's notification permission (`POST_NOTIFICATIONS`, runtime from Android 13): [notificationSettings] reads it, [requestAuthorization] asks for it
 * through [permissionRequester], which the activity sets (it owns the permission prompt); without one, the answer is whether notifications are enabled (remaining-issues 26).
 */
class UNUserNotificationCenter private constructor() {
    var delegate: UNUserNotificationCenterDelegate? = null

    suspend fun notificationSettings(): UNNotificationSettings {
        val context = OneNativeAppContext.application
        val enabled = androidx.core.app.NotificationManagerCompat.from(context).areNotificationsEnabled()
        val asked = context.getSharedPreferences("onenative.notifications", android.content.Context.MODE_PRIVATE).getBoolean("asked", false)
        return UNNotificationSettings(when {
            enabled -> UNAuthorizationStatus.authorized
            asked || android.os.Build.VERSION.SDK_INT < 33 -> UNAuthorizationStatus.denied
            else -> UNAuthorizationStatus.notDetermined   // POST_NOTIFICATIONS is not asked yet
        })
    }

    suspend fun requestAuthorization(options: UNAuthorizationOptions): Boolean {
        val context = OneNativeAppContext.application
        context.getSharedPreferences("onenative.notifications", android.content.Context.MODE_PRIVATE).edit().putBoolean("asked", true).apply()
        val granted = permissionRequester?.invoke() ?: androidx.core.app.NotificationManagerCompat.from(context).areNotificationsEnabled()
        return granted
    }

    companion object {
        private val shared = UNUserNotificationCenter()

        /** Asks for `POST_NOTIFICATIONS`; the activity sets it (an `ActivityResultContracts.RequestPermission` launcher). */
        var permissionRequester: (suspend () -> Boolean)? = null

        fun current(): UNUserNotificationCenter = shared
    }
}
