package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class ArchiveSettingManager {
    val defaults = UserDefaults(suiteName = "group.bark")
    init {
        
    }
    var isArchive: Boolean
        get() = defaults?.value(forKey = "isArchive") as? Boolean ?: true
        set(value) {
            defaults?.set(value, forKey = "isArchive")
        }
    companion object {
        val shared = ArchiveSettingManager()
    }
}

