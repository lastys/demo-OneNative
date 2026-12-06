package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

sealed class BarkApi {
    data class ping(val baseURL: String?) : BarkApi()
    data class register(val address: String, val key: String?, val devicetoken: String) : BarkApi()
}

val BarkApi.baseURL: android.net.Uri
    get() {
        when (this) {
            is BarkApi.ping -> {
                val urlStr = this.baseURL
                run {
                    val url = urlOrNull(urlStr ?: "")
                    if (url != null) {
                        return url
                    }
                }
            }
            is BarkApi.register -> {
                val address = this.address
                run {
                    val url = urlOrNull(address)
                    if (url != null) {
                        return url
                    }
                }
            }
        }
        return urlOrNull(ServerManager.shared.currentServer.address)!!
    }
val BarkApi.parameters: Map<String, Any>?
    get() {
        when (this) {
            is BarkApi.register -> {
                val key = (this as BarkApi.register).key
                val devicetoken = (this as BarkApi.register).devicetoken
                val deviceType = "ios"
                var params: MutableMap<String, Any> = mutableMapOf("devicetoken" to devicetoken, "device_type" to deviceType)
                key?.let { key ->
                params["key"] = key
                }
                return params
            }
            else -> {
                return null
            }
        }
    }
val BarkApi.path: String
    get() {
        return when (this) {
            is BarkApi.ping -> "/ping"
            is BarkApi.register -> "/register"
        }
    }
fun BarkApi.request(): kotlinx.coroutines.flow.Flow<HttpResponse> =
    Http.send(HttpRequest(baseURL.toString(), path, HttpMethod.GET, parameters ?: emptyMap()))

