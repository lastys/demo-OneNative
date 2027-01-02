package com.onenative.headersui.screens

import kotlinx.coroutines.flow.catch
import androidx.lifecycle.ViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

class NamesModel : ViewModel() {
    private val _sent = MutableStateFlow<String>("sending")
    val sent: StateFlow<String> = _sent.asStateFlow()
    fun setSent(value: String) { _sent.value = value }
    suspend fun send() {
        val api = NamesAPI(base = "http://10.0.2.2:8354")
        try {
            val first = api.send(name = "Ünïcödé", path = "/app/accents")
            val second = api.send(name = "Visal’s iPhone", path = "/app/quote")
            val third = api.send(name = "👍🏽👍🏽👍🏽", path = "/app/emoji")
            _sent.value = "sent $first $second $third"
        } catch (error: Exception) {
            _sent.value = "failed"
        }
    }
}
