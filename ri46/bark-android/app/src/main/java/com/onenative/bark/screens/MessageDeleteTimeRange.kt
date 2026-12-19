package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

enum class MessageDeleteTimeRange {
    lastHour,
    today,
    todayAndYesterday,
    lastMonth,
    allTime,
    beforeOneHour,
    beforeToday,
    beforeYesterday,
    beforeOneMonth;

    val string: String
        get() {
            return when (this) {
                MessageDeleteTimeRange.lastHour -> "lastHour".localized
                MessageDeleteTimeRange.today -> "today".localized
                MessageDeleteTimeRange.todayAndYesterday -> "todayAndYesterday".localized
                MessageDeleteTimeRange.lastMonth -> "lastMonth".localized
                MessageDeleteTimeRange.allTime -> "allTime".localized
                MessageDeleteTimeRange.beforeOneHour -> "beforeAnHour".localized
                MessageDeleteTimeRange.beforeToday -> "beforeToday".localized
                MessageDeleteTimeRange.beforeYesterday -> "beforeYesterday".localized
                MessageDeleteTimeRange.beforeOneMonth -> "beforeAMonth".localized
            }
        }
    val startDate: java.util.Date
        get() {
            return when (this) {
                MessageDeleteTimeRange.lastHour -> Date_lastHour
                MessageDeleteTimeRange.today -> Date().startOfDay
                MessageDeleteTimeRange.todayAndYesterday -> Date_yesterday
                MessageDeleteTimeRange.lastMonth -> Date_lastMonth
                MessageDeleteTimeRange.allTime, MessageDeleteTimeRange.beforeOneHour, MessageDeleteTimeRange.beforeToday, MessageDeleteTimeRange.beforeYesterday, MessageDeleteTimeRange.beforeOneMonth -> Date(timeIntervalSince1970 = 0)
            }
        }
    val endDate: java.util.Date
        get() {
            return when (this) {
                MessageDeleteTimeRange.lastHour, MessageDeleteTimeRange.today, MessageDeleteTimeRange.todayAndYesterday, MessageDeleteTimeRange.lastMonth, MessageDeleteTimeRange.allTime -> Date()
                MessageDeleteTimeRange.beforeOneHour -> Date_lastHour
                MessageDeleteTimeRange.beforeToday -> Date().startOfDay
                MessageDeleteTimeRange.beforeYesterday -> Date_yesterday
                MessageDeleteTimeRange.beforeOneMonth -> Date_lastMonth
            }
        }
}

