package com.onenative.numbers.screens

import androidx.lifecycle.ViewModel
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow

class CityStore : ViewModel() {
    private val _cities = MutableStateFlow<List<City>>(listOf(City(id = 1, name = "Kyiv", population = 2952301, visits = listOf(Visit(id = 9000000000L, steps = 10250))), City(id = 2, name = "Bonn", population = 1234)))
    val cities: StateFlow<List<City>> = _cities.asStateFlow()
    private val _clicks = MutableStateFlow<Int>(1200)
    val clicks: StateFlow<Int> = _clicks.asStateFlow()
    fun setCities(value: List<City>) { _cities.value = value }
    fun setClicks(value: Int) { _clicks.value = value }
}
