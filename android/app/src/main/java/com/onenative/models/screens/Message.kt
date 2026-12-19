package com.onenative.models.screens

enum class Kind(val rawValue: String) {
    plain("plain"),
    markdown("markdown")
}

data class Message(val id: String = java.util.UUID.randomUUID().toString(), val title: String? = null, val radius: Float = 12.0f, val scale: Double = 2.0, val kindRaw: String = "plain") {
    val kind: Kind
        get() {
            val raw = kindRaw
            return Kind.values().firstOrNull { it.rawValue == raw } ?: Kind.plain
        }
    val isLong: Boolean
        get() = (title ?: "").count() > 10
}

