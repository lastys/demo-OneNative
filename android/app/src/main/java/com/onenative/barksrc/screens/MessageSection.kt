package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

sealed class MessageListCellItem {
    data class message(val model: MessageItemModel) : MessageListCellItem()
    data class messageGroup(val name: String, val totalCount: Int, val messages: List<MessageItemModel>) : MessageListCellItem()
}

val MessageListCellItem.identity: String
    get() {
        return when (this) {
            is MessageListCellItem.message -> {
                val model = (this as MessageListCellItem.message).model
                "list_${model.id}_${model.createDate?.timeInterval ?: 0}"
            }
            is MessageListCellItem.messageGroup -> {
                val messages = (this as MessageListCellItem.messageGroup).messages
                "group_${messages.firstOrNull()?.group ?: "default".localized}_${messages.firstOrNull()?.createDate?.timeInterval ?: 0}"
            }
        }
    }

data class MessageSection(var header: String, var messages: List<MessageListCellItem>)

val MessageSection.items: List<MessageListCellItem>
    get() = this.messages
val MessageSection.identity: String
    get() = header

