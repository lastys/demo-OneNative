import Foundation

/// Which way each feature converts and whether its iPhone run has passed (TESTS.md). The Android demo app reads the same table
/// (android/: generated from this file and the Feature files by tools/sync-features.js). A new feature gets a row here.
extension Feature {
    enum Direction { case iosToAndroid, androidToIos, both }

    enum RunStatus: Equatable {
        case passed(String)   // the date of the run, as TESTS.md records it
        case waiting
    }

    /// The status the launcher shows: the step results marked on this device, or the recorded run when none are (RunResults.status).
    enum LiveStatus: Equatable {
        case passed
        case failed
        case inProgress(Int, Int)   // steps marked, steps
        case waiting
    }

    private static let runInfo: [String: (Direction, RunStatus)] = [
        "fcd-10": (.iosToAndroid, .passed("2026-11-25")),
        "ri-09": (.iosToAndroid, .passed("2026-11-28")),
        "ri-10": (.iosToAndroid, .passed("2026-11-28")),
        "ri-11": (.iosToAndroid, .passed("2026-11-28")),
        "ri-12": (.androidToIos, .passed("2026-11-28")),
        "ri-13": (.both, .passed("2026-11-28")),
        "ri-14": (.androidToIos, .passed("2026-11-29")),
        "ri-15": (.androidToIos, .passed("2026-11-29")),
        "ri-16": (.androidToIos, .passed("2026-11-30")),
        "ri-17": (.androidToIos, .passed("2026-12-01")),
        "ri-18": (.androidToIos, .passed("2026-12-01")),
        "ri-19": (.androidToIos, .passed("2026-12-02")),
        "ri-20": (.iosToAndroid, .passed("2026-12-02")),
        "ri-21": (.iosToAndroid, .passed("2026-12-02")),
        "ri-22": (.androidToIos, .waiting),
        "ri-23": (.androidToIos, .waiting),
        "ri-24": (.androidToIos, .passed("2026-12-11")),
        "ri-29": (.both, .waiting),
        "ri-30": (.iosToAndroid, .waiting),
        "ri-31": (.both, .waiting),
        "ri-32": (.iosToAndroid, .waiting),
        "ri-33": (.iosToAndroid, .waiting),
        "ri-45": (.iosToAndroid, .waiting),
        "ri-50": (.iosToAndroid, .waiting),
        "ri-53": (.androidToIos, .waiting),
        "ri-26": (.iosToAndroid, .waiting),
        "ri-270": (.iosToAndroid, .waiting),
        "ri-245": (.iosToAndroid, .waiting),
        "ri-242": (.iosToAndroid, .waiting),
        "ri-241": (.iosToAndroid, .waiting),
        "ri-253": (.iosToAndroid, .waiting),
        "ri-249": (.iosToAndroid, .waiting),
        "ri-247": (.iosToAndroid, .waiting),
        "ri-325": (.iosToAndroid, .waiting),
        "ri-326": (.iosToAndroid, .waiting),
        "ri-327": (.iosToAndroid, .waiting),
        "ri-261": (.iosToAndroid, .waiting),
        "ri-225": (.iosToAndroid, .waiting),
        "ri-329": (.iosToAndroid, .waiting),
        "ri-315": (.androidToIos, .waiting),
    ]

    var direction: Direction { Feature.runInfo[id]?.0 ?? .iosToAndroid }
    var status: RunStatus { Feature.runInfo[id]?.1 ?? .waiting }
}
