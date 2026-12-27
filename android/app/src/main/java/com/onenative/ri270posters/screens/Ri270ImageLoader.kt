package com.onenative.ri270posters.screens

import android.net.Uri
import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import androidx.lifecycle.viewModelScope
import androidx.lifecycle.viewmodel.initializer
import androidx.lifecycle.viewmodel.viewModelFactory
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.flowOn
import kotlinx.coroutines.launch

class Ri270ImageLoader(
    val url: Uri
) : ViewModel() {
    private val _image = MutableStateFlow<UIImage?>(null)
    val image: StateFlow<UIImage?> = _image.asStateFlow()
    fun setImage(value: UIImage?) { _image.value = value }
    var cancellable: Job? = null
    fun load() {
        if (!(_image.value == null)) {
            return
        }
        cancellable?.cancel()
        cancellable = viewModelScope.launch {
            Ri270ImageService.shared.fetchImage(url)
                .flowOn(Dispatchers.Default)
                .collect { _image.value = it }
        }
    }

    companion object {
        fun factory(url: Uri): ViewModelProvider.Factory = viewModelFactory {
            initializer { Ri270ImageLoader(url = url) }
        }
    }
}
