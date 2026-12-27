package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class Enclosure_MediaType(val rawValue: Long) {
    m4a(0L),
    mpeg(1L),
    quicktime(2L),
    mp4(3L),
    m4v(4L),
    pdf(5L);

    companion object {
        operator fun invoke(from: String): Enclosure_MediaType? {
            if (from == "audio/x-m4a") {
                            return Enclosure_MediaType.m4a
                        } else if (from == "audio/mpeg") {
                            return Enclosure_MediaType.mpeg
                        } else if (from == "video/quicktime") {
                            return Enclosure_MediaType.quicktime
                        } else if (from == "video/mp4") {
                            return Enclosure_MediaType.mp4
                        } else if (from == "video/x-m4v") {
                            return Enclosure_MediaType.m4v
                        } else if (from == "application/pdf") {
                            return Enclosure_MediaType.pdf
                        } else {
                            return null
                        }
        }
    }
}

fun Enclosure(from: Map<String, String>): Enclosure? {
    if (!(!from.isEmpty())) { return null }
    val typeStr = from["type"] ?: return null
    val type = Enclosure_MediaType(from = typeStr) ?: return null
    val url = (URL(string = from["url"] ?: "")) ?: return null
    val length = ((from["length"] ?: "").toLongOrNull()) ?: return null
    val instance = Enclosure(context = AppDelegate.appDelegate.dataController!!.managedObjectContext)
            instance.setValue(url, forKey = "url")
            instance.setValue(length, forKey = "length")
            instance.setValue(type.rawValue, forKey = "type")
    return instance
}

