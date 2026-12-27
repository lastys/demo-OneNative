// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

enum class SortOrder { forward, reverse }

/** Foundation's `KeyPathComparator`: compares two values by one of their properties. A null comes last, as in Swift, and first when the order is reversed. */
data class KeyPathComparator<T>(val keyPath: (T) -> Any?, var order: SortOrder = SortOrder.forward) : Comparator<T> {
    @Suppress("UNCHECKED_CAST")
    override fun compare(a: T, b: T): Int {
        val result = compareValuesBy(a, b, nullsLast(Comparator<Any> { x, y -> (x as Comparable<Any>).compareTo(y) }), keyPath)
        return if (order == SortOrder.forward) result else -result
    }
}

/** Swift's `sorted(using:)` with a list of comparators: a later one decides between two that the ones before it find equal. */
fun <T> Iterable<T>.sortedUsing(comparators: List<Comparator<T>>): List<T> =
    sortedWith { a, b -> comparators.firstNotNullOfOrNull { c -> c.compare(a, b).takeIf { it != 0 } } ?: 0 }

fun <T> Iterable<T>.sortedUsing(comparator: Comparator<T>): List<T> = sortedWith(comparator)
