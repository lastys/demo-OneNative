package com.onenative.fcd10in.screens

import android.net.Uri
import androidx.lifecycle.ViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

class ShopRouter : ViewModel() {
    private val _lastHandledURL = MutableStateFlow<String>("")
    val lastHandledURL: StateFlow<String> = _lastHandledURL.asStateFlow()
    fun setLastHandledURL(value: String) { _lastHandledURL.value = value }
    fun handle(url: Uri) {
        _lastHandledURL.value = url.toString()
    }
}
