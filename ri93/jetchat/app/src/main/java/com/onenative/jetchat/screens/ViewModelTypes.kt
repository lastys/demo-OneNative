package com.onenative.jetchat.screens

data class ProfileScreenState(val userId: String, val photo: String? = null, val name: String, val status: String, val displayName: String, val position: String, val twitter: String = "", val timeZone: String? = null, val commonChannels: String? = null) {
    fun isMe(): Boolean {
        return userId == meProfile.userId
    }
}

