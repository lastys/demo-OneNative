package com.onenative.ri249.screens

// onenative:compiler-checked
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.rememberUpdatedState

private class Ri249ContactPicker(private val nameBinding: OneNativeBinding<String>) {
    var name: String
        get() = nameBinding.value
        set(value) { nameBinding.value = value }
    val coordinator by lazy { Coordinator(this) }
    fun makeUIViewController(): CNContactPickerViewController {
        val picker = CNContactPickerViewController()
        picker.delegate = coordinator
        return picker
    }

    class Coordinator(val parent: Ri249ContactPicker) : CNContactPickerDelegate {
        override fun contactPickerDidSelect(picker: CNContactPickerViewController, contact: CNContact) {
            parent.name = "${contact.givenName} ${contact.familyName}, ${contact.phoneNumbers.size} numbers"
        }
        override fun contactPickerDidCancel(picker: CNContactPickerViewController) {
            parent.name = "Cancelled"
        }
    }
}

/** `Ri249ContactPicker` (Ri249Pickers.swift): it opens the other app, and calls [onDismissRequest] when the user is back. */
@Composable
fun Ri249ContactPickerScreen(name: String, onNameChange: (String) -> Unit, onDismissRequest: (() -> Unit)? = null) {
    val nameNow by rememberUpdatedState(name)
    val nameChange by rememberUpdatedState(onNameChange)
    OneNativeSystemScreen(onDismissRequest ?: {}) {
        Ri249ContactPicker(OneNativeBinding({ nameNow }, { nameChange(it) })).makeUIViewController()
    }
}
