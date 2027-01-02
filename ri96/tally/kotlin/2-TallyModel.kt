package com.onenative.tally.screens

import androidx.lifecycle.ViewModel

import kotlinx.coroutines.flow.MutableStateFlow

import kotlinx.coroutines.flow.StateFlow

import kotlinx.coroutines.flow.asStateFlow

class TallyModel : ViewModel() {
    private val _total = MutableStateFlow<Int>(0)
    val total: StateFlow<Int> = _total.asStateFlow()
    private val _names = MutableStateFlow<List<String>>(emptyList())
    val names: StateFlow<List<String>> = _names.asStateFlow()
    private val _level = MutableStateFlow<Level>(Level.low)
    val level: StateFlow<Level> = _level.asStateFlow()
    fun setTotal(value: Int) { _total.value = value }
    fun setNames(value: List<String>) { _names.value = value }
    fun setLevel(value: Level) { _level.value = value }
    var hidden: Int = 3
    val summary: String
        get() = "${_names.value.size} names, ${_total.value} letters"
    fun add(name: String) {
        _names.value = _names.value + name
        _total.value = _total.value + name.count()
        _level.value = if (_total.value > 10) Level.high else Level.low
    }
    fun initials(): String {
        TODO("port from Swift")
        // Swift:
        // names.compactMap { $0.first }.map { String($0) }.joined()
    }
    fun clear() {
        _names.value = emptyList()
        _total.value = 0
    }
}

