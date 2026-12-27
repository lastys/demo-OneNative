package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun ITunesOwner.setValue(value: Any?, `for`: ITunesOwner_Keys) {
    val key = `for`
    this.setValue(value, forKey = key.rawValue)
}
enum class ITunesOwner_Keys(val rawValue: String) {
    email("email"),
    name_("name"),
    namespace("namespace")
}

