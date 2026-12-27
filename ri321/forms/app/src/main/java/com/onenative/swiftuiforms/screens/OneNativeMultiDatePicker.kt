// onenative:generated-runtime
package com.onenative.swiftuiforms.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import java.time.DayOfWeek
import java.time.LocalDate
import java.time.YearMonth
import java.time.format.TextStyle
import java.time.temporal.WeekFields
import java.util.Locale

/** SwiftUI's `MultiDatePicker`: a month in which a tap chooses a day or takes it out. */
@Composable
fun OneNativeMultiDatePicker(title: String, selection: Set<DateComponents>, onSelectionChange: (Set<DateComponents>) -> Unit, modifier: Modifier = Modifier) {
    fun on(day: LocalDate) = selection.filter { it.year == day.year && it.month == day.monthValue && it.day == day.dayOfMonth }.toSet()
    var month by remember { mutableStateOf(selection.firstOrNull { it.year != null && it.month != null }?.let { YearMonth.of(it.year!!, it.month!!) } ?: YearMonth.now()) }
    val firstDay = WeekFields.of(Locale.getDefault()).firstDayOfWeek
    val week = (0L..6L).map { firstDay.plus(it) }
    val before = (month.atDay(1).dayOfWeek.value - firstDay.value + 7) % 7
    Column(modifier.fillMaxWidth()) {
        if (title.isNotEmpty()) Text(title)
        Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
            Text("${month.month.getDisplayName(TextStyle.FULL_STANDALONE, Locale.getDefault())} ${month.year}", Modifier.weight(1f), fontWeight = FontWeight.SemiBold)
            TextButton(onClick = { month = month.minusMonths(1) }) { Text("‹") }
            TextButton(onClick = { month = month.plusMonths(1) }) { Text("›") }
        }
        Row(Modifier.fillMaxWidth()) {
            week.forEach { day: DayOfWeek -> Text(day.getDisplayName(TextStyle.SHORT, Locale.getDefault()), Modifier.weight(1f), textAlign = TextAlign.Center, style = MaterialTheme.typography.labelSmall) }
        }
        (0 until before + month.lengthOfMonth()).chunked(7).forEach { places ->
            Row(Modifier.fillMaxWidth()) {
                for (place in 0..6) {
                    val number = places.getOrNull(place)?.let { it - before + 1 } ?: 0
                    if (number < 1) { Box(Modifier.weight(1f)); continue }
                    val day = month.atDay(number)
                    val chosen = on(day)
                    Box(
                        Modifier.weight(1f).aspectRatio(1f).padding(2.dp).clip(CircleShape)
                            .background(if (chosen.isEmpty()) androidx.compose.ui.graphics.Color.Transparent else MaterialTheme.colorScheme.primary)
                            .clickable { onSelectionChange(if (chosen.isEmpty()) selection + DateComponents(year = day.year, month = day.monthValue, day = day.dayOfMonth) else selection - chosen) },
                        contentAlignment = Alignment.Center,
                    ) { Text("$number", color = if (chosen.isEmpty()) MaterialTheme.colorScheme.onSurface else MaterialTheme.colorScheme.onPrimary) }
                }
            }
        }
    }
}
