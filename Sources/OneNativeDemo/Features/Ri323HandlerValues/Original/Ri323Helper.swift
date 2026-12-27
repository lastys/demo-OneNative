import Foundation

/// ri-323: the project's own number formatter, kept as a static value as Odysee's `Helper.currencyFormatter` is. A fixed locale, so the iPhone and Android show the same text.
enum Ri323Helper {
    static let currencyFormatter: NumberFormatter = {
        let f = NumberFormatter()
        f.roundingMode = .down
        f.minimumFractionDigits = 2
        f.maximumFractionDigits = 2
        f.usesGroupingSeparator = true
        f.numberStyle = .decimal
        f.locale = Locale(identifier: "en_US")
        return f
    }()
}
