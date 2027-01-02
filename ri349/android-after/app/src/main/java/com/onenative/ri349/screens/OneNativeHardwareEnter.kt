// onenative:generated-runtime
package com.onenative.ri349.screens

import com.onenative.ri349.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.focus.FocusDirection
import androidx.compose.ui.focus.onFocusChanged
import androidx.compose.ui.input.key.Key
import androidx.compose.ui.input.key.KeyEventType
import androidx.compose.ui.input.key.key
import androidx.compose.ui.input.key.onPreviewKeyEvent
import androidx.compose.ui.input.key.type
import androidx.compose.ui.platform.LocalFocusManager

/** Runs [action] once as a hardware Enter is let go in this field, and keeps the whole key: Compose would run it as the key goes down, and the rest of the key would press what has the focus next.
 *  A press that began in another control, one the focus left during and one the system cancelled run nothing. The on-screen keyboard's key is not a key event and is not changed. */

@Composable fun Modifier.oneNativeHardwareEnter(action: () -> Unit): Modifier {
    val isDown = remember { BooleanArray(1) }
    return onFocusChanged { if (!it.hasFocus) isDown[0] = false }.onPreviewKeyEvent { event ->
        if (event.key != Key.Enter && event.key != Key.NumPadEnter) return@onPreviewKeyEvent false
        when (event.type) {
            KeyEventType.KeyDown -> if (event.nativeKeyEvent.repeatCount == 0) isDown[0] = true
            KeyEventType.KeyUp -> if (isDown[0]) { isDown[0] = false; if (!event.nativeKeyEvent.isCanceled) action() }
        }
        true
    }
}

/** A one-line field whose keyboard action is Next and runs no code: a hardware Enter moves the focus on once, as it is let go, as the keyboard's own Next key does. */

@Composable fun Modifier.oneNativeHardwareEnterNext(): Modifier {
    val focus = LocalFocusManager.current
    return oneNativeHardwareEnter { focus.moveFocus(FocusDirection.Next) }
}
