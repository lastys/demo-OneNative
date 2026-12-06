package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class SoundCellViewModel(val model: AVURLAsset) : ViewModel() {
    val name = BehaviorRelay<String>(value = "")
    val duration = BehaviorRelay<CMTime>(value = CMTime.zero)
    val copyNameAction = PublishRelay<String>()
    val playAction = PublishRelay<CFURL>()
    init {
        name.accept(model.url.deletingPathExtension().lastPathComponent)
        duration.accept(model.duration)
    }
}

