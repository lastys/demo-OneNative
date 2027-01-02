import Foundation

struct Meter: Hashable {
    let amount: Double
    let seats: Int

    // from Meter.a
    var a: String {
        String(format: "%.2f", amount)
    }

    // from Meter.b
    var b: String {
        String(format: "%.2f", amount)
    }

    // from Meter.c
    var c: String {
        String(format: "%.2f", amount)
    }

    // from Meter.d
    var d: String {
        String(format: "%.2f", amount)
    }

    // from Meter.e
    var e: String {
        String(format: "%.2f", amount)
    }

    // from Meter.f
    var f: String {
        String(format: "%.2f", locale: Locale.current, amount)
    }

    // from Meter.g
    var g: String {
        String(format: "%.2f and %d", locale: Locale(identifier: "de_DE"), amount, seats)
    }

    // from Meter.h
    var h: String {
        String(format: "%.2f", amount)
    }

    // from Meter.i
    var i: String {
        "a \(String(format: "%0.1f", amount)) b"
    }

    // from Meter.j
    var j: String {
        String(format: "%.2f", locale: Locale(identifier: "de_DE"), amount)
    }

    // from Meter.k
    func k(format: String) -> String {
        String(format: format, amount)
    }

    // from Meter.l
    func l(format: String) -> String {
        return String(format: format, amount, seats)
    }

    // from Meter.n
    func n() -> String {
        let t = String(format: "%02d:%02d", seats / 60, seats % 60)
        return t
    }
}

