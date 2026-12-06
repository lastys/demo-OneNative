package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class ArchiveSettingRelay {
    lateinit var isArchiveRelay: BehaviorRelay<Boolean>
    init {
        this.isArchiveRelay = BehaviorRelay<Boolean>(value = ArchiveSettingManager.shared.isArchive)
        this.isArchiveRelay.asObservable().onEach { `val` -> ArchiveSettingManager.shared.isArchive = `val` }.launchIn(AppScope)
    }
    companion object {
        val shared = ArchiveSettingRelay()
    }
}

