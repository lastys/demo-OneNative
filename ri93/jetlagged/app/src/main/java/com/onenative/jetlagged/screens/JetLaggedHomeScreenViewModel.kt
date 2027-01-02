package com.onenative.jetlagged.screens

import androidx.lifecycle.ViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

class JetLaggedHomeScreenViewModel : ViewModel() {
    private val _uiState = MutableStateFlow<JetLaggedHomeScreenState>(JetLaggedHomeScreenState())
    val uiState: StateFlow<JetLaggedHomeScreenState> = _uiState.asStateFlow()
    fun setUiState(value: JetLaggedHomeScreenState) { _uiState.value = value }
}
