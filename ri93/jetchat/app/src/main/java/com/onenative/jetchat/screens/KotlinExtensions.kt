package com.onenative.jetchat.screens

fun <Element> List<Element>.getOrNull(index: Int): Element? {
    return if (indices.contains(index)) this[index] else null
}

fun String.removePrefix(prefix: String): String {
    return if (startsWith(prefix)) String(dropFirst(prefix.count())) else this
}
fun String.removeSuffix(suffix: String): String {
    return if (endsWith(suffix)) String(dropLast(suffix.count())) else this
}

// ONENATIVE-REVIEW (confidence: low): not translated — part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding). Original Swift:
// var isBlank: Bool {
//     trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
// }
val String.isBlank: Boolean
    get() = TODO("Port from Swift: isBlank")
fun String.isNotBlank(): Boolean {
    return !isBlank
}

fun <Element> List<Element>.toMutableStateList(): List<Element> {
    return this
}

