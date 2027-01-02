package com.onenative.headersui.screens

data class NamesAPI(val base: String, val session: URLSession = URLSession.shared) {
    suspend fun send(name: String, path: String): Int {
        var request = URLRequest(url = swiftUrl(base + path)!!)
        request.setValue("Bearer ${name}", "Authorization")
        request.setValue(name, "X-Device-Name")
        val (_, response) = session.data(request)
        return (response as? HTTPURLResponse)?.statusCode ?: 0
    }
}

