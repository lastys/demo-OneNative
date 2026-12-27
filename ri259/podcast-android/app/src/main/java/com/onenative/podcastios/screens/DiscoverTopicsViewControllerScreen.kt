package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.runtime.Composable

/** The views `DiscoverTopicsViewController` makes in its own code. */

@Composable fun DiscoverTopicsViewControllerScreen(controller: DiscoverTopicsViewController) {
    ControllerView(controller)
}
