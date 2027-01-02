package com.onenative.jetlagged.screens

enum class DrawerState {
    Open,
    Closed
}

enum class Screen {
    Home,
    SleepDetails,
    Leaderboard,
    Settings;

    val text: String
        get() {
            return when (this) {
                Screen.Home -> "Home"
                Screen.SleepDetails -> "Sleep"
                Screen.Leaderboard -> "Leaderboard"
                Screen.Settings -> "Settings"
            }
        }
    val icon: String
        get() {
            return when (this) {
                Screen.Home -> "ic_home"
                Screen.SleepDetails -> "ic_bedtime"
                Screen.Leaderboard -> "ic_leaderboard"
                Screen.Settings -> "ic_settings"
            }
        }
}

