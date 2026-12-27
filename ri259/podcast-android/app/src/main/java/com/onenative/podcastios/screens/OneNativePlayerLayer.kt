// onenative:generated-runtime
package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// onenative:compiler-checked
// onenative:runtime
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue

/** `AVPlayerLayer`: the pictures of a player, in the view that has it as its layer. A player that plays sound only shows nothing, so what lies behind the view is seen. */
class AVPlayerLayer(player: AVPlayer? = null) : CALayer(), HostedContent {
    var player: AVPlayer? by mutableStateOf(player)
    var videoGravity: AVLayerVideoGravity by mutableStateOf(AVLayerVideoGravity.resizeAspect)


    @Composable override fun Content(size: CGSize) {
        val shown = player ?: return
        VideoLayer(shown, videoGravity)
    }
}
