import SwiftUI

// What Kotlin's numbers, lists and Compose's colours do that Swift's do otherwise (OneNative, remaining-issues 92).

extension BinaryFloatingPoint {
    /// Kotlin's `toInt()`: towards zero; a number past the ends of an Int is the end, and not-a-number is 0.
    func truncatedToInt() -> Int {
        if isNaN { return 0 }
        return Int(Swift.max(-2_147_483_648, Swift.min(2_147_483_647, Double(self))).rounded(.towardZero))
    }

    /// Kotlin's `roundToInt()`: a half goes up.
    func roundedToInt() -> Int { (Double(self) + 0.5).rounded(.down).truncatedToInt() }
}

extension Int {
    /// Kotlin's `a.mod(b)`: has the sign of the divisor.
    func flooredMod(_ divisor: Int) -> Int {
        let rest = self % divisor
        return rest != 0 && (rest < 0) != (divisor < 0) ? rest + divisor : rest
    }
}

extension Collection where Element: BinaryInteger {
    /// Kotlin's `average()`.
    func average() -> Double { isEmpty ? .nan : Double(reduce(0, +)) / Double(count) }
}

extension Collection where Element: BinaryFloatingPoint {
    /// Kotlin's `average()`.
    func average() -> Double { isEmpty ? .nan : Double(reduce(0, +)) / Double(count) }
}

extension CaseIterable where Self: Equatable {
    /// Kotlin's `ordinal`: the place of the case in the declaration.
    var ordinal: Int { Array(Self.allCases).firstIndex(of: self)! }
}

extension Color {
    /// Compose's `Color.Unspecified`: no colour.
    static let Unspecified = Color(.sRGB, red: 0, green: 0, blue: 0, opacity: 0)

    private var parts: (red: CGFloat, green: CGFloat, blue: CGFloat, alpha: CGFloat) {
        var (r, g, b, a): (CGFloat, CGFloat, CGFloat, CGFloat) = (0, 0, 0, 0)
        UIColor(self).getRed(&r, green: &g, blue: &b, alpha: &a)
        return (r, g, b, a)
    }

    var alpha: CGFloat { parts.alpha }
    var red: CGFloat { parts.red }
    var green: CGFloat { parts.green }
    var blue: CGFloat { parts.blue }

    /// Compose's `color.copy(alpha = a)`: the alpha itself, where `opacity` multiplies.
    func withAlpha(_ alpha: CGFloat) -> Color {
        Color(uiColor: UIColor { traits in UIColor(self).resolvedColor(with: traits).withAlphaComponent(Swift.max(0, Swift.min(1, alpha))) })
    }

    /// One colour in the light and another in the dark.
    static func adaptive(light: Color, dark: Color) -> Color {
        Color(uiColor: UIColor { traits in UIColor(traits.userInterfaceStyle == .dark ? dark : light).resolvedColor(with: traits) })
    }

    /// Compose's `luminance()`: 0 for black to 1 for white.
    func luminance() -> CGFloat {
        func linear(_ c: CGFloat) -> CGFloat { c <= 0.04045 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4) }
        let c = parts
        return 0.2126 * linear(c.red) + 0.7152 * linear(c.green) + 0.0722 * linear(c.blue)
    }
}

/// Compose's `remember(keys) { value }`: the value is made once, and again when a key changes.
final class Remembered<Value>: ObservableObject {
    private var kept: (keys: [AnyHashable], value: Value)?

    func value(_ keys: [AnyHashable], _ make: () -> Value) -> Value {
        if let kept, kept.keys == keys { return kept.value }
        let value = make()
        kept = (keys, value)
        return value
    }
}

/// Compose's `lerp`.
func lerp(_ start: CGFloat, _ stop: CGFloat, _ fraction: CGFloat) -> CGFloat { (1 - fraction) * start + fraction * stop }
