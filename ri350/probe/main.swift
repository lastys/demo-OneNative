import SwiftUI
import Foundation

// OneNative remaining-issues 350: which numbers SwiftUI's Text (a LocalizedStringKey) writes with grouping, and how, per locale.
let n = 43851043, small = 1234, year = 2027, negative = -1234567
let i64: Int64 = 9_000_000_000, u8: UInt8 = 200, d = 1234567.891, whole = 1500.0, f: Float = 1234.5, cg: CGFloat = 1234.5
let text = "1234567"
let optional: Int? = 1234567
let bundle = Bundle(path: CommandLine.arguments[1])!
let dec = Decimal(string: "1234567.5")!

func show(_ locale: String) {
    var env = EnvironmentValues(); env.locale = Locale(identifier: locale)
    func t(_ name: String, _ text: Text) { print("\(locale) | \(name) | \(text._resolveText(in: env))") }
    t("Int", Text("\(n)"))
    t("Int in text", Text("Population \(n)"))
    t("Int small", Text("\(small)"))
    t("Int year", Text("Year \(year)"))
    t("Int negative", Text("\(negative)"))
    t("Int64", Text("\(i64)"))
    t("UInt8", Text("\(u8)"))
    t("literal", Text("\(1234567)"))
    t("sum", Text("\(n + 1) of \(small * 2)"))
    t("Double", Text("\(d)"))
    t("Double whole", Text("\(whole)"))
    t("Float", Text("\(f)"))
    t("CGFloat", Text("\(cg)"))
    t("%.2f", Text("\(d, specifier: "%.2f")"))
    t("%.0f", Text("\(d, specifier: "%.0f")"))
    t("%d", Text("\(n, specifier: "%d")"))
    t("%lld", Text("\(n, specifier: "%lld")"))
    t("%08d", Text("\(small, specifier: "%08d")"))
    t("%02d", Text("\(7, specifier: "%02d"):\(5, specifier: "%02d")"))
    t("%x", Text("\(n, specifier: "%x")"))
    t("format number", Text("\(n, format: .number)"))
    t("Text(format:)", Text(n, format: .number))
    t("verbatim", Text(verbatim: "\(n)"))
    t("String(n)", Text(String(n)))
    t("String(n) in a key", Text("\(String(n))"))
    t("description in a key", Text("\(n.description)"))
    t("String in a key", Text("\(text)"))
    t("String(format:) value", Text(String(format: "%d", n)))
    t("Optional", Text("\(optional!) \(optional ?? 0)"))
    t("LocalizedStringKey", Text(LocalizedStringKey("\(n)")))
    let key: LocalizedStringKey = "k \(n)"
    t("LocalizedStringKey let", Text(key))
    t("LocalizedStringResource", Text(LocalizedStringResource("r \(n)")))
    t("percent", Text("\(small)%"))
    t("nested Text", Text("a \(Text("\(n)")) b"))
    t("table Population", Text("Population \(n)", bundle: bundle))
    t("table swapped", Text("two \(n) \(small)", bundle: bundle))
    t("table price", Text("price \(d, specifier: "%.2f")", bundle: bundle))
    t("table amount", Text("amount \(d)", bundle: bundle))
    t("table padded", Text("padded \(small)", bundle: bundle))
    t("table plural", Text("items \(n)", bundle: bundle))
}
for l in ["en_US", "de_DE", "es_ES", "fr_FR", "hi_IN", "pl_PL", "ar_EG", "de_CH", "ja_JP", "km_KH", "pt_PT"] { show(l) }
print("current \(Locale.current.identifier)")
func p(_ name: String, _ s: String) { print("current | \(name) | \(s)") }
p("String(localized:)", String(localized: "Population \(n)"))
p("String(localized:) Double", String(localized: "x \(d)"))
p("String(localized: locale: de)", String(localized: "Population \(n)", locale: Locale(identifier: "de_DE")))
p("String(localized:) table", String(localized: "Population \(n)", bundle: bundle))
p("localizedStringWithFormat", String.localizedStringWithFormat("%lld %.2f", n, d))
p("String(format:)", String(format: "%lld %.2f", n, d))
p("String(format:locale: .current)", String(format: "%lld %.2f", locale: .current, n, d))
p("interpolation", "\(n)")
