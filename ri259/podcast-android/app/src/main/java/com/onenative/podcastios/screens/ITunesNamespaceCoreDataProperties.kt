package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class PodcastType(val rawValue: String) {
    episodic("episodic"),
    serial("serial")
}

enum class EpisodeType(val rawValue: String) {
    full("full"),
    trailer("trailer"),
    bonus("bonus")
}

fun ITunesNamespace.setValue(value: Any?, `for`: ITunesNamespace_Keys) {
    val key = `for`
    this.setValue(value, forKey = key.rawValue)
}
enum class ITunesNamespace_Keys(val rawValue: String) {
    author("author"),
    block("block"),
    categories("categories"),
    complete("complete"),
    duration("duration"),
    episodeNumber("episodeNumber"),
    episodeType("episodeType"),
    explicit("explicit"),
    image("image"),
    isClosedCaptioned("isClosedCaptioned"),
    keywords("keywords"),
    newFeedUrl("newFeedUrl"),
    podcastType("podcastType"),
    season("season"),
    subtitle("subtitle"),
    summary("summary"),
    episode("episode"),
    owner("owner"),
    podcast("podcast")
}

