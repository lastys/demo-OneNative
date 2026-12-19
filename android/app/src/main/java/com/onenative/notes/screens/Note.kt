package com.onenative.notes.screens

data class Note(val title: String, val body: String) {
    val id = java.util.UUID.randomUUID()
}

