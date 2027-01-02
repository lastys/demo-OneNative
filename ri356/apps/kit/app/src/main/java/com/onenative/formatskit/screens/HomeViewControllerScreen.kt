package com.onenative.formatskit.screens

import com.onenative.formatskit.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.runtime.Composable

/** The views `HomeViewController` makes in its own code. */

@Composable fun HomeViewControllerScreen(controller: HomeViewController) {
    ControllerView(controller)
}
