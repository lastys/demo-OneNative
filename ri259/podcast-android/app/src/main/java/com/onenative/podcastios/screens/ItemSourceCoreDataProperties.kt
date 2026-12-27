package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun ItemSource.setValue(value: Any?, `for`: ItemSource_Keys) {
    val key = `for`
    this.setValue(value, forKey = key.rawValue)
}
enum class ItemSource_Keys(val rawValue: String) {
    url("url"),
    `value`("value"),
    episode("episode")
}

