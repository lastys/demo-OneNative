package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

import java.text.Normalizer

private fun String.foldedForSearch(): String = Normalizer.normalize(this, Normalizer.Form.NFD).replace(Regex("\\p{Mn}+"), "").lowercase()

/** Swift's `localizedStandardContains`: the text contains [other], ignoring case and diacritics (remaining-issues 26). */
fun String.localizedStandardContains(other: String): Boolean = foldedForSearch().contains(other.foldedForSearch())

/** Swift's `Error.localizedDescription`: the message of the throwable (remaining-issues 26). */
// ONENATIVE-REVIEW (confidence: low): not translated — it uses `localizedMessage`, which has no Android counterpart in this project. Original Kotlin as generated:
// val Throwable.localizedDescription: String get() = localizedMessage ?: toString()
val Throwable.localizedDescription: String
    get() = TODO("Port from Swift: localizedDescription")

/** Foundation's `Locale.identifier`: the locale as `en_US` (remaining-issues 26). */
val java.util.Locale.identifier: String get() = toString()
