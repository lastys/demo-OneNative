// onenative:generated-runtime
package com.onenative.ri327.screens

import com.onenative.ri327.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import androidx.browser.customtabs.CustomTabsIntent
import kotlin.coroutines.resume
import kotlin.coroutines.resumeWithException
import kotlinx.coroutines.suspendCancellableCoroutine

/** Swift's `ASWebAuthenticationSessionError` (remaining-issues 235). */
class ASWebAuthenticationSessionError(val code: Code) : Exception(code.name) {
    enum class Code { canceledLogin, presentationContextNotProvided, presentationContextInvalid }
}

/**
 * Swift's `ASWebAuthenticationSession` (remaining-issues 235): the login page opens in a Custom Tab, which is the user's own browser, so the app never sees what is typed there. The page's redirect to the callback scheme comes to
 * [OneNativeWebLoginActivity], which the manifest registers for it. The completion runs once, on the main thread, with the callback URL or with an error. That URL holds the login's code: nothing here logs it or stores it.
 */
class ASWebAuthenticationSession(private val url: Uri, private val callbackURLScheme: String?, completionHandler: (Uri?, Throwable?) -> Unit) {
    /**
     * Swift's `ASWebAuthenticationSession.Callback` (iOS 17.4, remaining-issues 247). An `https` one is an App Link: Android gives it to the app only once it has verified the site's `/.well-known/assetlinks.json`, and
     * then to no other app, which a custom scheme cannot promise.
     */
    class Callback private constructor(internal val scheme: String, internal val host: String?, internal val path: String?) {
        companion object {
            fun customScheme(scheme: String) = Callback(scheme, null, null)
            fun https(host: String, path: String) = Callback("https", host, path)
        }
    }

    private var callbackHost: String? = null
    private var callbackPath: String? = null

    constructor(url: Uri, callback: Callback, completionHandler: (Uri?, Throwable?) -> Unit) : this(url, callback.scheme, completionHandler) {
        callbackHost = callback.host
        callbackPath = callback.path
    }

    /** Custom Tabs share the browser's cookies whatever this says. */
    var prefersEphemeralWebBrowserSession = false

    private var completion: ((Uri?, Throwable?) -> Unit)? = completionHandler
    private var isStarted = false

    /** False when it was started before. One login is open at a time: another one that is still open ends as cancelled. */
    fun start(): Boolean {
        if (isStarted) return false
        isStarted = true
        val previous = current
        current = this
        previous?.finish(null, ASWebAuthenticationSessionError.Code.canceledLogin)
        val context = OneNativeAppContext.application
        context.startActivity(Intent(context, OneNativeWebLoginActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
        return true
    }

    fun cancel() {
        if (current !== this) return
        activity?.finish()
        finish(null, ASWebAuthenticationSessionError.Code.canceledLogin)
    }

    internal fun open(from: Activity) {
        try {
            CustomTabsIntent.Builder().build().launchUrl(from, url)
        } catch (error: ActivityNotFoundException) {   // a phone without a browser
            from.finish()
            finish(null, ASWebAuthenticationSessionError.Code.presentationContextInvalid)
        }
    }

    internal fun takes(callback: Uri): Boolean =
        callbackURLScheme == null || callback.scheme.equals(callbackURLScheme, ignoreCase = true) && (callbackHost == null || callback.host.equals(callbackHost, ignoreCase = true) && callback.path == callbackPath)

    internal fun finish(callback: Uri?, error: ASWebAuthenticationSessionError.Code? = null) {
        if (current === this) current = null
        val tell = completion ?: return
        completion = null
        Handler(Looper.getMainLooper()).post { tell(callback, error?.let(::ASWebAuthenticationSessionError)) }
    }

    internal companion object {
        /** The login that is open. */
        var current: ASWebAuthenticationSession? = null
        var activity: Activity? = null
    }
}

/**
 * SwiftUI's `@Environment(\.webAuthenticationSession)` (iOS 16.4, remaining-issues 247): the same login as one suspending call, which gives the callback URL or throws `ASWebAuthenticationSessionError`, `canceledLogin`
 * when the user closes the page. Cancelling the coroutine closes the login. The preferred browser session has no effect: a Custom Tab shares the browser's cookies.
 */
object WebAuthenticationSession {
    enum class BrowserSession { ephemeral, shared }

    suspend fun authenticate(using: Uri, callbackURLScheme: String, preferredBrowserSession: BrowserSession? = null): Uri =
        authenticate(using, ASWebAuthenticationSession.Callback.customScheme(callbackURLScheme), preferredBrowserSession)

    /** iOS 17.4's form. The headers are not sent: a Custom Tab opens the page as the browser asks for it. */
    suspend fun authenticate(using: Uri, callback: ASWebAuthenticationSession.Callback, preferredBrowserSession: BrowserSession? = null, additionalHeaderFields: Map<String, String> = emptyMap()): Uri = suspendCancellableCoroutine { continuation ->
        val session = ASWebAuthenticationSession(using, callback) { url, error ->
            if (!continuation.isActive) return@ASWebAuthenticationSession
            if (url != null) continuation.resume(url) else continuation.resumeWithException(error ?: ASWebAuthenticationSessionError(ASWebAuthenticationSessionError.Code.canceledLogin))
        }
        continuation.invokeOnCancellation { Handler(Looper.getMainLooper()).post { session.cancel() } }
        Handler(Looper.getMainLooper()).post { session.start() }
    }
}

/**
 * Under the Custom Tab while the user logs in. The redirect ends the tab and comes here (`singleTask`); without one, being on screen again means that the user closed the tab. Any app can open a URL with the callback scheme, so one
 * that no open login waits for is only passed to the app's start screen, as a link.
 */
class OneNativeWebLoginActivity  : Activity() {
    private var isPageOpen = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        isPageOpen = savedInstanceState?.getBoolean(PAGE_OPEN) ?: false
        ASWebAuthenticationSession.activity = this
        if (savedInstanceState == null && intent.data != null) receive(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        if (intent.data != null) receive(intent)
    }

    override fun onResume() {
        super.onResume()
        if (isFinishing) return
        val session = ASWebAuthenticationSession.current
        if (session == null || isPageOpen) {
            finish()
            session?.finish(null, ASWebAuthenticationSessionError.Code.canceledLogin)
            return
        }
        isPageOpen = true
        session.open(this)
    }

    override fun onSaveInstanceState(outState: Bundle) {
        super.onSaveInstanceState(outState)
        outState.putBoolean(PAGE_OPEN, isPageOpen)
    }

    override fun onDestroy() {
        super.onDestroy()
        if (ASWebAuthenticationSession.activity === this) ASWebAuthenticationSession.activity = null
    }

    private fun receive(intent: Intent) {
        val link = intent.data ?: return
        val session = ASWebAuthenticationSession.current
        finish()
        if (session != null && session.takes(link)) session.finish(link)
        else packageManager.getLaunchIntentForPackage(packageName)?.let { startActivity(it.setAction(Intent.ACTION_VIEW).setData(link)) }
    }

    private companion object {
        const val PAGE_OPEN = "onenative.page_open"
    }
}
