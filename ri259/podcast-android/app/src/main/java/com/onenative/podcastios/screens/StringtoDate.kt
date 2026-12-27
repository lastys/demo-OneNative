package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun String.toDate(from: DateSpec): java.util.Date? {
    return when (from) {
        DateSpec.rfc822 -> RFC822DateFormatter().date(from = this)
        DateSpec.rfc3999 -> RFC3339DateFormatter().date(from = this)
        DateSpec.iso8601 -> ISO8601DateFormatter().date(from = this)
    }
}
fun String.toPermissiveDate(): java.util.Date? {
    return RFC822DateFormatter().date(from = this) ?:
    (RFC3339DateFormatter().date(from = this) ?:
    ISO8601DateFormatter().date(from = this))
}

