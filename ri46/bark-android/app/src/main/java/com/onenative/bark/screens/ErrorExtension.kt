package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch


sealed class ApiError                          : Exception() {
    data class Error(val info: String) : ApiError()
    data class AccountBanned(val info: String) : ApiError()
}

// ONENATIVE-REVIEW (confidence: low): not translated — it uses `Swift`, which has no Android counterpart in this project. Original Kotlin as generated:
// fun Swift.Error.rawString(): String {
// run {
// val err = this as? String
// if (err != null) {
// return err
// }
// }
// val err = this as? ApiError
// if (err == null) {
// return this.localizedDescription
// }
// when (val subject0 = err) {
// is ApiError.Error -> {
// val info = subject0.info
// return info
// }
// is ApiError.AccountBanned -> {
// val info = subject0.info
// return info
// }
// }
// }
// (no replacement emitted: the extension receiver `Swift` is unknown here)

