package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

fun dispatch_sync_safely_main_queue(block: () -> Unit) {
    if (isMainThread) {
        block()
    } else {
        DispatchQueue.main.sync() { block() }
    }
}
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `RxCocoaError`, which has no Android counterpart in this project. Original Kotlin as generated:
// fun <T> castOrThrow(resultType: T.Type, object_: Any): T {
// val returnValue = object_ as? T
// if (returnValue == null) {
// throw RxCocoaError.castingError(`object` = object_, targetType = resultType)
// }
// return returnValue
// }
// ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Unresolved reference 'Type'. Original Kotlin as generated:
// fun <T> castOrThrow(resultType: T.Type, object_: Any): T {
// TODO("Port from Swift: castOrThrow")
// }
// (no replacement emitted: it clashed with another declaration)

