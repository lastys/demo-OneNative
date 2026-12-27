package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class DownloadInfo_Keys(val rawValue: String) {
    entityName("DownloadInfo"),
    downloadedAt("downloadedAt"),
    identifier("identifier"),
    path("path"),
    progress("progress"),
    resumeData("resumeData"),
    sizeInBytes("sizeInBytes"),
    status("status"),
    episode("episode")
}

