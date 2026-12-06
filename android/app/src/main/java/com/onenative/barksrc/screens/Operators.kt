package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

// ONENATIVE-REVIEW (confidence: low): not translated — it uses `UITextInput`, which has no Android counterpart in this project. Original Kotlin as generated:
// fun nonMarkedText(textInput: UITextInput): String? {
// val start = textInput.beginningOfDocument
// val end = textInput.endOfDocument
// val rangeAll = textInput.textRange(from = start, to = end) ?: return null
// val text = textInput.text(rangeAll) ?: return null
// val markedTextRange = textInput.markedTextRange ?: return text
// val startRange = textInput.textRange(from = start, to = markedTextRange.start) ?: return text
// val endRange = textInput.textRange(from = markedTextRange.end, to = end) ?: return text
// return (textInput.text(startRange) ?: "") + (textInput.text(endRange) ?: "")
// }
fun nonMarkedText(textInput: Any?): String? {
    TODO("Port from Swift: nonMarkedText")
}

