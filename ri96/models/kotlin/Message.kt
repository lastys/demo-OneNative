package com.onenative.models.screens

enum class Kind(val rawValue: String) {
    plain("plain"),
    markdown("markdown")
}

data class Server(val address: String, val name: String? = null) {
    val host: String
        get() = android.net.Uri.parse(address).host ?: ""
    val displayName: String
        get() {
            val nameValue = name
            if (nameValue != null && (!nameValue.isEmpty())) {
                        return nameValue
                    }
                    return host
        }
    val clean: String
        get() = address.trim('/')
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

