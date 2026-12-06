package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

val java.util.Date.expiryTimeSinceNow: String
    get() {
        val timeInterval = timeIntervalSinceNow
        if (timeInterval > 60 * 60 * 24 * 365) {
            return "expiryTimeYear".localized((timeInterval / (60 * 60 * 24 * 365)).toInt())
        }
        if (timeInterval > 60 * 60 * 24 * 30) {
            return "expiryTimeMonth".localized((timeInterval / (60 * 60 * 24 * 30)).toInt())
        }
        if (timeInterval > 60 * 60 * 24) {
            return "expiryTimeDay".localized((timeInterval / (60 * 60 * 24)).toInt())
        }
        if (timeInterval > 60 * 60) {
            return "expiryTimeHour".localized((timeInterval / (60 * 60)).toInt())
        }
        if (timeInterval > 60) {
            return "expiryTimeMinute".localized((timeInterval / 60).toInt())
        }
        if (timeInterval > 0) {
            return "expiryTimeSecond".localized(timeInterval.toInt())
        }
        return "expired".localized
    }
fun java.util.Date.formatString(format: String): String {
    val formatter = DateFormatter()
    formatter.dateFormat = format
    return formatter.string(this) ?: ""
}
// ONENATIVE-REVIEW (confidence: low): not translated — the body uses an Apple framework type (UIKit / Foundation `UI…` / `NS…`); also not translatable as an expression tree: the implicit member `.gregorian` (no single enum in the project declares it). Original Swift:
// func agoFormatString() -> String {
//     let clendar = NSCalendar(calendarIdentifier: .gregorian)
//     let cps = clendar?.components([.hour, .minute, .second, .day, .month, .year], from: self, to: Date(), options: .wrapComponents)
// 
//     let year = cps!.year!
//     let month = cps!.month!
//     let day = cps!.day!
//     let hour = cps!.hour!
//     let minute = cps!.minute!
// 
//     if year > 0 || month > 0 || day > 0 || hour > 12 {
//         return formatString(format: "yyyy-MM-dd HH:mm")
//     }
//     if hour > 1 {
//         return formatString(format: "HH:mm")
//     }
//     if hour > 0 {
//         if minute > 0 {
//             return "timeMinHourAgo".localized(with: hour, minute)
//         }
//         return "timeHourAgo".localized(with: hour)
//     }
//     if minute > 1 {
//         return "timeMinAgo".localized(with: minute)
//     }
//     return "timeJustNow".localized
// }
fun java.util.Date.agoFormatString(): String {
    TODO("Port from Swift: agoFormatString")
}

val java.util.Date.month: Int
    get() = Calendar.current.component(Calendar.Component.month, from = this)
val java.util.Date.timeInterval: Int
    get() = timeIntervalSince1970.toInt()
val java.util.Date.isLastDayOfMonth: Boolean
    get() = dayAfter.month != month

