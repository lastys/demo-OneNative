package com.onenative.jetlagged.screens

import java.time.Duration
import java.time.LocalDateTime
import java.time.LocalTime

data class HeartRateData(val date: LocalTime, val amount: Int)

data class HeartRateOverallData(val averageBpm: Int = 65, val listData: List<HeartRateData> = heartRateGraphData)

data class JetLaggedHomeScreenState(val sleepGraphData: SleepGraphData = sleepData, val wellnessData: WellnessData = WellnessData(snoring = 10, coughing = 4, respiration = 5), val heartRateData: HeartRateOverallData = HeartRateOverallData())

data class SleepDayData(val startDate: LocalDateTime, val sleepPeriods: List<SleepPeriod>, val sleepScore: Int) {
    val firstSleepStart: LocalDateTime
        get() = this.sleepPeriods.sortedWith(Comparator { lhs, rhs -> if (lhs.startTime < rhs.startTime) -1 else if (rhs.startTime < lhs.startTime) 1 else 0 }).firstOrNull()!!.startTime
    val lastSleepEnd: LocalDateTime
        get() = this.sleepPeriods.sortedWith(Comparator { lhs, rhs -> if (lhs.startTime < rhs.startTime) -1 else if (rhs.startTime < lhs.startTime) 1 else 0 }).lastOrNull()!!.endTime
    val totalTimeInBed: Duration
        get() = Duration.between(this.firstSleepStart, this.lastSleepEnd)
    // ONENATIVE-REVIEW (confidence: low): not translated — part of the body has no direct Kotlin spelling. Original Swift:
    // var sleepScoreEmoji: String {
    //     switch self.sleepScore {
    //     case 0...40:
    //         return "😖"
    //     case 41...60:
    //         return "😏"
    //     case 60...70:
    //         return "😴"
    //     case 71...100:
    //         return "😃"
    //     default:
    //         return "🤷‍"
    //     }
    // }
    val sleepScoreEmoji: String
        get() = TODO("Port from Swift: sleepScoreEmoji")
    fun fractionOfTotalTime(sleepPeriod: SleepPeriod): Float {
        return sleepPeriod.duration.toMinutes().toFloat() / this.totalTimeInBed.toMinutes().toFloat()
    }
    fun minutesAfterSleepStart(sleepPeriod: SleepPeriod): Long {
        return Duration.between(this.firstSleepStart, sleepPeriod.startTime).toMinutes()
    }
}

data class SleepGraphData(val sleepDayData: List<SleepDayData>) {
    // ONENATIVE-REVIEW (confidence: low): not translated — part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding). Original Swift:
    // var earliestStartHour: Int {
    //     return self.sleepDayData.map({ (item: SleepDayData) -> Int in item.firstSleepStart.hour }).min()!
    // }
    val earliestStartHour: Int
        get() = TODO("Port from Swift: earliestStartHour")
    // ONENATIVE-REVIEW (confidence: low): not translated — part of the body needs Swift type context (`.member`, argument labels, `#selector`, a capture list or a conditional binding). Original Swift:
    // var latestEndHour: Int {
    //     return self.sleepDayData.map({ (item: SleepDayData) -> Int in item.lastSleepEnd.hour }).max()!
    // }
    val latestEndHour: Int
        get() = TODO("Port from Swift: latestEndHour")
}

data class SleepPeriod(val startTime: LocalDateTime, val endTime: LocalDateTime, val type: SleepType) {
    val duration: Duration
        get() = Duration.between(this.startTime, this.endTime)
}

data class WellnessData(val snoring: Int, val coughing: Int, val respiration: Int)

