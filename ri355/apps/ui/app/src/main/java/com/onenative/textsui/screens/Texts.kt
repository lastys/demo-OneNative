package com.onenative.textsui.screens

data class Note(val id: Int, val text: String, val strict: String?) {
    constructor(id: Int, data: ByteArray) : this(id = id, text = swiftUtf8(data), strict = swiftUtf8OrNull(data))
}

data class Title(val title: String) {
    companion object {
        operator fun invoke(data: ByteArray): Title? {
            var selfTitle: String
            val title = swiftUtf8OrNull(data) ?: return null
                    selfTitle = title
            return Title(title = selfTitle)
        }
    }
}

sealed class Body {
    data class raw(val value: ByteArray) : Body()
    object none : Body()

    val text: String
        get() {
            return when {
                this is Body.raw -> {
                    val data = (this as Body.raw).value
                    swiftUtf8(data)
                }
                this == Body.none -> "-"
                else -> throw IllegalStateException("unreachable")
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
        val text = swiftUtf8OrNull(data) ?: return -1
        return text.count()
    }
    fun bound(data: ByteArray): String {
        val text = swiftUtf8OrNull(data)
        if (text != null && (!text.isEmpty())) {
                    return text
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
        return last?.let { swiftUtf8OrNull(it) } ?: "nil"
    }
    fun inText(data: ByteArray): String {
        return "got ${swiftUtf8(data)}"
    }
    fun report(): List<String> {
        val rows: List<ByteArray> = listOf(byteArrayOf(72, 101, 108, 108, 111), byteArrayOf((0xC3).toByte(), (0x9C).toByte(), (0x6E).toByte(), (0xC3).toByte(), (0xAF).toByte()), byteArrayOf((0xF0).toByte(), (0x9F).toByte(), (0x91).toByte(), (0x8D).toByte(), (0xF0).toByte(), (0x9F).toByte(), (0x8F).toByte(), (0xBD).toByte()), byteArrayOf((0xE1).toByte(), (0x9E).toByte(), (0x9F).toByte(), (0xE1).toByte(), (0x9E).toByte(), (0xBD).toByte()), byteArrayOf((0x61).toByte(), (0xFF).toByte(), (0x62).toByte()), byteArrayOf((0x61).toByte(), (0xF0).toByte(), (0x9F).toByte(), (0x91).toByte()), byteArrayOf((0xED).toByte(), (0xA0).toByte(), (0x80).toByte(), (0x62).toByte()), byteArrayOf((0xEF).toByte(), (0xBB).toByte(), (0xBF).toByte(), (0x48).toByte(), (0x69).toByte()), byteArrayOf((0x20).toByte(), (0x61).toByte(), (0x62).toByte(), (0x20).toByte()), byteArrayOf((0x63).toByte(), (0x61).toByte(), (0x66).toByte(), (0xE9).toByte()))
        var lines: List<String> = emptyList()
        for ((index, data) in rows.withIndex()) {
            val note = Note(id = index, data = data)
            lines += "${index} any=${any(data)} strict=${strict(data)} count=${guarded(data)} bound=${bound(data)} first=${first(data)} lines=${lines_(data)}"
            lines += "${index} note=${note.text}|${note.strict ?: "nil"} title=${Title(data = data)?.title ?: "nil"} body=${Body.raw(data).text} data=${data.anyText}|${data.strictText ?: "nil"} ${inText(data)}"
        }
        lines += "all=" + all(rows)
        lines += "anyAll=" + anyAll(rows)
        lines += "bytes=" + bytes(listOf(0x48, 0xC3, 0xA9)) + " " + bytes(listOf(0x48, 0xC3))
        lines += "last=" + lastText() + " " + Texts(last = rows[0]).lastText() + " " + Texts(last = rows[4]).lastText()
        lines += "greeting=" + Texts.greeting
        return lines
    }
    fun lines_(data: ByteArray): String {
        return lines(data)
    }
    companion object {
        val greeting = swiftUtf8(byteArrayOf(72, 105))
    }
}

