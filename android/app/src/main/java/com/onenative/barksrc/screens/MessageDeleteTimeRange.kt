package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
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
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Unresolved reference 'lastHour'. Original Kotlin as generated:
    // val startDate: java.util.Date
    // get() {
    // return when (this) {
    // MessageDeleteTimeRange.lastHour -> Date.lastHour
    // MessageDeleteTimeRange.today -> Date().startOfDay
    // MessageDeleteTimeRange.todayAndYesterday -> Date.yesterday
    // MessageDeleteTimeRange.lastMonth -> Date.lastMonth
    // MessageDeleteTimeRange.allTime, MessageDeleteTimeRange.beforeOneHour, MessageDeleteTimeRange.beforeToday, MessageDeleteTimeRange.beforeYesterday, MessageDeleteTimeRange.beforeOneMonth -> Date(timeIntervalSince1970 = 0)
    // }
    // }
    val startDate: java.util.Date
        get() = TODO("Port from Swift: startDate")
    // ONENATIVE-REVIEW (confidence: low): not translated — the compiler rejected it: Unresolved reference 'lastHour'. Original Kotlin as generated:
    // val endDate: java.util.Date
    // get() {
    // return when (this) {
    // MessageDeleteTimeRange.lastHour, MessageDeleteTimeRange.today, MessageDeleteTimeRange.todayAndYesterday, MessageDeleteTimeRange.lastMonth, MessageDeleteTimeRange.allTime -> Date()
    // MessageDeleteTimeRange.beforeOneHour -> Date.lastHour
    // MessageDeleteTimeRange.beforeToday -> Date().startOfDay
    // MessageDeleteTimeRange.beforeYesterday -> Date.yesterday
    // MessageDeleteTimeRange.beforeOneMonth -> Date.lastMonth
    // }
    // }
    val endDate: java.util.Date
        get() = TODO("Port from Swift: endDate")
}

