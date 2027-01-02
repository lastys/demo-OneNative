package com.onenative.countriesswiftui.screens

interface PushTokenWebRepository : WebRepository {
    suspend fun register(devicePushToken: ByteArray)
}

data class RealPushTokenWebRepository(override val session: URLSession, override val baseURL: String) : PushTokenWebRepository {
    constructor(session: URLSession) : this(session = session, baseURL = "https://your-server.com/api/push-token")
    override suspend fun register(devicePushToken: ByteArray) {

    }
}

