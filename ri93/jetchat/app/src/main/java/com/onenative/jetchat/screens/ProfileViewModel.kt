package com.onenative.jetchat.screens

import androidx.lifecycle.ViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

class ProfileViewModel : ViewModel() {
    private val _userData = MutableStateFlow<ProfileScreenState?>(null)
    val userData: StateFlow<ProfileScreenState?> = _userData.asStateFlow()
    fun setUserData(value: ProfileScreenState?) { _userData.value = value }
    var userId: String = ""
    fun setUserId(newUserId: String?) {
        if (newUserId != userId) {
            userId = newUserId ?: meProfile.userId
        }
        _userData.value = if (userId == meProfile.userId || userId == meProfile.displayName) meProfile else colleagueProfile
    }
}
