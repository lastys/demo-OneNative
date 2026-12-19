package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class MessageListCellDateStyle {
    relative,
    exact
}

class MessageItemModel(message: Message) {
    var id: String = ""
    var group: String? = null
    var attributedText: NSAttributedString? = null
    var dateText: String? = null
    var image: String? = null
    var createDate: java.util.Date? = null
    var expireDate: java.util.Date? = null
    var dateStyle: MessageListCellDateStyle = MessageListCellDateStyle.relative
        set(value) {
            field = value
            dateStyleDidSet()
        }
    private fun dateStyleDidSet() {
        var dateText: String?
        when (val subject0 = dateStyle) {
            MessageListCellDateStyle.relative -> {
                dateText = createDate?.agoFormatString()
            }
            MessageListCellDateStyle.exact -> {
                dateText = createDate?.formatString(format = "yyyy-MM-dd HH:mm")
            }
        }
        run {
            val expireDate = expireDate
            if (expireDate != null) {
                dateText = listOf(dateText, expireDate.expiryTimeSinceNow).mapNotNull { it }.joinToString(" · ")
            }
        }
        this.dateText = dateText
    }
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: 'val' cannot be reassigned. Original Kotlin as generated:
    // init {
    // this.id = message.id
    // this.group = message.group
    // val title = message.title ?: ""
    // val subtitle = message.subtitle ?: ""
    // val body = message.body ?: ""
    // val url = message.url ?: ""
    // val text: NSMutableAttributedString
    // if (message.type == Message.BodyType.markdown) {
    // text = NSMutableAttributedString(attributedString = MarkdownParser().parse(body))
    // } else {
    // text = NSMutableAttributedString(string = body, attributes = mapOf(NSAttributedString.Key.font to UIFont.preferredFont(ofSize = 14), NSAttributedString.Key.foregroundColor to BKColor.grey.darken4))
    // }
    // if (subtitle.count > 0) {
    // text = text.toMutableList().also { updated -> updated.add(0, NSAttributedString(string = "\n", attributes = mapOf(NSAttributedString.Key.font to UIFont.systemFont(ofSize = 6, weight = UIFont.Weight.medium)))) }
    // text = text.toMutableList().also { updated -> updated.add(0, NSAttributedString(string = subtitle + "\n", attributes = mapOf(NSAttributedString.Key.font to UIFont.preferredFont(ofSize = 16, weight = UIFont.Weight.medium), NSAttributedString.Key.foregroundColor to BKColor.grey.darken4))) }
    // }
    // if (title.count > 0) {
    // text = text.toMutableList().also { updated -> updated.add(0, NSAttributedString(string = "\n", attributes = mapOf(NSAttributedString.Key.font to UIFont.systemFont(ofSize = 6, weight = UIFont.Weight.medium)))) }
    // text = text.toMutableList().also { updated -> updated.add(0, NSAttributedString(string = title + "\n", attributes = mapOf(NSAttributedString.Key.font to UIFont.preferredFont(ofSize = 16, weight = UIFont.Weight.medium), NSAttributedString.Key.foregroundColor to BKColor.grey.darken4))) }
    // }
    // if (url.count > 0) {
    // text.append(NSAttributedString(string = "\n ", attributes = mapOf(NSAttributedString.Key.font to UIFont.systemFont(ofSize = 8, weight = UIFont.Weight.medium))))
    // text.append(NSAttributedString(string = "\n${url}", attributes = mapOf(NSAttributedString.Key.font to UIFont.preferredFont(ofSize = 14), NSAttributedString.Key.foregroundColor to BKColor.grey.darken4, NSAttributedString.Key.link to url)))
    // }
    // this.attributedText = text
    // this.createDate = message.createDate
    // this.expireDate = message.expireDate
    // this.image = message.image
    // try {
    // } finally {
    // this.dateStyle = MessageListCellDateStyle.relative
    // }
    // }
    init { }
}

