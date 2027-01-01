package com.onenative.counter.screens

import kotlinx.coroutines.flow.filter
import kotlinx.coroutines.flow.take
import androidx.lifecycle.ViewModel
import androidx.lifecycle.ViewModelProvider
import androidx.lifecycle.viewmodel.initializer
import androidx.lifecycle.viewmodel.viewModelFactory
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

class CounterViewModel(
    val step: Int = 1
) : ViewModel() {
    private val _count = MutableStateFlow<Int>(0)
    val count: StateFlow<Int> = _count.asStateFlow()
    private val _items = MutableStateFlow<List<Item>>(emptyList())
    val items: StateFlow<List<Item>> = _items.asStateFlow()
    private val _filter = MutableStateFlow<Filter>(Filter.all)
    val filter: StateFlow<Filter> = _filter.asStateFlow()
    private val _message = MutableStateFlow<String?>(null)
    val message: StateFlow<String?> = _message.asStateFlow()
    fun setCount(value: Int) { _count.value = value }
    fun setItems(value: List<Item>) { _items.value = value }
    fun setFilter(value: Filter) { _filter.value = value }
    fun setMessage(value: String?) { _message.value = value }
    val visible: List<Item>
        get() {
            when (val subject = _filter.value) {
                Filter.all -> {
                    return _items.value
                }
                Filter.done -> {
                    return _items.value.filter { it.done }
                }
                Filter.open -> {
                    return _items.value.filter { !it.done }
                }
            }
        }
    fun increment() {
        _count.value = _count.value + step
    }
    fun add(title: String) {
        val trimmed = title.trim()
        if (!!trimmed.isEmpty()) {
            _message.value = "empty"
            return
        }
        _items.value = _items.value + Item(title = trimmed, done = false)
        _message.value = null
    }
    fun toggle(index: Int) {
        if (!(index >= 0 && index < _items.value.size)) {
            return
        }
        _items.value = _items.value.take(index) + listOf(_items.value[index].copy(done = !_items.value[index].done)) + _items.value.drop(index + 1)
    }
    fun reset() {
        _count.value = 0
        _items.value = emptyList()
        _filter.value = Filter.all
    }

    companion object {
        fun factory(step: Int = 1): ViewModelProvider.Factory = viewModelFactory {
            initializer { CounterViewModel(step = step) }
        }
    }
}
