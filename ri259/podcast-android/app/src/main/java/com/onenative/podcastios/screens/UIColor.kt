package com.onenative.podcastios.screens

import com.onenative.podcastios.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

val UIColor.Companion.rosyPink: UIColor
    get() = UIColor(red = 239.0 / 255.0, green = 118.0 / 255.0, blue = 122.0 / 255.0, alpha = 1.0)
val UIColor.Companion.duskyBlue: UIColor
    get() = UIColor(red = 69.0 / 255.0, green = 105.0 / 255.0, blue = 144.0 / 255.0, alpha = 1.0)
val UIColor.Companion.dullYellow: UIColor
    get() = UIColor(red = 238.0 / 255.0, green = 184.0 / 255.0, blue = 104.0 / 255.0, alpha = 1.0)
val UIColor.Companion.sea: UIColor
    get() = UIColor(red = 60.0 / 255.0, green = 165.0 / 255.0, blue = 160.0 / 255.0, alpha = 1.0)
fun UIColor.Companion.recastAquamarine(): UIColor {
    return UIColor(red = 74/255.0, green = 174/255.0, blue = 169/255.0, alpha = 1.0)
}

