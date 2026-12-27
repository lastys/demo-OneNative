// onenative:generated-runtime
package com.onenative.ri325.screens

import com.onenative.ri325.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import androidx.activity.ComponentActivity
import androidx.activity.result.ActivityResult
import androidx.activity.result.ActivityResultLauncher
import androidx.activity.result.contract.ActivityResultContract
import androidx.activity.result.contract.ActivityResultContracts
import androidx.core.content.ContextCompat
import java.lang.ref.WeakReference
import java.util.concurrent.CountDownLatch

/**
 * What the device features need of the screen: permission dialogs, and other apps' screens with their answer. `MainActivity` attaches itself first in `onCreate`. A question that is open while the activity is made
 * again (the phone is turned) is answered in the new one.
 */
object OneNativeActivity {
    private class Open<I, O>(val key: String, val contract: ActivityResultContract<I, O>, val done: (O) -> Unit) {
        var launcher: ActivityResultLauncher<I>? = null

        fun register(activity: ComponentActivity) {
            launcher = activity.activityResultRegistry.register(key, contract) { answer ->
                launcher?.unregister()
                open.remove(this)
                done(answer)
            }
        }
    }

    private val main = android.os.Handler(android.os.Looper.getMainLooper())
    private val open = mutableListOf<Open<*, *>>()
    private var activity: WeakReference<ComponentActivity>? = null
    private var number = 0

    val context: Context get() = OneNativeAppContext.application

    fun attach(activity: ComponentActivity) {
        this.activity = WeakReference(activity)
        open.toList().forEach { it.register(activity) }
    }

    private fun <I, O> ask(contract: ActivityResultContract<I, O>, input: I, done: (O) -> Unit): Boolean {
        val host = activity?.get() ?: return false
        val question = Open("onenative.device.${number++}", contract, done)
        open.add(question)
        question.register(host)
        try {
            question.launcher!!.launch(input)
            return true
        } catch (e: ActivityNotFoundException) {
            question.launcher?.unregister()
            open.remove(question)
            return false
        }
    }

    fun onMain(work: () -> Unit) { if (isMainThread) work() else main.post { work() } }

    /** Runs [work] on the main thread after what waits there now. */
    fun post(work: () -> Unit) { main.post { work() } }

    val isMainThread: Boolean get() = android.os.Looper.myLooper() == android.os.Looper.getMainLooper()

    fun isGranted(permissions: List<String>) = permissions.all { ContextCompat.checkSelfPermission(context, it) == PackageManager.PERMISSION_GRANTED }

    /** Whether the user was asked before: Android does not tell "not asked yet" and "refused" apart. */
    fun wasAsked(permissions: List<String>) = isGranted(permissions) || permissions.all { asked.getBoolean(it, false) }

    private val asked get() = context.getSharedPreferences("onenative.permissions", Context.MODE_PRIVATE)

    /** Asks for the permissions that are missing and tells, on the main thread, whether the app has them all. Android shows no dialog once the user refused twice. */
    fun request(permissions: List<String>, done: (Boolean) -> Unit) = onMain {
        if (isGranted(permissions)) return@onMain done(true)
        val started = ask(ActivityResultContracts.RequestMultiplePermissions(), permissions.toTypedArray()) {
            asked.edit().apply { permissions.forEach { name -> putBoolean(name, true) } }.apply()
            done(isGranted(permissions))
        }
        if (!started) done(false)
    }

    suspend fun request(permissions: List<String>): Boolean = kotlinx.coroutines.suspendCancellableCoroutine { waiting ->
        request(permissions) { waiting.resumeWith(kotlin.Result.success(it)) }   // a UIKit app has a `Result` of its own
    }

    /**
     * For a call that Swift makes without asking first: iOS shows the dialog and lets the call wait. Off the main thread this does the same. The main thread cannot wait for a dialog that it draws itself, so there the
     * dialog is shown and the answer is false until the user has allowed it.
     */
    fun requestNow(permissions: List<String>): Boolean {
        if (isGranted(permissions)) return true
        if (isMainThread) {
            request(permissions) { }
            return false
        }
        val answered = CountDownLatch(1)
        request(permissions) { answered.countDown() }
        answered.await()
        return isGranted(permissions)
    }

    /** Opens another app's screen; [done] gets its answer. False when no app can open it. */
    fun open(intent: Intent, done: (ActivityResult) -> Unit): Boolean = ask(ActivityResultContracts.StartActivityForResult(), intent, done)
}
