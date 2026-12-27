package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class RFC822DateFormatter  : DateFormatter() {
    val dateFormats = listOf("EEE, d MMM yyyy HH:mm:ss zzz", "EEE, d MMM yyyy HH:mm zzz", "d MMM yyyy HH:mm:ss Z")
    val backupFormats = listOf("d MMM yyyy HH:mm:ss zzz", "d MMM yyyy HH:mm zzz")
    init {
        this.timeZone = timeZoneOffset(0)
        this.locale = localeNamed("en_US_POSIX")
    }
    fun attemptParsing(from: String, formats: List<String>): java.util.Date? {
        for (dateFormat in formats) {
            this.dateFormat = dateFormat
            (super.date(from = from))?.let { date ->
                return date
            }
        }
        return null
    }
    override fun date(from: String): java.util.Date? {
        val from = from.trimmingCharacters(`in` = CharacterSet.whitespacesAndNewlines)
        run {
            val parsedDate = attemptParsing(from = from, formats = dateFormats)
            if (parsedDate != null) {
                return parsedDate
            }
        }
        val trimRegEx = NSRegularExpression(pattern = "^[a-zA-Z]+, ([\\w :+-]+)\$")
        val trimmed = trimRegEx.stringByReplacingMatches(`in` = from, options = listOf(), range = NSRange(location = 0, length = from.count), withTemplate = "\$1")
        return attemptParsing(from = trimmed, formats = backupFormats)
    }
}

