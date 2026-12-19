package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch


fun Realm.widgetSnapshotItems(limit: Int = WidgetHistoryConstants.snapshotRetentionLimit): List<WidgetHistoryMessage> {
    val now = Date()
    return objects(Message::class).filter("expireDate == nil OR expireDate > %@", now).sorted(byKeyPath = "createDate", ascending = false).take(limit).map { WidgetHistoryMessage(message = it) }
}

