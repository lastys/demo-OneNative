import Foundation

/// ri-245: the texts of OneNative's remaining-issues 245, each for English, Khmer and German. Every row has a code (`1a en`) so the two phones can be compared line by line.
struct Ri245Sample: Identifiable {
    let id: String
    let text: String
}

enum Ri245Samples {
    static let languages = ["en_US", "km_KH", "de_DE"]
    /// 13 November 2026, 14:30:45 UTC.
    static let moment = Date(timeIntervalSince1970: 1_794_580_245)
    static let threeDaysEarlier = Date(timeIntervalSince1970: 1_794_321_045)

    static func code(_ language: String) -> String { String(language.prefix(2)) }

    static func all() -> [Ri245Sample] {
        var rows: [Ri245Sample] = []
        for language in languages {
            let locale = Locale(identifier: language)
            let short = code(language)
            rows.append(Ri245Sample(id: "1a \(short) currency", text: currency(1234.5, locale)))
            rows.append(Ri245Sample(id: "1b \(short) relative", text: relative(locale)))
            rows.append(Ri245Sample(id: "1c \(short) words", text: words(42, locale)))
            rows.append(Ri245Sample(id: "1d \(short) ordinal", text: ordinal(3, locale)))
            rows.append(Ri245Sample(id: "1e \(short) zone +7", text: inZone(25200, locale)))
            rows.append(Ri245Sample(id: "2a \(short) measure", text: distance(1500.0, locale)))
            rows.append(Ri245Sample(id: "2b \(short) relative short", text: relativeShort(locale)))
            rows.append(Ri245Sample(id: "2c \(short) narrow style", text: threeDaysEarlier.formatted(.relative(presentation: .numeric, unitsStyle: .narrow).locale(locale))))
            rows.append(Ri245Sample(id: "2d \(short) bytes", text: bytes(1_536_000, locale)))
            rows.append(Ri245Sample(id: "5a \(short) list", text: ["Kep", "Kampot", "Takeo"].formatted(.list(type: .and).locale(locale))))
            rows.append(Ri245Sample(id: "5b \(short) interval", text: (threeDaysEarlier..<moment).formatted(.interval.day().month(.wide).locale(locale))))
        }
        rows.append(Ri245Sample(id: "2e zero pad", text: durationPadded(3605.0)))
        rows.append(Ri245Sample(id: "2f zero drop all", text: durationDropAll(3605.0)))
        rows.append(Ri245Sample(id: "2g zero default", text: durationDefault(3605.0)))
        rows.append(Ri245Sample(id: "5c verbatim", text: moment.formatted(.verbatim("\(year: .defaultDigits)-\(month: .twoDigits)-\(day: .twoDigits) \(hour: .twoDigits(clock: .twentyFourHour, hourCycle: .zeroBased)):\(minute: .twoDigits)", timeZone: .gmt, calendar: .current))))
        return rows
    }

    static func currency(_ value: Double, _ locale: Locale) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "USD"
        formatter.locale = locale
        return formatter.string(from: NSNumber(value: value)) ?? ""
    }

    static func relative(_ locale: Locale) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full
        formatter.locale = locale
        return formatter.localizedString(for: threeDaysEarlier, relativeTo: moment)
    }

    static func relativeShort(_ locale: Locale) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        formatter.locale = locale
        return formatter.localizedString(for: threeDaysEarlier, relativeTo: moment)
    }

    static func words(_ value: Int, _ locale: Locale) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .spellOut
        formatter.locale = locale
        return formatter.string(from: NSNumber(value: value)) ?? ""
    }

    static func ordinal(_ value: Int, _ locale: Locale) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .ordinal
        formatter.locale = locale
        return formatter.string(from: NSNumber(value: value)) ?? ""
    }

    static func inZone(_ seconds: Int, _ locale: Locale) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        formatter.timeZone = TimeZone(secondsFromGMT: seconds)
        formatter.locale = locale
        return formatter.string(from: moment)
    }

    static func distance(_ meters: Double, _ locale: Locale) -> String {
        let formatter = MeasurementFormatter()
        formatter.unitOptions = .naturalScale
        formatter.unitStyle = .short
        formatter.locale = locale
        return formatter.string(from: Measurement(value: meters, unit: UnitLength.meters))
    }

    static func bytes(_ count: Int64, _ locale: Locale) -> String {
        let formatter = ByteCountFormatter()
        formatter.countStyle = .file
        return formatter.string(fromByteCount: count) + " / " + count.formatted(.byteCount(style: .file).locale(locale))
    }

    static func durationPadded(_ seconds: Double) -> String {
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.hour, .minute, .second]
        formatter.unitsStyle = .positional
        formatter.zeroFormattingBehavior = .pad
        return formatter.string(from: seconds) ?? ""
    }

    static func durationDropAll(_ seconds: Double) -> String {
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.hour, .minute, .second]
        formatter.unitsStyle = .positional
        formatter.zeroFormattingBehavior = .dropAll
        return formatter.string(from: seconds) ?? ""
    }

    static func durationDefault(_ seconds: Double) -> String {
        let formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.hour, .minute, .second]
        formatter.unitsStyle = .positional
        formatter.zeroFormattingBehavior = .default
        return formatter.string(from: seconds) ?? ""
    }
}
