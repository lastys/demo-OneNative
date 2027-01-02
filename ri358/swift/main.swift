import Foundation
// The same lines as Main.kt prints from the converted types.
func show(_ name: String, _ text: String) { print("\(name) | " + text.map { "\u{a0}\u{202f}\u{2009}".contains($0) ? " " : String($0) }.joined()) }
NSTimeZone.default = TimeZone(identifier: "America/New_York")!
let day = Date(timeIntervalSince1970: 1_794_580_200)
let meeting = MeetingText(date: day)
show("MeetingText.short", meeting.short)
show("MeetingText.long", meeting.long)
show("MeetingText.picked", meeting.picked(true) + " / " + meeting.picked(false))
show("Money", Money(amount: 0.129).price + " / " + Money(amount: 0.129).percent)
show("Date.tomorrow", String(Int(day.tomorrow.timeIntervalSince1970)))
show("Date.monthDay", String(day.monthDay))
let use = Use(when: day)
show("Use.a", use.a)
show("Use.b", String(Int(use.b.timeIntervalSince1970)))
show("Use.c", use.c)
show("Use.d", use.d)
show("Use.e", use.e)
show("Use.g", use.g)
show("Use.h", use.h)
show("Use.i", use.i)
show("Setup", "\(Setup.brief.style == .short) \(Setup.brief.part == .day) \(Setup.monthly.style == .long) \(Setup.monthly.part == .month) \(Setup.named("x").style == .full) \(Setup.named("y").style == .none)")
show("Member", "\(Member.one.style == .short) \(Member.one.width == .long) \(Member.two.style == .medium) \(Member.two.width == .short)")
