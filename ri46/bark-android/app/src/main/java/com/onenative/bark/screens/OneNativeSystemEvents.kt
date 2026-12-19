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


