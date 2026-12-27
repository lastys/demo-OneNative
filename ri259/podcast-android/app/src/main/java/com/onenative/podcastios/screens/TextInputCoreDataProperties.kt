package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun TextInput.setValue(value: Any?, `for`: TextInput_Keys) {
    val key = `for`
    this.setValue(value, forKey = key.rawValue)
}
enum class TextInput_Keys(val rawValue: String) {
    descriptionText("descriptionText"),
    link("link"),
    name_("name"),
    title("title"),
    podcast("podcast")
}

