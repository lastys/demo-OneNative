// onenative:generated-runtime
package com.onenative.countriesswiftui.screens

/** The values of the links by a type Navigation Compose cannot serialize, by the key their route carries (remaining-issues 26). */
object OneNativeRouteValues {
    private val values = java.util.concurrent.ConcurrentHashMap<String, Any>()
    private val next = java.util.concurrent.atomic.AtomicLong()

    fun put(value: Any): String {
        val key = next.incrementAndGet().toString()
        values[key] = value
        return key
    }

    @Suppress("UNCHECKED_CAST")
    fun <T> get(key: String?): T = values[key] as T

    /** The route of a value's type as the destination is declared: its name's letters and digits, first letter lower (`DBModel_Country`, Swift's `DBModel.Country`, is `dBModelCountry`). */
    fun route(value: Any): String = value::class.simpleName.orEmpty().filter { it.isLetterOrDigit() }.replaceFirstChar { it.lowercase() }
}
