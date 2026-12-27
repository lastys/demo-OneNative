package com.onenative.ri249.screens

import kotlinx.coroutines.flow.map
import kotlinx.coroutines.flow.catch
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch

class Ri249ContactBook : ViewModel() {
    private val _message = MutableStateFlow<String>("Nothing yet")
    val message: StateFlow<String> = _message.asStateFlow()
    private val _count = MutableStateFlow<Int>(0)
    val count: StateFlow<Int> = _count.asStateFlow()
    fun setMessage(value: String) { _message.value = value }
    fun setCount(value: Int) { _count.value = value }
    val store: CNContactStore = CNContactStore()
    fun ask() {
        store.requestAccess(CNEntityType.contacts) { granted, _ ->
            viewModelScope.launch(Dispatchers.Main) {
                _message.value = if (granted) "Access: yes" else "Access: no"
            }
        }
    }
    fun countTests() {
        try {
            val found = store.unifiedContacts(CNContact.predicateForContacts("Ri249"), listOf(CNContactGivenNameKey, CNContactFamilyNameKey, CNContactPhoneNumbersKey))
            _count.value = found.size
            _message.value = found.map { "${it.givenName} ${it.familyName} ${it.phoneNumbers.size} numbers" }.joinToString(", ")
        } catch (error: Exception) {
            _message.value = "Count failed: ${error.message ?: error.toString()}"
        }
    }
    fun add() {
        val contact = CNMutableContact()
        contact.givenName = "Ri249"
        contact.familyName = "Tester"
        contact.phoneNumbers = listOf(CNLabeledPhoneNumber(CNLabelPhoneNumberMobile, CNPhoneNumber("+15550100")))
        contact.emailAddresses = listOf(CNLabeledText(CNLabelHome, "ri249@example.com"))
        val request = CNSaveRequest()
        request.add(contact, null)
        try {
            store.execute(request)
            _message.value = "Saved, identifier set: ${!contact.identifier.isEmpty()}"
        } catch (error: Exception) {
            _message.value = "Save failed: ${error.message ?: error.toString()}"
        }
    }
    fun rename() {
        try {
            val found = store.unifiedContacts(CNContact.predicateForContacts("Ri249"), listOf(CNContactGivenNameKey, CNContactFamilyNameKey))
            val first = found.firstOrNull()
            if (first == null) {
                _message.value = "No Ri249 contact"
                return
            }
            val mutable = first.mutableCopy()
            if (mutable == null) {
                _message.value = "No Ri249 contact"
                return
            }
            mutable.familyName = "Renamed"
            val request = CNSaveRequest()
            request.update(mutable)
            store.execute(request)
            _message.value = "Renamed"
        } catch (error: Exception) {
            _message.value = "Rename failed: ${error.message ?: error.toString()}"
        }
    }
    fun removeAll() {
        try {
            val found = store.unifiedContacts(CNContact.predicateForContacts("Ri249"), listOf(CNContactGivenNameKey))
            val request = CNSaveRequest()
            for (contact in found) {
                request.delete(contact.mutableCopy()!!)
            }
            store.execute(request)
            _message.value = "Deleted ${found.size}"
        } catch (error: Exception) {
            _message.value = "Delete failed: ${error.message ?: error.toString()}"
        }
    }
}
