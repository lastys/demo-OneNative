package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun ItemSource(attributes: Map<String, String>): ItemSource {
    val instance = ItemSource(context = AppDelegate.appDelegate.dataController!!.managedObjectContext)
            instance.setValue(attributes["url"], forKey = "url")
    return instance
}

