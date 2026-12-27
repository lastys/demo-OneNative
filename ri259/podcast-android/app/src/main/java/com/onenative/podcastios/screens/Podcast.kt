package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun Podcast.combine(with: PartialPodcast) {
    setValue(with.collectionId!!.toLong(), forKey = "collectionId")
    setValue(with.feedUrl, forKey = "feedUrl")
    setValue(with.collectionName, forKey = "collectionName")
    setValue(with.artworkUrl30, forKey = "artworkUrl30")
    setValue(with.artworkUrl60, forKey = "artworkUrl60")
    setValue(with.artworkUrl100, forKey = "artworkUrl100")
    setValue(with.artworkUrl600, forKey = "artworkUrl600")
    setValue(with.collectionExplicitness, forKey = "collectionExplicitness")
    setValue(with.primaryGenreName, forKey = "primaryGenreName")
    setValue(with.genreIds, forKey = "genreIds")
    setValue(with.genres, forKey = "genres")
}

fun Podcast.Companion.loadFull(from: PartialPodcast, success: (Podcast) -> Unit, failure: (Throwable) -> Unit) {
    val parser = FeedParser(url = from.feedUrl!!)
    parser.parseAsync(queue = DispatchQueue.global(qos = DispatchQoS.userInitiated)) { result ->
        when (val subject0 = result) {
            is ResultSwift.rss -> {
                val podcast = subject0.value
                DispatchQueue.main.async() {
                    podcast.combine(with = from)
                    success(podcast)
                }
            }
            is ResultSwift.failure -> {
                val error = subject0.value
                DispatchQueue.main.async() { failure(error) }
            }
        }
    }
}

