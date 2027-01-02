// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

import kotlinx.coroutines.flow.map
import kotlinx.coroutines.launch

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
@androidx.compose.runtime.Composable
fun AttachEnvironmentOverrides(onChange: (EnvironmentValues.Diff) -> Unit = {}, content: @androidx.compose.runtime.Composable () -> Unit) {
    val configuration = androidx.compose.ui.platform.LocalConfiguration.current
    val previous = androidx.compose.runtime.remember { arrayOfNulls<android.content.res.Configuration>(1) }
    androidx.compose.runtime.LaunchedEffect(configuration) {
        val before = previous[0]
        previous[0] = android.content.res.Configuration(configuration)
        if (before != null) {
            var changed = 0
            if (before.locales != configuration.locales) changed = changed or EnvironmentValues.Diff.locale.rawValue
            if (before.fontScale != configuration.fontScale) changed = changed or EnvironmentValues.Diff.sizeCategory.rawValue
            if ((before.uiMode and android.content.res.Configuration.UI_MODE_NIGHT_MASK) != (configuration.uiMode and android.content.res.Configuration.UI_MODE_NIGHT_MASK)) changed = changed or EnvironmentValues.Diff.colorScheme.rawValue
            if (before.layoutDirection != configuration.layoutDirection) changed = changed or EnvironmentValues.Diff.layoutDirection.rawValue
            if (changed != 0) onChange(EnvironmentValues.Diff(changed))
        }
    }
    content()
}

class URLQueryItem(val name: String, val value: String?)

/** Foundation's `URLComponents`: the parts of a URL and its query items (remaining-issues 26, 218), which are changed one by one and make its `url` (remaining-issues 128). */
class URLComponents internal constructor(base: android.net.Uri?, var queryItems: List<URLQueryItem>?) {
    constructor() : this(null, null)

    var scheme: String? = base?.scheme
    var host: String? = base?.host
    var port: Int? = base?.port?.takeIf { it >= 0 }
    var fragment: String? = base?.fragment
    private val userInfo = base?.encodedUserInfo
    private var encodedPath = base?.encodedPath ?: ""
    var path: String
        get() = android.net.Uri.decode(encodedPath)
        set(value) { encodedPath = android.net.Uri.encode(value, "/!$&'()*+,;=:@") }

    /** Swift's `queryItems?.append(item)`. */
    fun appendQueryItem(item: URLQueryItem) {
        queryItems = queryItems?.plus(item)
    }

    /** Null when the parts make no URL: a host followed by a path that does not begin with `/`. */
    val url: android.net.Uri?
        get() {
            val authority = host?.let { (if (userInfo == null) "" else "$userInfo@") + it + (if (port == null) "" else ":$port") }
            if (authority != null && encodedPath.isNotEmpty() && !encodedPath.startsWith("/")) return null
            val query = queryItems?.joinToString("&") { item -> encoded(item.name) + (item.value?.let { "=" + encoded(it) } ?: "") }
            return android.net.Uri.Builder().scheme(scheme).encodedAuthority(authority).encodedPath(encodedPath).encodedQuery(query).fragment(fragment).build()
        }

    private fun encoded(text: String): String = android.net.Uri.encode(text, "!$'()*+,;:@/?")   // what Swift leaves as it is in an item
}

/** `URLComponents(url:resolvingAgainstBaseURL:)`, Swift's failable init: null for a URL that is not hierarchical (remaining-issues 26). */
fun URLComponents(url: android.net.Uri, resolvingAgainstBaseURL: Boolean = true): URLComponents? {
    if (url.isOpaque) return null
    val items = url.encodedQuery?.split("&")?.map { item ->
        URLQueryItem(android.net.Uri.decode(item.substringBefore("=")), if ("=" in item) android.net.Uri.decode(item.substringAfter("=")) else null)
    }
    return URLComponents(url, items)
}

/** `URLComponents(string:)` (remaining-issues 218): null for text that is not a hierarchical URL. */
fun URLComponents(string: String): URLComponents? = URLComponents(url = android.net.Uri.parse(string))

class CGRect(val x: Float, val y: Float, val width: Float, val height: Float)

/** Apple's `NSValue`, for the rectangle a keyboard notification carries (remaining-issues 26). */
class NSValue(val cgRectValue: CGRect)

/** Apple's `UIResponder`: the key of the keyboard's final frame in a notification's `userInfo` (remaining-issues 26). */
object UIResponder {
    const val keyboardFrameEndUserInfoKey = "UIKeyboardFrameEndUserInfoKey"
}

/** Apple's `Notification`: a name, and the values it carries (remaining-issues 26). */
class Notification(val name: String, val userInfo: Map<AnyHashable, Any>? = null, val `object`: Any? = null)

/**
 * Apple's `NotificationCenter` in process: [publisher] is a flow of the notifications posted under a name; the activity posts the system's own (the keyboard's, from the window insets)
 * (remaining-issues 26).
 */
class NotificationCenter private constructor() {
    private val subjects = java.util.concurrent.ConcurrentHashMap<String, kotlinx.coroutines.flow.MutableSharedFlow<Notification>>()
    private fun subject(name: String) = subjects.getOrPut(name) { kotlinx.coroutines.flow.MutableSharedFlow(extraBufferCapacity = 64) }

    fun publisher(name: String): kotlinx.coroutines.flow.Flow<Notification> = subject(name)

    fun post(name: String, `object`: Any? = null, userInfo: Map<out AnyHashable, Any>? = null) {
        @Suppress("UNCHECKED_CAST") val notification = Notification(name, userInfo as Map<AnyHashable, Any>?, `object`)   // read only: a map keyed by `String` serves
        subject(name).tryEmit(notification)
        for (observer in observers) if ((observer.name == null || observer.name == name) && (observer.sender == null || observer.sender === `object`)) observer.action(notification)
    }

    private class Observer(val owner: Any, val name: String?, val sender: Any?, val action: (Notification) -> Unit)
    private val observers = java.util.concurrent.CopyOnWriteArrayList<Observer>()

    /** `addObserver(_:selector:name:object:)`: calls [selector] on each post of [name] (of any name when null) by `object` (by anyone when null), on the poster's thread, until [removeObserver] (remaining-issues 109). */
    fun addObserver(observer: Any, selector: (Notification) -> Unit, name: String?, `object`: Any? = null) { observers.add(Observer(observer, name, `object`, selector)) }

    fun addObserver(observer: Any, selector: () -> Unit, name: String?, `object`: Any? = null) { observers.add(Observer(observer, name, `object`) { selector() }) }

    /** `addObserver(forName:object:queue:using:)`: the observer it returns is what [removeObserver] takes (remaining-issues 232). */
    fun addObserver(forName: String?, `object`: Any? = null, using: (Notification) -> Unit): Any = Any().also { observers.add(Observer(it, forName, `object`, using)) }

    fun removeObserver(observer: Any, name: String? = null, `object`: Any? = null) {
        observers.removeAll { it.owner === observer && (name == null || it.name == name) && (`object` == null || it.sender === `object`) }
    }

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
class UNNotificationSettings(override val authorizationStatus: UNAuthorizationStatus) : SystemNotificationsSettings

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
    /** Swift's `async` forms (remaining-issues 247); the activity calls both, so a delegate answers in either. */
    suspend fun userNotificationCenter(center: UNUserNotificationCenter, willPresent: UNNotification): UNNotificationPresentationOptions = UNNotificationPresentationOptions()
    suspend fun userNotificationCenter(center: UNUserNotificationCenter, didReceive: UNNotificationResponse) {
    }
}

/**
 * Apple's notification center over Android's notification permission (`POST_NOTIFICATIONS`, runtime from Android 13): [notificationSettings] reads it, [requestAuthorization] asks for it
 * through [permissionRequester], which the activity sets (it owns the permission prompt); without one, the answer is whether notifications are enabled (remaining-issues 26).
 */
class UNUserNotificationCenter private constructor() : SystemNotificationsCenter {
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

    override suspend fun requestAuthorization(options: UNAuthorizationOptions): Boolean {
        val context = OneNativeAppContext.application
        context.getSharedPreferences("onenative.notifications", android.content.Context.MODE_PRIVATE).edit().putBoolean("asked", true).apply()
        val granted = permissionRequester?.invoke() ?: androidx.core.app.NotificationManagerCompat.from(context).areNotificationsEnabled()
        return granted
    }

    /** Swift's form with a completion handler (remaining-issues 263); it is told on the main thread. */
    fun requestAuthorization(options: UNAuthorizationOptions, completionHandler: (Boolean, Throwable?) -> Unit) {
        kotlinx.coroutines.MainScope().launch { completionHandler(requestAuthorization(options), null) }
    }

    override suspend fun currentSettings(): SystemNotificationsSettings {
        return notificationSettings()
    }

    companion object {
        private val shared = UNUserNotificationCenter()

        /** Asks for `POST_NOTIFICATIONS`; the activity sets it (an `ActivityResultContracts.RequestPermission` launcher). */
        var permissionRequester: (suspend () -> Boolean)? = null

        fun current(): UNUserNotificationCenter = shared
    }
}
