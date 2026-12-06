package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class MessageDeletionCoordinator {
    ;

    companion object {
        // ONENATIVE-REVIEW (confidence: low): not translated — it uses `WidgetHistorySnapshotStore`, which has no Android counterpart in this project. Original Kotlin as generated:
        // suspend fun delete(ids: List<String>) {
        // if (!(!ids.isEmpty())) {
        // return
        // }
        // val realm = Realm()
        // val messages = realm.objects(Message::class).filter("id IN %@", ids)
        // val imageUrls = deleteInCurrentRealm(messages, `in` = realm)
        // WidgetHistorySnapshotStore.shared.refreshFromRealmAsync()
        // removeImageCaches(imageUrls)
        // }
        suspend fun delete(ids: List<String>) {
            TODO("Port from Swift: delete")
        }
        suspend fun removeImageCaches(imageUrls: List<String>) {
            MessageImageCleaner.shared.removeUnreferencedImages(imageUrls)
        }
        fun deleteInCurrentRealm(messages: Results<Message>, `in`: Realm): List<String> {
            val realm = `in`
            val imageUrls = MessageImageCleaner.shared.imageUrls(messages)
                    if (!(!messages.isEmpty())) { return emptyList() }
                    realm.write {
                        realm.delete(messages)
                    }
                    return imageUrls
        }
    }
}

