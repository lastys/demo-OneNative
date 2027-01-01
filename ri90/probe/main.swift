import Foundation
// Which ways of choosing the language and the zone of a command-line Swift program reach Foundation here.
print("args", CommandLine.arguments.dropFirst())
print("TZ", ProcessInfo.processInfo.environment["TZ"] ?? "-", "LANG", ProcessInfo.processInfo.environment["LANG"] ?? "-")
print("locale", Locale.current.identifier, "zone", TimeZone.current.identifier, "calendar", Calendar.current.timeZone.identifier, Calendar.current.firstWeekday)
func show(_ when: String) {
    let d = Date(timeIntervalSince1970: 1794598245)
    let f = DateFormatter(); f.dateStyle = .full; f.timeStyle = .short
    let n = NumberFormatter(); n.numberStyle = .decimal
    print(when, "|", f.string(from: d), "|", f.locale.identifier, "|", d.formatted(date: .abbreviated, time: .shortened), "|", n.string(from: 1234567.5) ?? "-", "|", 1234567.5.formatted(), "|", Calendar.current.component(.hour, from: d))
}
show("start")
NSTimeZone.default = TimeZone(identifier: "Asia/Tokyo")!
show("zone set")
UserDefaults.standard.set("de_DE", forKey: "AppleLocale")
UserDefaults.standard.set(["de"], forKey: "AppleLanguages")
print("locale", Locale.current.identifier)
show("defaults set")
