package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class Keys(val rawValue: String) {
    fabricAPIKey("fabric-api-key"),
    fabricBuildSecret("fabric-build-secret");

    val value: String
        get() = Keys.keyDict[rawValue] as? String ?: ""
    companion object {
        val keyDict: NSDictionary = (fun(): NSDictionary {
        val path = Bundle.main.path(forResource = "Keys", ofType = "plist")
        if (path == null) {
            return emptyMap()
        }
        val dict = NSDictionary(contentsOfFile = path)
        if (dict == null) {
            return emptyMap()
        }
        return dict
    })()
    }
}

