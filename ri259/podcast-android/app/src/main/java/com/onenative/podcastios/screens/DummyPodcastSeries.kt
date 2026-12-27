package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

data class DummyPodcastSeries(val image: UIImage, val podcastTitle: String, val episodeTitle: String, val date: String, val duration: Int, val timeLeft: Int, val isNew: Boolean = false)

