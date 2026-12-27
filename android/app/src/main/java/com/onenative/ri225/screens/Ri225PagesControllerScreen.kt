package com.onenative.ri225.screens

import com.onenative.ri225.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.pager.HorizontalPager
import androidx.compose.foundation.pager.rememberPagerState
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier

/** `Ri225PagesController`: a page view controller whose data source pages through 3 controllers one by one. */
@Composable fun Ri225PagesControllerScreen(onBack: () -> Unit = {}) {
    val pages = rememberPagerState { 3 }
    HorizontalPager(state = pages, modifier = Modifier.fillMaxSize()) { page ->
        when (page) {
            0 -> Ri225DetailControllerScreen(onBack = onBack, name = "Page 1")
            1 -> Ri225DetailControllerScreen(onBack = onBack, name = "Page 2")
            else -> Ri225DetailControllerScreen(onBack = onBack, name = "Page 3")
        }
    }
}
