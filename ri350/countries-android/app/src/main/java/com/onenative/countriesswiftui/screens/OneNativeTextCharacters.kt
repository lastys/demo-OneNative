// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

/*
 * Swift counts the characters a reader sees: an emoji with a skin tone is one. Kotlin's `length`, and its own `count()` and `take(n)`, count UTF-16 units: that emoji is four.
 * These have the names of Kotlin's own, so a call in this app counts as the Swift it was written in does. `length`, `substring` and an index still count UTF-16 units.
 * What is one character follows the Unicode version of the device: before Android 8 an emoji with a skin tone is two.
 */

/** Swift's `text.count`. */
fun CharSequence.count(): Int = if (isOneUnitEach(this)) length else characterEnds(this).size

/** Swift's `text.utf16`, whose `count` is Kotlin's `length`. */
val String.utf16: CharArray get() = toCharArray()

/** Swift's `text.prefix(n)`. */
fun String.take(n: Int): String = substring(0, endOf(n))

/** Swift's `text.dropFirst(n)`. */
fun String.drop(n: Int): String = substring(endOf(n))

/** Swift's `text.suffix(n)`. */
fun String.takeLast(n: Int): String = drop((count() - atLeastZero(n)).coerceAtLeast(0))

/** Swift's `text.dropLast(n)`. */
fun String.dropLast(n: Int): String = take((count() - atLeastZero(n)).coerceAtLeast(0))

/** Swift's `text.index(from, offsetBy: characters)`, as the place in `length`'s units that `substring` takes. Past either end it is outside the text, where Swift stops the app. */
fun String.index(from: Int, characters: Int): Int {
    if (isOneUnitEach(this)) return from + characters
    val starts = listOf(0) + characterEnds(this)
    val to = starts.indexOfFirst { it >= from }.let { if (it < 0) starts.size else it } + characters
    return if (to < 0) to else starts.getOrElse(to) { length + to - starts.lastIndex }
}

/** Nothing below U+0300 joins the character before it, but for the line feed after a carriage return. */
private fun isOneUnitEach(text: CharSequence): Boolean = text.all { it < '\u0300' && it != '\r' }

/** Where the first [n] characters end, or the text does. */
private fun String.endOf(n: Int): Int = index(0, characters = atLeastZero(n).coerceAtMost(length)).coerceAtMost(length)

private fun characterEnds(text: CharSequence): List<Int> {
    val characters = java.text.BreakIterator.getCharacterInstance(java.util.Locale.ROOT)
    characters.setText(text.toString())
    return generateSequence { characters.next().takeIf { it != java.text.BreakIterator.DONE } }.toList()
}

private fun atLeastZero(n: Int): Int = n.also { require(it >= 0) { "$it characters" } }
