package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class PlayerView  : UIView {
    constructor() : super()
    constructor(frame: CGRect) : super(frame = frame)
    var player: AVPlayer?
        get() = playerLayer.player
        set(value) {
            playerLayer.player = value
        }
    val playerLayer: AVPlayerLayer
        get() = layer as AVPlayerLayer
    override fun makeLayer(): CALayer {
        return AVPlayerLayer()
    }
}

