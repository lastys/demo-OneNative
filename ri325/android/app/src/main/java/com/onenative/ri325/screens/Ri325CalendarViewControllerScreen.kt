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

/** The views `Ri325CalendarViewController` makes in its own code. */

@Composable fun Ri325CalendarViewControllerScreen(controller: Ri325CalendarViewController) {
    ControllerView(controller)
}
