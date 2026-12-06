package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

interface Reusable {
    fun prepareForReuse()
}




// ONENATIVE-REVIEW (confidence: low): not translated — `Int8` isn't declared in the project (an Apple or SDK type). Original Swift:
// var prepareForReuseBag: Int8 = 0

