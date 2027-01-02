package com.onenative.jetlagged.screens

import java.time.Month

enum class SleepTab {
    Day,
    Week,
    Month,
    SixMonths,
    OneYear;

    val title: String
        get() {
            return when (this) {
                SleepTab.Day -> "sleep_tab_day_heading"
                SleepTab.Week -> "sleep_tab_week_heading"
                SleepTab.Month -> "sleep_tab_month_heading"
                SleepTab.SixMonths -> "sleep_tab_six_months_heading"
                SleepTab.OneYear -> "sleep_tab_one_year_heading"
            }
        }
    companion object {
        val allCases: List<SleepTab> get() = entries.toList()
    }
}

