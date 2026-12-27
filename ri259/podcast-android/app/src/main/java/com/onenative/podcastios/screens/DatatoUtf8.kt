package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun ByteArray.toUtf8(): ByteArray? {
    val encoding = detectedEncoding(this)
    val str = String(data = this, encoding = encoding)
    if (str == null) {
        return null
    }
    return str.data(using = Charsets.UTF_8)
}

