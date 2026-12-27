package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

sealed class ParserError {
    object feedNotFound  : ParserError()
    data class feedCDATABlockEncodingError(val path: String) : ParserError()
    data class internalError(val reason: String) : ParserError()

    val code: Int
        get() {
            return when (this) {
                ParserError.feedNotFound -> -1000
                is ParserError.feedCDATABlockEncodingError -> -10001
                is ParserError.internalError -> -90000
            }
        }
    val userInfo: Map<String, String>
        get() {
            return when (this) {
                ParserError.feedNotFound -> mapOf(NSLocalizedDescriptionKey to "Feed not found", NSLocalizedFailureReasonErrorKey to "Couldn't parse any known feed", NSLocalizedRecoverySuggestionErrorKey to "Provide a valid Atom/RSS/JSON feed ")
                is ParserError.feedCDATABlockEncodingError -> {
                    val path = (this as ParserError.feedCDATABlockEncodingError).path
                    mapOf(NSLocalizedDescriptionKey to "`CDATAblock` encoding error", NSLocalizedFailureReasonErrorKey to "Unable to convert the bytes in `CDATABlock` to Unicode characters using the UTF-8 encoding at current path: ${path}", NSLocalizedRecoverySuggestionErrorKey to "Make sure the encoding provided in a `CDATABlock` is encoded as UTF-8")
                }
                is ParserError.internalError -> {
                    val reason = (this as ParserError.internalError).reason
                    mapOf(NSLocalizedDescriptionKey to "Internal unresolved error: ${reason}", NSLocalizedFailureReasonErrorKey to "Unable to recover from an internal unresolved error: ${reason}", NSLocalizedRecoverySuggestionErrorKey to "If you're seeing this error you probably should open an issue on github")
                }
            }
        }
    val value: NSError
        get() = NSError(domain = "com.feedkit.error", code = this.code, userInfo = this.userInfo)
}

