import Foundation

extension Double {
    var twoDigits: String { String(format: "%.2f", self) }
    func digits(_ n: Int) -> String { return String(format: "%.\(n)f", self) }
}

struct Price {
    var amount: Double
    var seats: Int
    var unit = "km"
    let start = String(format: "%.3f", 0.5)

    init(amount: Double, seats: Int) {
        self.amount = amount
        self.seats = seats
    }

    var twoDigits: String { String(format: "%.2f", amount) }
    var padded: String { String(format: "%05d", seats) }
    var clock: String { String(format: "%02d:%02d", seats / 60, seats % 60) }
    var signed: String { String(format: "%+.1f|%8.2f|%-8.2f|", amount, amount, amount) }
    var hex: String { [10, 200].map { String(format: "%02x", $0) }.joined() }
    var nested: String { "a \(String(format: "%.1f", amount)) b" }
    var noLanguage: String { String(format: "%.2f", locale: nil, amount) }
    var written: String { String(format: "%.2f and %d", arguments: [amount, seats]) }
    var german: String { String(format: "%.2f", locale: Locale(identifier: "de_DE"), amount) }
    var american: String { String(format: "%.2f", locale: Locale(identifier: "en_US"), amount) }
    var posix: String { String(format: "%.2f", locale: Locale(identifier: "en_US_POSIX"), amount) }
    var phone: String { String(format: "%.2f", locale: Locale.current, amount) }
    var phoneToo: String { String(format: "%.2f", locale: .current, amount) }
    var localized: String { String.localizedStringWithFormat("%.2f for %d", amount, seats) }
    func write(_ format: String, _ language: String) -> String { return String(format: format, locale: Locale(identifier: language), amount) }
    func link() -> String {
        let size = String(format: "%.1f", amount)
        return "https://example.com/?size=" + size
    }
}

struct Report {
    func lines() -> [String] {
        let price = Price(amount: 234.56, seats: 642)
        let small = Price(amount: -2.5, seats: 7)
        var out: [String] = []
        for p in [price, small] {
            out.append(contentsOf: [p.twoDigits, p.padded, p.clock, p.signed, p.hex, p.nested, p.noLanguage, p.written, p.start])
            out.append(contentsOf: [p.german, p.american, p.posix, p.phone, p.phoneToo, p.localized, p.write("%.1f", "fr_FR"), p.link()])
            out.append(p.amount.twoDigits)
            out.append(p.amount.digits(1))
        }
        return out
    }
}
