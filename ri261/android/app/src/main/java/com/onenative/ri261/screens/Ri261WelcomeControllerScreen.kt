package com.onenative.ri261.screens

import com.onenative.ri261.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.runtime.Composable

/** The views `Ri261WelcomeController` makes in its own code. */

@Composable fun Ri261WelcomeControllerScreen(controller: Ri261WelcomeController) {
    ControllerView(controller)
}
