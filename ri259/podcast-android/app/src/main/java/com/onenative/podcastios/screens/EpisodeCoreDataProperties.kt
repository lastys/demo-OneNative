package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun Episode.setValue(value: Any?, `for`: Episode_Keys) {
    val key = `for`
    this.setValue(value, forKey = key.rawValue)
}
enum class Episode_Keys(val rawValue: String) {
    entityName("Episode"),
    author("author"),
    categories("categories"),
    comments("comments"),
    content("content"),
    descriptionText("descriptionText"),
    guid("guid"),
    id("id"),
    link("link"),
    pubDate("pubDate"),
    title("title"),
    downloadInfo("downloadInfo"),
    enclosure("enclosure"),
    iTunes("iTunes"),
    podcast("podcast"),
    source("source")
}

