package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class ISO8601DateFormatter  : DateFormatter() {
    val dateFormats = listOf("yyyy-MM-dd'T'HH:mm:ss.SSZZZZZ", "yyyy-MM-dd'T'HH:mm:ssZZZZZ", "yyyy-MM-dd'T'HH:mmSSZZZZZ", "yyyy-MM-dd'T'HH:mm")
    init {
        this.timeZone = timeZoneOffset(0)
        this.locale = localeNamed("en_US_POSIX")
    }
    override fun date(from: String): java.util.Date? {
        val from = from.trim()
        for (dateFormat in this.dateFormats) {
            this.dateFormat = dateFormat
            (super.date(from = from))?.let { date ->
                return date
            }
        }
        return null
    }
}

