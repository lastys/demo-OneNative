package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun Podcast.setValue(value: Any?, `for`: Podcast_Keys) {
    val key = `for`
    this.setValue(value, forKey = key.rawValue)
}
enum class Podcast_Keys(val rawValue: String) {
    artistName("artistName"),
    artworkUrl30("artworkUrl30"),
    artworkUrl60("artworkUrl60"),
    artworkUrl100("artworkUrl100"),
    artworkUrl600("artworkUrl600"),
    categories("categories"),
    collectionExplicitness("collectionExplicitness"),
    collectionId("collectionId"),
    collectionName("collectionName"),
    copyright("copyright"),
    descriptionText("descriptionText"),
    docs("docs"),
    feedUrl("feedUrl"),
    generator("generator"),
    genreIds("genreIds"),
    genres("genres"),
    image("image"),
    language("language"),
    lastBuildDate("lastBuildDate"),
    link("link"),
    managingEditor("managingEditor"),
    primaryGenreName("primaryGenreName"),
    pubDate("pubDate"),
    rating("rating"),
    rawSkipDays("rawSkipDays"),
    skipHours("skipHours"),
    title("title"),
    ttl("ttl"),
    webMaster("webMaster"),
    items("items"),
    iTunes("iTunes"),
    textInput("textInput"),
    topics("topics")
}

