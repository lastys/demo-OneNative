package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch


// ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: No parameter with name 'message' found. Original Kotlin as generated:
// fun Realm.widgetSnapshotItems(limit: Int = WidgetHistoryConstants.snapshotRetentionLimit): List<WidgetHistoryMessage> {
// val now = Date()
// return objects(Message::class).filter("expireDate == nil OR expireDate > %@", now).sorted(byKeyPath = "createDate", ascending = false).take(limit).map { WidgetHistoryMessage(message = it) }
// }
// ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Unresolved reference 'WidgetHistoryMessage'. Original Kotlin as generated:
// fun Realm.widgetSnapshotItems(limit: Int = WidgetHistoryConstants.snapshotRetentionLimit): List<WidgetHistoryMessage> {
// TODO("Port from Swift: widgetSnapshotItems")
// }
// (no replacement emitted: it clashed with another declaration)

