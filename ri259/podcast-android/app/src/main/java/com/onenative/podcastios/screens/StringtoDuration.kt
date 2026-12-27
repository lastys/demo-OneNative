package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun String.toDuration(): TimeInterval? {
    val comps = this.components(separatedBy = ":")
    if (!(!comps.any { Int(it) == null })) {
        return null
    }
    if (!(!comps.any { Int(it)!! < 0 })) {
        return null
    }
    return comps.reversed().withIndex().map { (i, e) -> (Double(e) ?: 0.0) * pow(Double(60), Double(i)) }.sum()
}

