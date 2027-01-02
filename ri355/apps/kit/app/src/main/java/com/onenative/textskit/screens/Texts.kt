package com.onenative.textskit.screens

import com.onenative.textskit.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

data class Note(val id: Int, val text: String, val strict: String?) {
    companion object {
        /** Swift `init(id: Int, data: Data)`: the constructor is the memberwise one, so the init is a factory call sites spell the same way. */
        operator fun invoke(id: Int, data: ByteArray): Note {
            val selfId: Int
            val selfText: String
            val selfStrict: String?
            selfId = id
            selfText = swiftUtf8(data)
            selfStrict = swiftUtf8OrNull(data)
            return Note(id = selfId, text = selfText, strict = selfStrict)
        }
    }
}

data class Title(val title: String) {
    companion object {
        /** Swift `init?(data: Data)`: the constructor is the memberwise one, so the init is a factory call sites spell the same way. */
        operator fun invoke(data: ByteArray): Title? {
            var selfTitle: String
            val title = swiftUtf8OrNull(data)
            if (title == null) {
                return null
            }
            selfTitle = title
            return Title(title = selfTitle)
        }
    }
}

sealed class Body {
    data class raw(val value: ByteArray) : Body()
    object none  : Body()

    val text: String
        get() {
            return when (this) {
                is Body.raw -> {
                    val data = (this as Body.raw).value
                    swiftUtf8(data)
                }
                Body.none -> "-"
            }
        }
}

val ByteArray.strictText: String?
    get() = swiftUtf8OrNull(this)
val ByteArray.anyText: String
    get() = swiftUtf8(this)

data class Texts(val last: ByteArray? = null) {
    fun any(data: ByteArray): String {
        return swiftUtf8(data)
    }
    fun strict(data: ByteArray): String {
        return swiftUtf8OrNull(data) ?: "nil"
    }
    fun bytes(bytes: List<Int>): String {
        return swiftUtf8(bytes) + "/" + (swiftUtf8OrNull(bytes) ?: "nil")
    }
    fun first(data: ByteArray): String {
        return swiftUtf8(data.take(2))
    }
    fun guarded(data: ByteArray): Int {
        val text = swiftUtf8OrNull(data)
        if (text == null) {
            return -1
        }
        return text.count
    }
    fun bound(data: ByteArray): String {
        run {
            val text = swiftUtf8OrNull(data)
            if (text != null && !text.isEmpty()) {
                return text
            }
        }
        return "none"
    }
    fun lines(data: ByteArray): String {
        return swiftUtf8(data).trim().uppercase()
    }
    fun all(rows: List<ByteArray>): String {
        return rows.mapNotNull { swiftUtf8OrNull(it) }.joinToString("+")
    }
    fun anyAll(rows: List<ByteArray>): String {
        return rows.map { swiftUtf8(it) }.joinToString("+")
    }
    fun lastText(): String {
        return last?.let() { swiftUtf8OrNull(it) } ?: "nil"
    }
    fun inText(data: ByteArray): String {
        return "got ${swiftUtf8(data)}"
    }
    fun report(): List<String> {
        val rows: List<ByteArray> = listOf(Data(listOf(72, 101, 108, 108, 111)), Data(listOf(0xC3, 0x9C, 0x6E, 0xC3, 0xAF)), Data(listOf(0xF0, 0x9F, 0x91, 0x8D, 0xF0, 0x9F, 0x8F, 0xBD)), Data(listOf(0xE1, 0x9E, 0x9F, 0xE1, 0x9E, 0xBD)), Data(listOf(0x61, 0xFF, 0x62)), Data(listOf(0x61, 0xF0, 0x9F, 0x91)), Data(listOf(0xED, 0xA0, 0x80, 0x62)), Data(listOf(0xEF, 0xBB, 0xBF, 0x48, 0x69)), Data(listOf(0x20, 0x61, 0x62, 0x20)), Data(listOf(0x63, 0x61, 0x66, 0xE9)))
        var lines: MutableList<String> = mutableListOf()
        for ((index, data) in rows.withIndex()) {
            val note = Note(id = index, data = data)
            lines.add("${index} any=${any(data)} strict=${strict(data)} count=${guarded(data)} bound=${bound(data)} first=${first(data)} lines=${lines_(data)}")
            lines.add("${index} note=${note.text}|${note.strict ?: "nil"} title=${Title(data = data)?.title ?: "nil"} body=${Body.raw(data).text} data=${data.anyText}|${data.strictText ?: "nil"} ${inText(data)}")
        }
        lines.add("all=" + all(rows))
        lines.add("anyAll=" + anyAll(rows))
        lines.add("bytes=" + bytes(listOf(0x48, 0xC3, 0xA9)) + " " + bytes(listOf(0x48, 0xC3)))
        lines.add("last=" + lastText() + " " + Texts(last = rows[0]).lastText() + " " + Texts(last = rows[4]).lastText())
        lines.add("greeting=" + Texts.greeting)
        return lines
    }
    fun lines_(data: ByteArray): String {
        return lines(data)
    }
    companion object {
        val greeting = swiftUtf8(byteArrayOf(72, 105))
    }
}

