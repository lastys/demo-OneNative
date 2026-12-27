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
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue

/** A screen of the system that iOS shows in the app (a mail, a message, the contact picker) and Android as a screen of another app. */
abstract class OneNativeSystemController {
    internal var onClosed: () -> Unit = {}

    /** Opens the other app's screen; it ends with [finish]. */
    abstract fun open()

    /** The other screen is closed already when the delegate is told, so only what showed it is left to tell. */
    protected fun finish(tell: () -> Unit) {
        tell()
        onClosed()
    }

    fun dismiss(@Suppress("UNUSED_PARAMETER") animated: Boolean, completion: (() -> Unit)? = null) {
        onClosed()
        completion?.invoke()
    }
}

/** What a `UIViewControllerRepresentable` of such a controller is in Compose: it opens the other app once when it is shown, and tells [onDismissRequest] when the user is back. */

@Composable fun OneNativeSystemScreen(onDismissRequest: () -> Unit, make: () -> OneNativeSystemController) {
    val dismissed by rememberUpdatedState(onDismissRequest)
    // kept while the phone is turned: the other app is open then, and is not opened a second time
    var opened by rememberSaveable { mutableStateOf(false) }
    LaunchedEffect(Unit) {
        if (opened) return@LaunchedEffect
        opened = true
        make().apply { onClosed = { dismissed() } }.open()
    }
}

/** SwiftUI's `Binding`: a value the screen that owns it reads and writes. */
class OneNativeBinding<T>(private val read: () -> T, private val write: (T) -> Unit) {
    var value: T
        get() = read()
        set(value) = write(value)
}

/** UIKit's `present(_:animated:completion:)` of a mail or message composer or the contact picker: Android opens the other app's screen, over the whole app. Nothing is presented over this controller. */
fun UIViewController.present(viewControllerToPresent: OneNativeSystemController, @Suppress("UNUSED_PARAMETER") animated: Boolean = true, completion: (() -> Unit)? = null) {
    viewControllerToPresent.open()
    completion?.invoke()
}

/** A contact's screen pushed on the stack (`CNContactViewController(for:)`): the contacts app opens it. The stack stays as it is. */
fun UINavigationController.pushViewController(viewController: OneNativeSystemController, @Suppress("UNUSED_PARAMETER") animated: Boolean = true) {
    viewController.open()
}
