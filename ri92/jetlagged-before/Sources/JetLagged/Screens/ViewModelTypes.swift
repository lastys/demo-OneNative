import Foundation

struct HeartRateData: Hashable {
    var date: LocalTime
    var amount: Int
}

struct HeartRateOverallData: Hashable {
    var averageBpm: Int = 65
    var listData: [HeartRateData] = heartRateGraphData
}

struct JetLaggedHomeScreenState: Hashable {
    var sleepGraphData: SleepGraphData = sleepData
    var wellnessData: WellnessData = WellnessData(snoring: 10, coughing: 4, respiration: 5)
    var heartRateData: HeartRateOverallData = HeartRateOverallData()
}

struct SleepDayData: Hashable {
    var startDate: LocalDateTime
    var sleepPeriods: [SleepPeriod]
    var sleepScore: Int

    // from SleepDayData.fractionOfTotalTime
    func fractionOfTotalTime(sleepPeriod: SleepPeriod) -> Float {
        return sleepPeriod.duration.toMinutes() / totalTimeInBed.toMinutes().toFloat()
    }

    // from SleepDayData.minutesAfterSleepStart
    func minutesAfterSleepStart(sleepPeriod: SleepPeriod) -> Int64 {
        return Duration.between(
                    firstSleepStart,
                    sleepPeriod.startTime,
                ).toMinutes()
    }
}

struct SleepGraphData: Hashable {
    var sleepDayData: [SleepDayData]
}

struct SleepPeriod: Hashable {
    var startTime: LocalDateTime
    var endTime: LocalDateTime
    var type: SleepType
}

struct WellnessData: Hashable {
    var snoring: Int
    var coughing: Int
    var respiration: Int
}

