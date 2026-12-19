package com.onenative.bark.screens

import com.onenative.bark.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

val java.util.Date.dayBefore: java.util.Date
    get() = Calendar.current.date(byAdding = Calendar.Component.day, value = -1, to = startOfDay)!!
val java.util.Date.dayAfter: java.util.Date
    get() = Calendar.current.date(byAdding = Calendar.Component.day, value = 1, to = startOfDay)!!
val java.util.Date.startOfDay: java.util.Date
    get() = Calendar.current.date(bySettingHour = 0, minute = 0, second = 0, of = this)!!
val java.util.Date.endOfDay: java.util.Date
    get() = Calendar.current.date(bySettingHour = 23, minute = 59, second = 59, of = this)!!

val Date_yesterday: java.util.Date
    get() = Date().dayBefore
val Date_tomorrow: java.util.Date
    get() = Date().dayAfter
val Date_lastHour: java.util.Date
    get() = Calendar.current.date(byAdding = Calendar.Component.hour, value = -1, to = Date())!!
val Date_lastMonth: java.util.Date
    get() = Calendar.current.date(byAdding = Calendar.Component.month, value = -1, to = Date())!!

