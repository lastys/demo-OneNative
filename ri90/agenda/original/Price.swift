import Foundation

/// An amount as the app writes it.
struct Price {
    var amount: Double
    var seats: Int

    var decimal: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        return formatter.string(from: NSNumber(value: amount)) ?? ""
    }
    var money: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencyCode = "EUR"
        return formatter.string(from: NSNumber(value: amount)) ?? ""
    }
    var dollars: String { amount.formatted(.currency(code: "USD")) }
    var share: String { amount.formatted(.percent) }
    var rounded: String { amount.formatted(.number.precision(.fractionLength(2))) }
    var seatsText: String { seats.formatted() }
    var twoDigits: String { String(format: "%.2f", amount) }
    var padded: String { String(format: "%05d", seats) }
}
