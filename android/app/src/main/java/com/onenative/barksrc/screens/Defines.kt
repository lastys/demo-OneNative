package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Unresolved reference 'isMainThread'. Original Kotlin as generated:
// fun dispatch_sync_safely_main_queue(block: () -> Unit) {
// if (Thread.isMainThread) {
// block()
// } else {
// DispatchQueue.main.sync() { block() }
// }
// }
fun dispatch_sync_safely_main_queue(block: () -> Unit) {
    TODO("Port from Swift: dispatch_sync_safely_main_queue")
}
// ONENATIVE-REVIEW (confidence: low): not translated — its signature uses a generic method. Original Swift:
// func castOrThrow(_ resultType: T.Type, _ object: Any) -> T {
//     guard let returnValue = object as? T else {
//         throw RxCocoaError.castingError(object: object, targetType: resultType)
//     }
// 
//     return returnValue
// }
// ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Unresolved reference 'Type'. Original Kotlin as generated:
// fun <T> castOrThrow(resultType: T.Type, object_: Any): T {
// TODO("Port from Swift: castOrThrow")
// }
// (no replacement emitted: it clashed with another declaration)

