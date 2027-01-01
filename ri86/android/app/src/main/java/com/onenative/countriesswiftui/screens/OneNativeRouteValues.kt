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

    /** The route of a value's type: its name, first letter lower (`DBModel_Country` is `dBModel_Country`), as the destination is declared. */
    fun route(value: Any): String = value::class.simpleName.orEmpty().replaceFirstChar { it.lowercase() }
}
