package com.onenative.swiftuiforms.screens

import androidx.lifecycle.ViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

class AlertModel : ViewModel() {
    private val _failed = MutableStateFlow<Boolean>(false)
    val failed: StateFlow<Boolean> = _failed.asStateFlow()
    private val _message = MutableStateFlow<String?>(null)
    val message: StateFlow<String?> = _message.asStateFlow()
    fun setFailed(value: Boolean) { _failed.value = value }
    fun setMessage(value: String?) { _message.value = value }
    fun fail() {
        _message.value = "Could not save"
        _failed.value = true
    }
}
