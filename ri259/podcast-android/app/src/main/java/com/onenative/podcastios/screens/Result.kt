package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

sealed class ResultSwift {
    data class rss(val value: Podcast) : ResultSwift()
    data class failure(val value: NSError) : ResultSwift()

    val isSuccess: Boolean
        get() {
            return when (this) {
                is ResultSwift.rss -> true
                is ResultSwift.failure -> false
            }
        }
    val isFailure: Boolean
        get() = !isSuccess
    val podcast: Podcast?
        get() {
            return when (this) {
                is ResultSwift.rss -> {
                    val value = (this as ResultSwift.rss).value
                    value
                }
                else -> null
            }
        }
    val error: NSError?
        get() {
            return when (this) {
                is ResultSwift.failure -> {
                    val error = (this as ResultSwift.failure).value
                    error
                }
                else -> null
            }
        }
}

