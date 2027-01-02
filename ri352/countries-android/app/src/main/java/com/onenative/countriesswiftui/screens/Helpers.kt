package com.onenative.countriesswiftui.screens

import kotlinx.coroutines.flow.take
val ProcessInfo.isRunningTests: Boolean
    get() = environment["XCTestConfigurationFilePath"] != null

fun String.localized(locale: java.util.Locale): String {
    val localeId = locale.shortIdentifier
            // the .lproj bundle of a locale is the resources Android resolves by locale: the fallback is the lookup
    return localizedText(this)
}

val java.util.Locale.shortIdentifier: String
    get() = identifier.take(2)


class Inspection<V> {
    val notice = kotlinx.coroutines.flow.MutableSharedFlow<Long>(extraBufferCapacity = 64)
    var callbacks = mutableMapOf<Long, (V) -> Unit>()
    fun visit(view: V, line: Long) {
        (callbacks.remove(line))?.let { callback ->
            callback(view)
        }
    }
}

val Locale_backendDefault: java.util.Locale
    get() = java.util.Locale.forLanguageTag("en")

