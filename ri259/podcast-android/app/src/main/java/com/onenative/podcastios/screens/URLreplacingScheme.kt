package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun android.net.Uri.replacing(scheme: String, with: String): android.net.Uri? {
    var urlComponents = URLComponents(url = this, resolvingAgainstBaseURL = true)
    val isTargetScheme = urlComponents?.scheme?.caseInsensitiveCompare(scheme) == ComparisonResult.orderedSame
    if (isTargetScheme) {
        urlComponents?.scheme = "${with}"
        return urlComponents?.url
    }
    return this
}

