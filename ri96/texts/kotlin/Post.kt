package com.onenative.texts.screens

data class Post(val text: String, val author: String? = null) {
    val length: Int
        get() = text.count()
    val units: Int
        get() = text.utf16.count()
    val isLong: Boolean
        get() = text.count() > 10
    val authorLength: Int
        get() = author?.count() ?: 0
    val teaser: String
        get() = if (text.count() > 2) text.take(2) + "..." else text
    val ending: String
        get() = text.takeLast(2)
    val rest: String
        get() = text.drop(1)
    val cut: String
        get() = text.dropLast(2)
    val words: List<Int>
        get() = text.split(" ").filter { it.isNotEmpty() }.map { it.count() }
    val longest: Int
        get() = text.split(" ").map { it.count() }.maxOrNull() ?: 0
    val afterTwo: String
        get() {
            if (!(text.count() >= 2)) { return "" }
            val at = text.index(0, characters = 2)
            return text.substring(at)
        }
    val allButOne: String
        get() {
            if (!(!text.isEmpty())) { return "" }
            val at = text.index(0, characters = text.count() - 1)
            return text.substring(0, at)
        }
    val third: String
        get() {
            val at = text.index(0, characters = 3).takeIf { it <= text.length } ?: return "none"
            return text.substring(0, at)
        }
    val initials: String
        get() = text.split(" ").filter { it.isNotEmpty() }.map { it.take(1) }.joinToString("")
}

