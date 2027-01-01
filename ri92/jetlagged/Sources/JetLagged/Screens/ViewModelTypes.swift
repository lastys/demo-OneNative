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

    // from SleepDayData.firstSleepStart
    var firstSleepStart: LocalDateTime {
        return self.sleepPeriods.sorted(by: { (lhs: SleepPeriod, rhs: SleepPeriod) -> Bool in lhs.startTime < rhs.startTime }).first!.startTime
    }

    // from SleepDayData.lastSleepEnd
    var lastSleepEnd: LocalDateTime {
        return self.sleepPeriods.sorted(by: { (lhs: SleepPeriod, rhs: SleepPeriod) -> Bool in lhs.startTime < rhs.startTime }).last!.endTime
    }

    // from SleepDayData.totalTimeInBed
    var totalTimeInBed: Duration {
        return Duration.between(self.firstSleepStart, self.lastSleepEnd)
    }

    // from SleepDayData.sleepScoreEmoji
    var sleepScoreEmoji: String {
        switch self.sleepScore {
        case 0...40:
            return "😖"
        case 41...60:
            return "😏"
        case 60...70:
            return "😴"
        case 71...100:
            return "😃"
        default:
            return "🤷‍"
        }
    }

    // from SleepDayData.fractionOfTotalTime
    func fractionOfTotalTime(sleepPeriod: SleepPeriod) -> Float {
        return Float(sleepPeriod.duration.toMinutes()) / Float(self.totalTimeInBed.toMinutes())
    }

    // from SleepDayData.minutesAfterSleepStart
    func minutesAfterSleepStart(sleepPeriod: SleepPeriod) -> Int64 {
        return Duration.between(self.firstSleepStart, sleepPeriod.startTime).toMinutes()
    }
}

struct SleepGraphData: Hashable {
    var sleepDayData: [SleepDayData]

    // from SleepGraphData.earliestStartHour
    var earliestStartHour: Int {
        return self.sleepDayData.map({ (item: SleepDayData) -> Int in item.firstSleepStart.hour }).min()!
    }

    // from SleepGraphData.latestEndHour
    var latestEndHour: Int {
        return self.sleepDayData.map({ (item: SleepDayData) -> Int in item.lastSleepEnd.hour }).max()!
    }
}

struct SleepPeriod: Hashable {
    var startTime: LocalDateTime
    var endTime: LocalDateTime
    var type: SleepType

    // from SleepPeriod.duration
    var duration: Duration {
        return Duration.between(self.startTime, self.endTime)
    }
}

struct WellnessData: Hashable {
    var snoring: Int
    var coughing: Int
    var respiration: Int
}

