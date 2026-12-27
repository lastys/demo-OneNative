package com.onenative.swiftuiforms.screens

import kotlinx.coroutines.flow.filter
import kotlinx.coroutines.flow.catch
import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.FlowPreview
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.flow.combine
import kotlinx.coroutines.flow.debounce
import kotlinx.coroutines.flow.distinctUntilChanged
import kotlinx.coroutines.flow.map
import kotlinx.coroutines.launch

@OptIn(FlowPreview::class)
class FeedModel : ViewModel() {
    private val _rows = MutableStateFlow<List<String>>(emptyList())
    val rows: StateFlow<List<String>> = _rows.asStateFlow()
    private val _query = MutableStateFlow<String>("")
    val query: StateFlow<String> = _query.asStateFlow()
    private val _matches = MutableStateFlow<Int>(0)
    val matches: StateFlow<Int> = _matches.asStateFlow()
    private val _failed = MutableStateFlow<Boolean>(false)
    val failed: StateFlow<Boolean> = _failed.asStateFlow()
    private val _message = MutableStateFlow<String?>(null)
    val message: StateFlow<String?> = _message.asStateFlow()
    fun setRows(value: List<String>) { _rows.value = value }
    fun setQuery(value: String) { _query.value = value }
    fun setMatches(value: Int) { _matches.value = value }
    fun setFailed(value: Boolean) { _failed.value = value }
    fun setMessage(value: String?) { _message.value = value }
    init {
        viewModelScope.launch {
            query
                .debounce(300)
                .distinctUntilChanged()
                .combine(rows) { a, b -> a to b }
                .map { (queryValue, rowsValue) -> rowsValue.filter { it.contains(queryValue) } }
                .collect { found -> _matches.value = found.size }
        }
    }
    suspend fun load() {
        try {
            _rows.value = withTaskGroup<String, _> { group ->
                for (index in 0 until 3) {
                    group.addTask { "Row $index" }
                }
                var all: List<String> = emptyList()
                for (row in group) {
                    all = all + row
                }
                return@withTaskGroup all
            }
        } catch (error: Exception) {
            _message.value = error.message ?: error.toString()
            _failed.value = true
        }
    }
}
