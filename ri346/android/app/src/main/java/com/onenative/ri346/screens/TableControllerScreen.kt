package com.onenative.ri346.screens

import com.onenative.ri346.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.runtime.Composable

/** The views `TableController` makes in its own code. */

@Composable fun TableControllerScreen(controller: TableController) {
    ControllerView(controller)
}
