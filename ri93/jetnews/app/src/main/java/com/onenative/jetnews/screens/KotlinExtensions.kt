package com.onenative.jetnews.screens

// ONENATIVE-REVIEW (confidence: low): not translated — the body uses an array `insert`/`remove(at:)`. Original Swift:
// func addOrRemove(_ element: Element) -> Set<Element> {
//     var copy = self
//     if (!copy.insert(element).inserted) {
//         copy.remove(element)
//     }
//     return copy
// }
fun <Element> Set<Element>.addOrRemove(element: Element): Set<Element> {
    TODO("Port from Swift: addOrRemove")
}

data class IllegalArgumentException(override val message: String? = null) : Exception()

data class IllegalStateException(override val message: String? = null) : Exception()

