package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class WatchSyncRequest(val rawValue: String) {
    cryptoSetting("cryptoSetting"),
    serverList("serverList")
}

enum class WatchSyncAction(val rawValue: String) {
    copyAddressAndKey("copyAddressAndKey")
}

