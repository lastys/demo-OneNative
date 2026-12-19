package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

sealed class MessageListCellItem {
    data class message(val model: MessageItemModel) : MessageListCellItem()
    data class singleGroupMessage(val model: MessageItemModel) : MessageListCellItem()
    data class messageGroup(val name: String, val totalCount: Int, val messages: List<MessageItemModel>) : MessageListCellItem()
}

// ONENATIVE-REVIEW (confidence: low): not translated — the `switch` case `.message(let model)` binds values in a way that can't be mapped; also not translatable as an expression tree: several patterns that bind values. Original Swift:
// var identity: String {
//     switch self {
//     case .message(let model), .singleGroupMessage(let model):
//         return "list_\(model.id)_\(model.createDate?.timeInterval ?? 0)"
//     case .messageGroup(_, _, let messages):
//         return "group_\(messages.first?.group ?? "default".localized)_\(messages.first?.createDate?.timeInterval ?? 0)"
//     }
// }
val MessageListCellItem.identity: String
    get() = TODO("Port from Swift: identity")

data class MessageSection(var header: String, var messages: List<MessageListCellItem>)

val MessageSection.items: List<MessageListCellItem>
    get() = this.messages
val MessageSection.identity: String
    get() = header

