package com.onenative.ri249.screens

// onenative:compiler-checked
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.rememberUpdatedState

private class Ri249NumberPicker(private val numberBinding: OneNativeBinding<String>) {
    var number: String
        get() = numberBinding.value
        set(value) { numberBinding.value = value }
    val coordinator by lazy { Coordinator(this) }
    fun makeUIViewController(): CNContactPickerViewController {
        val picker = CNContactPickerViewController()
        picker.delegate = coordinator
        picker.displayedPropertyKeys = listOf(CNContactPhoneNumbersKey)
        return picker
    }

    class Coordinator(val parent: Ri249NumberPicker) : CNContactPickerDelegate, CNContactPropertyPickerDelegate {
        override fun contactPickerDidSelectContactProperty(picker: CNContactPickerViewController, contactProperty: CNContactProperty) {
            val phone = contactProperty.value as? CNPhoneNumber
            if (phone != null) {
                parent.number = "${contactProperty.contact.givenName}: ${phone.stringValue}"
            }
        }
        override fun contactPickerDidCancel(picker: CNContactPickerViewController) {
            parent.number = "Cancelled"
        }
    }
}

/** `Ri249NumberPicker` (Ri249Pickers.swift): it opens the other app, and calls [onDismissRequest] when the user is back. */
@Composable
fun Ri249NumberPickerScreen(number: String, onNumberChange: (String) -> Unit, onDismissRequest: (() -> Unit)? = null) {
    val numberNow by rememberUpdatedState(number)
    val numberChange by rememberUpdatedState(onNumberChange)
    OneNativeSystemScreen(onDismissRequest ?: {}) {
        Ri249NumberPicker(OneNativeBinding({ numberNow }, { numberChange(it) })).makeUIViewController()
    }
}
