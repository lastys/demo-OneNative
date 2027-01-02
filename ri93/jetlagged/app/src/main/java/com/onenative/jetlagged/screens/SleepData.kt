package com.onenative.jetlagged.screens

enum class SleepType {
    Awake,
    REM,
    Light,
    Deep;

    val title: String
        get() {
            return when (this) {
                SleepType.Awake -> "sleep_type_awake"
                SleepType.REM -> "sleep_type_rem"
                SleepType.Light -> "sleep_type_light"
                SleepType.Deep -> "sleep_type_deep"
            }
        }
    companion object {
        val allCases: List<SleepType> get() = entries.toList()
    }
}

