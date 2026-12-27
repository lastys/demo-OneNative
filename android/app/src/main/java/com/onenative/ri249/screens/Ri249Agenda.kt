package com.onenative.ri249.screens

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch

class Ri249Agenda : ViewModel() {
    private val _message = MutableStateFlow<String>("Nothing yet")
    val message: StateFlow<String> = _message.asStateFlow()
    fun setMessage(value: String) { _message.value = value }
    val store: EKEventStore = EKEventStore()
    fun ask() {
        store.requestAccess(EKEntityType.event) { granted, _ ->
            viewModelScope.launch(Dispatchers.Main) {
                _message.value = if (granted) "Calendar access: yes" else "Calendar access: no"
            }
        }
    }
    fun countToday() {
        if (!(EKEventStore.authorizationStatus(EKEntityType.event) == EKAuthorizationStatus.fullAccess || EKEventStore.authorizationStatus(EKEntityType.event) == EKAuthorizationStatus.authorized)) {
            _message.value = "No calendar access"
            return
        }
        val today = store.predicateForEvents(java.util.Date(), java.util.Date(java.util.Date().time + 86400 * 1000L), null)
        _message.value = "Events in the next day: ${store.events(today).size}"
    }
}
