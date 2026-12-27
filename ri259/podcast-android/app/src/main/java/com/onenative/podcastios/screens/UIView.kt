package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun UIView.setCornerRadius(forView: ViewSize) {
    when (forView) {
        ViewSize.small -> {
            layer.cornerRadius = 4f
        }
        ViewSize.large -> {
            layer.cornerRadius = 8f
        }
    }
}
enum class ViewSize {
    small,
    large
}

