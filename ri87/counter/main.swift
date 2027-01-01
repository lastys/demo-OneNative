// Remaining-issues 31: logic parity vectors, written by `OneNative logic`. Compile with the project's own Foundation-only files.
import Foundation

func onenativeQuote(_ s: String) -> String {
    var r = "\""
    for u in s.unicodeScalars {
        if u == "\"" { r += "\\\"" } else if u == "\\" { r += "\\\\" }
        else if u.value < 0x20 || u.value > 0x7E { r += "\\u{" + String(u.value, radix: 16, uppercase: true) + "}" }
        else { r.unicodeScalars.append(u) }
    }
    return r + "\""
}
func onenativeDouble(_ d: Double) -> String {
    let bits = String(d.bitPattern, radix: 16)
    return "double:" + String(repeating: "0", count: 16 - bits.count) + bits
}
// FileHandle writes at once (no buffer), so what a vector printed before a trap is kept, without the C runtime's `stdout`, which is spelled differently on Windows.
func onenativePrint(_ line: String) {
    FileHandle.standardOutput.write((line + "\n").data(using: .utf8)!)
}
func onenativeEmit(_ id: String, _ property: String, _ value: () -> String) {
    onenativePrint(id + "." + property + " = " + value())
}

#if canImport(Combine)
import Combine
#else
// Remaining-issues 87: Combine is Apple's; off a Mac a view model's state is held the same way without it.
protocol ObservableObject: AnyObject {}
@propertyWrapper struct Published<Value> {
    var wrappedValue: Value
    init(wrappedValue: Value) { self.wrappedValue = wrappedValue }
}
#endif
func onenativeDescribe_Item(_ v: Item) -> String {
    var parts: [String] = []
    parts.append("done=" + String(v.done))
    parts.append("title=" + onenativeQuote(v.title))
    return "{" + parts.joined(separator: ", ") + "}"
}

let onenativeVectors: [(String, () -> Void)] = [
    ("Filter#0", {
        let v: Filter = Filter.all
        onenativeEmit("Filter#0", "self") { ("case:" + String(describing: v)) }
        onenativeEmit("Filter#0", "rawValue") { onenativeQuote(v.rawValue) }
    }),
    ("Filter#1", {
        let v: Filter = Filter.done
        onenativeEmit("Filter#1", "self") { ("case:" + String(describing: v)) }
        onenativeEmit("Filter#1", "rawValue") { onenativeQuote(v.rawValue) }
    }),
    ("Filter#2", {
        let v: Filter = Filter.open
        onenativeEmit("Filter#2", "self") { ("case:" + String(describing: v)) }
        onenativeEmit("Filter#2", "rawValue") { onenativeQuote(v.rawValue) }
    }),
    ("Item#0", {
        let v: Item = Item(title: "Hello", done: true)
        onenativeEmit("Item#0", "title") { onenativeQuote(v.title) }
        onenativeEmit("Item#0", "done") { String(v.done) }
    }),
    ("Item#1", {
        let v: Item = Item(title: "", done: true)
        onenativeEmit("Item#1", "title") { onenativeQuote(v.title) }
        onenativeEmit("Item#1", "done") { String(v.done) }
    }),
    ("Item#2", {
        let v: Item = Item(title: "https://example.com/a/b/", done: true)
        onenativeEmit("Item#2", "title") { onenativeQuote(v.title) }
        onenativeEmit("Item#2", "done") { String(v.done) }
    }),
    ("Item#3", {
        let v: Item = Item(title: "  padded text  ", done: true)
        onenativeEmit("Item#3", "title") { onenativeQuote(v.title) }
        onenativeEmit("Item#3", "done") { String(v.done) }
    }),
    ("Item#4", {
        let v: Item = Item(title: "\u{DC}n\u{EF}c\u{F6}d\u{E9}", done: true)
        onenativeEmit("Item#4", "title") { onenativeQuote(v.title) }
        onenativeEmit("Item#4", "done") { String(v.done) }
    }),
    ("Item#5", {
        let v: Item = Item(title: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}", done: true)
        onenativeEmit("Item#5", "title") { onenativeQuote(v.title) }
        onenativeEmit("Item#5", "done") { String(v.done) }
    }),
    ("Item#6", {
        let v: Item = Item(title: "Hello", done: false)
        onenativeEmit("Item#6", "title") { onenativeQuote(v.title) }
        onenativeEmit("Item#6", "done") { String(v.done) }
    }),
    ("CounterViewModel#0", {
        let v = CounterViewModel()
        onenativeEmit("CounterViewModel#0", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#0", "0.init.items") { ("[" + (v.items).map { (x0: Item) -> String in onenativeDescribe_Item(x0) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#0", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#0", "0.init.message") { ((v.message).map { (x1: String) -> String in onenativeQuote(x1) } ?? "nil") }
        onenativeEmit("CounterViewModel#0", "0.init.visible") { ("[" + (v.visible).map { (x2: Item) -> String in onenativeDescribe_Item(x2) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#0", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#0", "1.increment().items") { ("[" + (v.items).map { (x3: Item) -> String in onenativeDescribe_Item(x3) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#0", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#0", "1.increment().message") { ((v.message).map { (x4: String) -> String in onenativeQuote(x4) } ?? "nil") }
        onenativeEmit("CounterViewModel#0", "1.increment().visible") { ("[" + (v.visible).map { (x5: Item) -> String in onenativeDescribe_Item(x5) }.joined(separator: ", ") + "]") }
        v.add(title: "Hello")
        onenativeEmit("CounterViewModel#0", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#0", "2.add(title:).items") { ("[" + (v.items).map { (x6: Item) -> String in onenativeDescribe_Item(x6) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#0", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#0", "2.add(title:).message") { ((v.message).map { (x7: String) -> String in onenativeQuote(x7) } ?? "nil") }
        onenativeEmit("CounterViewModel#0", "2.add(title:).visible") { ("[" + (v.visible).map { (x8: Item) -> String in onenativeDescribe_Item(x8) }.joined(separator: ", ") + "]") }
        v.toggle(index: 42)
        onenativeEmit("CounterViewModel#0", "3.toggle(index:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#0", "3.toggle(index:).items") { ("[" + (v.items).map { (x9: Item) -> String in onenativeDescribe_Item(x9) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#0", "3.toggle(index:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#0", "3.toggle(index:).message") { ((v.message).map { (x10: String) -> String in onenativeQuote(x10) } ?? "nil") }
        onenativeEmit("CounterViewModel#0", "3.toggle(index:).visible") { ("[" + (v.visible).map { (x11: Item) -> String in onenativeDescribe_Item(x11) }.joined(separator: ", ") + "]") }
        v.reset()
        onenativeEmit("CounterViewModel#0", "4.reset().count") { String(v.count) }
        onenativeEmit("CounterViewModel#0", "4.reset().items") { ("[" + (v.items).map { (x12: Item) -> String in onenativeDescribe_Item(x12) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#0", "4.reset().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#0", "4.reset().message") { ((v.message).map { (x13: String) -> String in onenativeQuote(x13) } ?? "nil") }
        onenativeEmit("CounterViewModel#0", "4.reset().visible") { ("[" + (v.visible).map { (x14: Item) -> String in onenativeDescribe_Item(x14) }.joined(separator: ", ") + "]") }
    }),
    ("CounterViewModel#1", {
        let v = CounterViewModel(step: 42)
        onenativeEmit("CounterViewModel#1", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#1", "0.init.items") { ("[" + (v.items).map { (x15: Item) -> String in onenativeDescribe_Item(x15) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#1", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#1", "0.init.message") { ((v.message).map { (x16: String) -> String in onenativeQuote(x16) } ?? "nil") }
        onenativeEmit("CounterViewModel#1", "0.init.visible") { ("[" + (v.visible).map { (x17: Item) -> String in onenativeDescribe_Item(x17) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#1", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#1", "1.increment().items") { ("[" + (v.items).map { (x18: Item) -> String in onenativeDescribe_Item(x18) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#1", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#1", "1.increment().message") { ((v.message).map { (x19: String) -> String in onenativeQuote(x19) } ?? "nil") }
        onenativeEmit("CounterViewModel#1", "1.increment().visible") { ("[" + (v.visible).map { (x20: Item) -> String in onenativeDescribe_Item(x20) }.joined(separator: ", ") + "]") }
        v.add(title: "Hello")
        onenativeEmit("CounterViewModel#1", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#1", "2.add(title:).items") { ("[" + (v.items).map { (x21: Item) -> String in onenativeDescribe_Item(x21) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#1", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#1", "2.add(title:).message") { ((v.message).map { (x22: String) -> String in onenativeQuote(x22) } ?? "nil") }
        onenativeEmit("CounterViewModel#1", "2.add(title:).visible") { ("[" + (v.visible).map { (x23: Item) -> String in onenativeDescribe_Item(x23) }.joined(separator: ", ") + "]") }
        v.toggle(index: 42)
        onenativeEmit("CounterViewModel#1", "3.toggle(index:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#1", "3.toggle(index:).items") { ("[" + (v.items).map { (x24: Item) -> String in onenativeDescribe_Item(x24) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#1", "3.toggle(index:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#1", "3.toggle(index:).message") { ((v.message).map { (x25: String) -> String in onenativeQuote(x25) } ?? "nil") }
        onenativeEmit("CounterViewModel#1", "3.toggle(index:).visible") { ("[" + (v.visible).map { (x26: Item) -> String in onenativeDescribe_Item(x26) }.joined(separator: ", ") + "]") }
        v.reset()
        onenativeEmit("CounterViewModel#1", "4.reset().count") { String(v.count) }
        onenativeEmit("CounterViewModel#1", "4.reset().items") { ("[" + (v.items).map { (x27: Item) -> String in onenativeDescribe_Item(x27) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#1", "4.reset().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#1", "4.reset().message") { ((v.message).map { (x28: String) -> String in onenativeQuote(x28) } ?? "nil") }
        onenativeEmit("CounterViewModel#1", "4.reset().visible") { ("[" + (v.visible).map { (x29: Item) -> String in onenativeDescribe_Item(x29) }.joined(separator: ", ") + "]") }
    }),
    ("CounterViewModel#2", {
        let v = CounterViewModel(step: 0)
        onenativeEmit("CounterViewModel#2", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#2", "0.init.items") { ("[" + (v.items).map { (x30: Item) -> String in onenativeDescribe_Item(x30) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#2", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#2", "0.init.message") { ((v.message).map { (x31: String) -> String in onenativeQuote(x31) } ?? "nil") }
        onenativeEmit("CounterViewModel#2", "0.init.visible") { ("[" + (v.visible).map { (x32: Item) -> String in onenativeDescribe_Item(x32) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#2", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#2", "1.increment().items") { ("[" + (v.items).map { (x33: Item) -> String in onenativeDescribe_Item(x33) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#2", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#2", "1.increment().message") { ((v.message).map { (x34: String) -> String in onenativeQuote(x34) } ?? "nil") }
        onenativeEmit("CounterViewModel#2", "1.increment().visible") { ("[" + (v.visible).map { (x35: Item) -> String in onenativeDescribe_Item(x35) }.joined(separator: ", ") + "]") }
        v.add(title: "Hello")
        onenativeEmit("CounterViewModel#2", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#2", "2.add(title:).items") { ("[" + (v.items).map { (x36: Item) -> String in onenativeDescribe_Item(x36) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#2", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#2", "2.add(title:).message") { ((v.message).map { (x37: String) -> String in onenativeQuote(x37) } ?? "nil") }
        onenativeEmit("CounterViewModel#2", "2.add(title:).visible") { ("[" + (v.visible).map { (x38: Item) -> String in onenativeDescribe_Item(x38) }.joined(separator: ", ") + "]") }
        v.toggle(index: 42)
        onenativeEmit("CounterViewModel#2", "3.toggle(index:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#2", "3.toggle(index:).items") { ("[" + (v.items).map { (x39: Item) -> String in onenativeDescribe_Item(x39) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#2", "3.toggle(index:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#2", "3.toggle(index:).message") { ((v.message).map { (x40: String) -> String in onenativeQuote(x40) } ?? "nil") }
        onenativeEmit("CounterViewModel#2", "3.toggle(index:).visible") { ("[" + (v.visible).map { (x41: Item) -> String in onenativeDescribe_Item(x41) }.joined(separator: ", ") + "]") }
        v.reset()
        onenativeEmit("CounterViewModel#2", "4.reset().count") { String(v.count) }
        onenativeEmit("CounterViewModel#2", "4.reset().items") { ("[" + (v.items).map { (x42: Item) -> String in onenativeDescribe_Item(x42) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#2", "4.reset().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#2", "4.reset().message") { ((v.message).map { (x43: String) -> String in onenativeQuote(x43) } ?? "nil") }
        onenativeEmit("CounterViewModel#2", "4.reset().visible") { ("[" + (v.visible).map { (x44: Item) -> String in onenativeDescribe_Item(x44) }.joined(separator: ", ") + "]") }
    }),
    ("CounterViewModel#3", {
        let v = CounterViewModel(step: -7)
        onenativeEmit("CounterViewModel#3", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#3", "0.init.items") { ("[" + (v.items).map { (x45: Item) -> String in onenativeDescribe_Item(x45) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#3", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#3", "0.init.message") { ((v.message).map { (x46: String) -> String in onenativeQuote(x46) } ?? "nil") }
        onenativeEmit("CounterViewModel#3", "0.init.visible") { ("[" + (v.visible).map { (x47: Item) -> String in onenativeDescribe_Item(x47) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#3", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#3", "1.increment().items") { ("[" + (v.items).map { (x48: Item) -> String in onenativeDescribe_Item(x48) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#3", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#3", "1.increment().message") { ((v.message).map { (x49: String) -> String in onenativeQuote(x49) } ?? "nil") }
        onenativeEmit("CounterViewModel#3", "1.increment().visible") { ("[" + (v.visible).map { (x50: Item) -> String in onenativeDescribe_Item(x50) }.joined(separator: ", ") + "]") }
        v.add(title: "Hello")
        onenativeEmit("CounterViewModel#3", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#3", "2.add(title:).items") { ("[" + (v.items).map { (x51: Item) -> String in onenativeDescribe_Item(x51) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#3", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#3", "2.add(title:).message") { ((v.message).map { (x52: String) -> String in onenativeQuote(x52) } ?? "nil") }
        onenativeEmit("CounterViewModel#3", "2.add(title:).visible") { ("[" + (v.visible).map { (x53: Item) -> String in onenativeDescribe_Item(x53) }.joined(separator: ", ") + "]") }
        v.toggle(index: 42)
        onenativeEmit("CounterViewModel#3", "3.toggle(index:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#3", "3.toggle(index:).items") { ("[" + (v.items).map { (x54: Item) -> String in onenativeDescribe_Item(x54) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#3", "3.toggle(index:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#3", "3.toggle(index:).message") { ((v.message).map { (x55: String) -> String in onenativeQuote(x55) } ?? "nil") }
        onenativeEmit("CounterViewModel#3", "3.toggle(index:).visible") { ("[" + (v.visible).map { (x56: Item) -> String in onenativeDescribe_Item(x56) }.joined(separator: ", ") + "]") }
        v.reset()
        onenativeEmit("CounterViewModel#3", "4.reset().count") { String(v.count) }
        onenativeEmit("CounterViewModel#3", "4.reset().items") { ("[" + (v.items).map { (x57: Item) -> String in onenativeDescribe_Item(x57) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#3", "4.reset().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#3", "4.reset().message") { ((v.message).map { (x58: String) -> String in onenativeQuote(x58) } ?? "nil") }
        onenativeEmit("CounterViewModel#3", "4.reset().visible") { ("[" + (v.visible).map { (x59: Item) -> String in onenativeDescribe_Item(x59) }.joined(separator: ", ") + "]") }
    }),
    ("CounterViewModel#4", {
        let v = CounterViewModel(step: 2147483647)
        onenativeEmit("CounterViewModel#4", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#4", "0.init.items") { ("[" + (v.items).map { (x60: Item) -> String in onenativeDescribe_Item(x60) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#4", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#4", "0.init.message") { ((v.message).map { (x61: String) -> String in onenativeQuote(x61) } ?? "nil") }
        onenativeEmit("CounterViewModel#4", "0.init.visible") { ("[" + (v.visible).map { (x62: Item) -> String in onenativeDescribe_Item(x62) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#4", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#4", "1.increment().items") { ("[" + (v.items).map { (x63: Item) -> String in onenativeDescribe_Item(x63) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#4", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#4", "1.increment().message") { ((v.message).map { (x64: String) -> String in onenativeQuote(x64) } ?? "nil") }
        onenativeEmit("CounterViewModel#4", "1.increment().visible") { ("[" + (v.visible).map { (x65: Item) -> String in onenativeDescribe_Item(x65) }.joined(separator: ", ") + "]") }
        v.add(title: "Hello")
        onenativeEmit("CounterViewModel#4", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#4", "2.add(title:).items") { ("[" + (v.items).map { (x66: Item) -> String in onenativeDescribe_Item(x66) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#4", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#4", "2.add(title:).message") { ((v.message).map { (x67: String) -> String in onenativeQuote(x67) } ?? "nil") }
        onenativeEmit("CounterViewModel#4", "2.add(title:).visible") { ("[" + (v.visible).map { (x68: Item) -> String in onenativeDescribe_Item(x68) }.joined(separator: ", ") + "]") }
        v.toggle(index: 42)
        onenativeEmit("CounterViewModel#4", "3.toggle(index:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#4", "3.toggle(index:).items") { ("[" + (v.items).map { (x69: Item) -> String in onenativeDescribe_Item(x69) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#4", "3.toggle(index:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#4", "3.toggle(index:).message") { ((v.message).map { (x70: String) -> String in onenativeQuote(x70) } ?? "nil") }
        onenativeEmit("CounterViewModel#4", "3.toggle(index:).visible") { ("[" + (v.visible).map { (x71: Item) -> String in onenativeDescribe_Item(x71) }.joined(separator: ", ") + "]") }
        v.reset()
        onenativeEmit("CounterViewModel#4", "4.reset().count") { String(v.count) }
        onenativeEmit("CounterViewModel#4", "4.reset().items") { ("[" + (v.items).map { (x72: Item) -> String in onenativeDescribe_Item(x72) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#4", "4.reset().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#4", "4.reset().message") { ((v.message).map { (x73: String) -> String in onenativeQuote(x73) } ?? "nil") }
        onenativeEmit("CounterViewModel#4", "4.reset().visible") { ("[" + (v.visible).map { (x74: Item) -> String in onenativeDescribe_Item(x74) }.joined(separator: ", ") + "]") }
    }),
    ("CounterViewModel#5", {
        let v = CounterViewModel()
        onenativeEmit("CounterViewModel#5", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#5", "0.init.items") { ("[" + (v.items).map { (x75: Item) -> String in onenativeDescribe_Item(x75) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#5", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#5", "0.init.message") { ((v.message).map { (x76: String) -> String in onenativeQuote(x76) } ?? "nil") }
        onenativeEmit("CounterViewModel#5", "0.init.visible") { ("[" + (v.visible).map { (x77: Item) -> String in onenativeDescribe_Item(x77) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#5", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#5", "1.increment().items") { ("[" + (v.items).map { (x78: Item) -> String in onenativeDescribe_Item(x78) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#5", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#5", "1.increment().message") { ((v.message).map { (x79: String) -> String in onenativeQuote(x79) } ?? "nil") }
        onenativeEmit("CounterViewModel#5", "1.increment().visible") { ("[" + (v.visible).map { (x80: Item) -> String in onenativeDescribe_Item(x80) }.joined(separator: ", ") + "]") }
        v.add(title: "")
        onenativeEmit("CounterViewModel#5", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#5", "2.add(title:).items") { ("[" + (v.items).map { (x81: Item) -> String in onenativeDescribe_Item(x81) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#5", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#5", "2.add(title:).message") { ((v.message).map { (x82: String) -> String in onenativeQuote(x82) } ?? "nil") }
        onenativeEmit("CounterViewModel#5", "2.add(title:).visible") { ("[" + (v.visible).map { (x83: Item) -> String in onenativeDescribe_Item(x83) }.joined(separator: ", ") + "]") }
    }),
    ("CounterViewModel#6", {
        let v = CounterViewModel()
        onenativeEmit("CounterViewModel#6", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#6", "0.init.items") { ("[" + (v.items).map { (x84: Item) -> String in onenativeDescribe_Item(x84) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#6", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#6", "0.init.message") { ((v.message).map { (x85: String) -> String in onenativeQuote(x85) } ?? "nil") }
        onenativeEmit("CounterViewModel#6", "0.init.visible") { ("[" + (v.visible).map { (x86: Item) -> String in onenativeDescribe_Item(x86) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#6", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#6", "1.increment().items") { ("[" + (v.items).map { (x87: Item) -> String in onenativeDescribe_Item(x87) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#6", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#6", "1.increment().message") { ((v.message).map { (x88: String) -> String in onenativeQuote(x88) } ?? "nil") }
        onenativeEmit("CounterViewModel#6", "1.increment().visible") { ("[" + (v.visible).map { (x89: Item) -> String in onenativeDescribe_Item(x89) }.joined(separator: ", ") + "]") }
        v.add(title: "https://example.com/a/b/")
        onenativeEmit("CounterViewModel#6", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#6", "2.add(title:).items") { ("[" + (v.items).map { (x90: Item) -> String in onenativeDescribe_Item(x90) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#6", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#6", "2.add(title:).message") { ((v.message).map { (x91: String) -> String in onenativeQuote(x91) } ?? "nil") }
        onenativeEmit("CounterViewModel#6", "2.add(title:).visible") { ("[" + (v.visible).map { (x92: Item) -> String in onenativeDescribe_Item(x92) }.joined(separator: ", ") + "]") }
    }),
    ("CounterViewModel#7", {
        let v = CounterViewModel()
        onenativeEmit("CounterViewModel#7", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#7", "0.init.items") { ("[" + (v.items).map { (x93: Item) -> String in onenativeDescribe_Item(x93) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#7", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#7", "0.init.message") { ((v.message).map { (x94: String) -> String in onenativeQuote(x94) } ?? "nil") }
        onenativeEmit("CounterViewModel#7", "0.init.visible") { ("[" + (v.visible).map { (x95: Item) -> String in onenativeDescribe_Item(x95) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#7", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#7", "1.increment().items") { ("[" + (v.items).map { (x96: Item) -> String in onenativeDescribe_Item(x96) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#7", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#7", "1.increment().message") { ((v.message).map { (x97: String) -> String in onenativeQuote(x97) } ?? "nil") }
        onenativeEmit("CounterViewModel#7", "1.increment().visible") { ("[" + (v.visible).map { (x98: Item) -> String in onenativeDescribe_Item(x98) }.joined(separator: ", ") + "]") }
        v.add(title: "  padded text  ")
        onenativeEmit("CounterViewModel#7", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#7", "2.add(title:).items") { ("[" + (v.items).map { (x99: Item) -> String in onenativeDescribe_Item(x99) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#7", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#7", "2.add(title:).message") { ((v.message).map { (x100: String) -> String in onenativeQuote(x100) } ?? "nil") }
        onenativeEmit("CounterViewModel#7", "2.add(title:).visible") { ("[" + (v.visible).map { (x101: Item) -> String in onenativeDescribe_Item(x101) }.joined(separator: ", ") + "]") }
    }),
    ("CounterViewModel#8", {
        let v = CounterViewModel()
        onenativeEmit("CounterViewModel#8", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#8", "0.init.items") { ("[" + (v.items).map { (x102: Item) -> String in onenativeDescribe_Item(x102) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#8", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#8", "0.init.message") { ((v.message).map { (x103: String) -> String in onenativeQuote(x103) } ?? "nil") }
        onenativeEmit("CounterViewModel#8", "0.init.visible") { ("[" + (v.visible).map { (x104: Item) -> String in onenativeDescribe_Item(x104) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#8", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#8", "1.increment().items") { ("[" + (v.items).map { (x105: Item) -> String in onenativeDescribe_Item(x105) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#8", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#8", "1.increment().message") { ((v.message).map { (x106: String) -> String in onenativeQuote(x106) } ?? "nil") }
        onenativeEmit("CounterViewModel#8", "1.increment().visible") { ("[" + (v.visible).map { (x107: Item) -> String in onenativeDescribe_Item(x107) }.joined(separator: ", ") + "]") }
        v.add(title: "\u{DC}n\u{EF}c\u{F6}d\u{E9}")
        onenativeEmit("CounterViewModel#8", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#8", "2.add(title:).items") { ("[" + (v.items).map { (x108: Item) -> String in onenativeDescribe_Item(x108) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#8", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#8", "2.add(title:).message") { ((v.message).map { (x109: String) -> String in onenativeQuote(x109) } ?? "nil") }
        onenativeEmit("CounterViewModel#8", "2.add(title:).visible") { ("[" + (v.visible).map { (x110: Item) -> String in onenativeDescribe_Item(x110) }.joined(separator: ", ") + "]") }
    }),
    ("CounterViewModel#9", {
        let v = CounterViewModel()
        onenativeEmit("CounterViewModel#9", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#9", "0.init.items") { ("[" + (v.items).map { (x111: Item) -> String in onenativeDescribe_Item(x111) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#9", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#9", "0.init.message") { ((v.message).map { (x112: String) -> String in onenativeQuote(x112) } ?? "nil") }
        onenativeEmit("CounterViewModel#9", "0.init.visible") { ("[" + (v.visible).map { (x113: Item) -> String in onenativeDescribe_Item(x113) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#9", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#9", "1.increment().items") { ("[" + (v.items).map { (x114: Item) -> String in onenativeDescribe_Item(x114) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#9", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#9", "1.increment().message") { ((v.message).map { (x115: String) -> String in onenativeQuote(x115) } ?? "nil") }
        onenativeEmit("CounterViewModel#9", "1.increment().visible") { ("[" + (v.visible).map { (x116: Item) -> String in onenativeDescribe_Item(x116) }.joined(separator: ", ") + "]") }
        v.add(title: "\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}\u{1F44D}\u{1F3FD}")
        onenativeEmit("CounterViewModel#9", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#9", "2.add(title:).items") { ("[" + (v.items).map { (x117: Item) -> String in onenativeDescribe_Item(x117) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#9", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#9", "2.add(title:).message") { ((v.message).map { (x118: String) -> String in onenativeQuote(x118) } ?? "nil") }
        onenativeEmit("CounterViewModel#9", "2.add(title:).visible") { ("[" + (v.visible).map { (x119: Item) -> String in onenativeDescribe_Item(x119) }.joined(separator: ", ") + "]") }
    }),
    ("CounterViewModel#10", {
        let v = CounterViewModel()
        onenativeEmit("CounterViewModel#10", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#10", "0.init.items") { ("[" + (v.items).map { (x120: Item) -> String in onenativeDescribe_Item(x120) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#10", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#10", "0.init.message") { ((v.message).map { (x121: String) -> String in onenativeQuote(x121) } ?? "nil") }
        onenativeEmit("CounterViewModel#10", "0.init.visible") { ("[" + (v.visible).map { (x122: Item) -> String in onenativeDescribe_Item(x122) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#10", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#10", "1.increment().items") { ("[" + (v.items).map { (x123: Item) -> String in onenativeDescribe_Item(x123) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#10", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#10", "1.increment().message") { ((v.message).map { (x124: String) -> String in onenativeQuote(x124) } ?? "nil") }
        onenativeEmit("CounterViewModel#10", "1.increment().visible") { ("[" + (v.visible).map { (x125: Item) -> String in onenativeDescribe_Item(x125) }.joined(separator: ", ") + "]") }
        v.add(title: "Hello")
        onenativeEmit("CounterViewModel#10", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#10", "2.add(title:).items") { ("[" + (v.items).map { (x126: Item) -> String in onenativeDescribe_Item(x126) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#10", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#10", "2.add(title:).message") { ((v.message).map { (x127: String) -> String in onenativeQuote(x127) } ?? "nil") }
        onenativeEmit("CounterViewModel#10", "2.add(title:).visible") { ("[" + (v.visible).map { (x128: Item) -> String in onenativeDescribe_Item(x128) }.joined(separator: ", ") + "]") }
        v.toggle(index: 0)
        onenativeEmit("CounterViewModel#10", "3.toggle(index:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#10", "3.toggle(index:).items") { ("[" + (v.items).map { (x129: Item) -> String in onenativeDescribe_Item(x129) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#10", "3.toggle(index:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#10", "3.toggle(index:).message") { ((v.message).map { (x130: String) -> String in onenativeQuote(x130) } ?? "nil") }
        onenativeEmit("CounterViewModel#10", "3.toggle(index:).visible") { ("[" + (v.visible).map { (x131: Item) -> String in onenativeDescribe_Item(x131) }.joined(separator: ", ") + "]") }
    }),
    ("CounterViewModel#11", {
        let v = CounterViewModel()
        onenativeEmit("CounterViewModel#11", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#11", "0.init.items") { ("[" + (v.items).map { (x132: Item) -> String in onenativeDescribe_Item(x132) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#11", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#11", "0.init.message") { ((v.message).map { (x133: String) -> String in onenativeQuote(x133) } ?? "nil") }
        onenativeEmit("CounterViewModel#11", "0.init.visible") { ("[" + (v.visible).map { (x134: Item) -> String in onenativeDescribe_Item(x134) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#11", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#11", "1.increment().items") { ("[" + (v.items).map { (x135: Item) -> String in onenativeDescribe_Item(x135) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#11", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#11", "1.increment().message") { ((v.message).map { (x136: String) -> String in onenativeQuote(x136) } ?? "nil") }
        onenativeEmit("CounterViewModel#11", "1.increment().visible") { ("[" + (v.visible).map { (x137: Item) -> String in onenativeDescribe_Item(x137) }.joined(separator: ", ") + "]") }
        v.add(title: "Hello")
        onenativeEmit("CounterViewModel#11", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#11", "2.add(title:).items") { ("[" + (v.items).map { (x138: Item) -> String in onenativeDescribe_Item(x138) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#11", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#11", "2.add(title:).message") { ((v.message).map { (x139: String) -> String in onenativeQuote(x139) } ?? "nil") }
        onenativeEmit("CounterViewModel#11", "2.add(title:).visible") { ("[" + (v.visible).map { (x140: Item) -> String in onenativeDescribe_Item(x140) }.joined(separator: ", ") + "]") }
        v.toggle(index: -7)
        onenativeEmit("CounterViewModel#11", "3.toggle(index:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#11", "3.toggle(index:).items") { ("[" + (v.items).map { (x141: Item) -> String in onenativeDescribe_Item(x141) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#11", "3.toggle(index:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#11", "3.toggle(index:).message") { ((v.message).map { (x142: String) -> String in onenativeQuote(x142) } ?? "nil") }
        onenativeEmit("CounterViewModel#11", "3.toggle(index:).visible") { ("[" + (v.visible).map { (x143: Item) -> String in onenativeDescribe_Item(x143) }.joined(separator: ", ") + "]") }
    }),
    ("CounterViewModel#12", {
        let v = CounterViewModel()
        onenativeEmit("CounterViewModel#12", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#12", "0.init.items") { ("[" + (v.items).map { (x144: Item) -> String in onenativeDescribe_Item(x144) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#12", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#12", "0.init.message") { ((v.message).map { (x145: String) -> String in onenativeQuote(x145) } ?? "nil") }
        onenativeEmit("CounterViewModel#12", "0.init.visible") { ("[" + (v.visible).map { (x146: Item) -> String in onenativeDescribe_Item(x146) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#12", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#12", "1.increment().items") { ("[" + (v.items).map { (x147: Item) -> String in onenativeDescribe_Item(x147) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#12", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#12", "1.increment().message") { ((v.message).map { (x148: String) -> String in onenativeQuote(x148) } ?? "nil") }
        onenativeEmit("CounterViewModel#12", "1.increment().visible") { ("[" + (v.visible).map { (x149: Item) -> String in onenativeDescribe_Item(x149) }.joined(separator: ", ") + "]") }
        v.add(title: "Hello")
        onenativeEmit("CounterViewModel#12", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#12", "2.add(title:).items") { ("[" + (v.items).map { (x150: Item) -> String in onenativeDescribe_Item(x150) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#12", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#12", "2.add(title:).message") { ((v.message).map { (x151: String) -> String in onenativeQuote(x151) } ?? "nil") }
        onenativeEmit("CounterViewModel#12", "2.add(title:).visible") { ("[" + (v.visible).map { (x152: Item) -> String in onenativeDescribe_Item(x152) }.joined(separator: ", ") + "]") }
        v.toggle(index: 2147483647)
        onenativeEmit("CounterViewModel#12", "3.toggle(index:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#12", "3.toggle(index:).items") { ("[" + (v.items).map { (x153: Item) -> String in onenativeDescribe_Item(x153) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#12", "3.toggle(index:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#12", "3.toggle(index:).message") { ((v.message).map { (x154: String) -> String in onenativeQuote(x154) } ?? "nil") }
        onenativeEmit("CounterViewModel#12", "3.toggle(index:).visible") { ("[" + (v.visible).map { (x155: Item) -> String in onenativeDescribe_Item(x155) }.joined(separator: ", ") + "]") }
    }),
    ("CounterViewModel#13", {
        let v = CounterViewModel()
        onenativeEmit("CounterViewModel#13", "0.init.count") { String(v.count) }
        onenativeEmit("CounterViewModel#13", "0.init.items") { ("[" + (v.items).map { (x156: Item) -> String in onenativeDescribe_Item(x156) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#13", "0.init.filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#13", "0.init.message") { ((v.message).map { (x157: String) -> String in onenativeQuote(x157) } ?? "nil") }
        onenativeEmit("CounterViewModel#13", "0.init.visible") { ("[" + (v.visible).map { (x158: Item) -> String in onenativeDescribe_Item(x158) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#13", "1.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#13", "1.increment().items") { ("[" + (v.items).map { (x159: Item) -> String in onenativeDescribe_Item(x159) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#13", "1.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#13", "1.increment().message") { ((v.message).map { (x160: String) -> String in onenativeQuote(x160) } ?? "nil") }
        onenativeEmit("CounterViewModel#13", "1.increment().visible") { ("[" + (v.visible).map { (x161: Item) -> String in onenativeDescribe_Item(x161) }.joined(separator: ", ") + "]") }
        v.add(title: "Hello")
        onenativeEmit("CounterViewModel#13", "2.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#13", "2.add(title:).items") { ("[" + (v.items).map { (x162: Item) -> String in onenativeDescribe_Item(x162) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#13", "2.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#13", "2.add(title:).message") { ((v.message).map { (x163: String) -> String in onenativeQuote(x163) } ?? "nil") }
        onenativeEmit("CounterViewModel#13", "2.add(title:).visible") { ("[" + (v.visible).map { (x164: Item) -> String in onenativeDescribe_Item(x164) }.joined(separator: ", ") + "]") }
        v.toggle(index: 42)
        onenativeEmit("CounterViewModel#13", "3.toggle(index:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#13", "3.toggle(index:).items") { ("[" + (v.items).map { (x165: Item) -> String in onenativeDescribe_Item(x165) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#13", "3.toggle(index:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#13", "3.toggle(index:).message") { ((v.message).map { (x166: String) -> String in onenativeQuote(x166) } ?? "nil") }
        onenativeEmit("CounterViewModel#13", "3.toggle(index:).visible") { ("[" + (v.visible).map { (x167: Item) -> String in onenativeDescribe_Item(x167) }.joined(separator: ", ") + "]") }
        v.reset()
        onenativeEmit("CounterViewModel#13", "4.reset().count") { String(v.count) }
        onenativeEmit("CounterViewModel#13", "4.reset().items") { ("[" + (v.items).map { (x168: Item) -> String in onenativeDescribe_Item(x168) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#13", "4.reset().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#13", "4.reset().message") { ((v.message).map { (x169: String) -> String in onenativeQuote(x169) } ?? "nil") }
        onenativeEmit("CounterViewModel#13", "4.reset().visible") { ("[" + (v.visible).map { (x170: Item) -> String in onenativeDescribe_Item(x170) }.joined(separator: ", ") + "]") }
        v.increment()
        onenativeEmit("CounterViewModel#13", "5.increment().count") { String(v.count) }
        onenativeEmit("CounterViewModel#13", "5.increment().items") { ("[" + (v.items).map { (x171: Item) -> String in onenativeDescribe_Item(x171) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#13", "5.increment().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#13", "5.increment().message") { ((v.message).map { (x172: String) -> String in onenativeQuote(x172) } ?? "nil") }
        onenativeEmit("CounterViewModel#13", "5.increment().visible") { ("[" + (v.visible).map { (x173: Item) -> String in onenativeDescribe_Item(x173) }.joined(separator: ", ") + "]") }
        v.add(title: "Hello")
        onenativeEmit("CounterViewModel#13", "6.add(title:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#13", "6.add(title:).items") { ("[" + (v.items).map { (x174: Item) -> String in onenativeDescribe_Item(x174) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#13", "6.add(title:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#13", "6.add(title:).message") { ((v.message).map { (x175: String) -> String in onenativeQuote(x175) } ?? "nil") }
        onenativeEmit("CounterViewModel#13", "6.add(title:).visible") { ("[" + (v.visible).map { (x176: Item) -> String in onenativeDescribe_Item(x176) }.joined(separator: ", ") + "]") }
        v.toggle(index: 42)
        onenativeEmit("CounterViewModel#13", "7.toggle(index:).count") { String(v.count) }
        onenativeEmit("CounterViewModel#13", "7.toggle(index:).items") { ("[" + (v.items).map { (x177: Item) -> String in onenativeDescribe_Item(x177) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#13", "7.toggle(index:).filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#13", "7.toggle(index:).message") { ((v.message).map { (x178: String) -> String in onenativeQuote(x178) } ?? "nil") }
        onenativeEmit("CounterViewModel#13", "7.toggle(index:).visible") { ("[" + (v.visible).map { (x179: Item) -> String in onenativeDescribe_Item(x179) }.joined(separator: ", ") + "]") }
        v.reset()
        onenativeEmit("CounterViewModel#13", "8.reset().count") { String(v.count) }
        onenativeEmit("CounterViewModel#13", "8.reset().items") { ("[" + (v.items).map { (x180: Item) -> String in onenativeDescribe_Item(x180) }.joined(separator: ", ") + "]") }
        onenativeEmit("CounterViewModel#13", "8.reset().filter") { ("case:" + String(describing: v.filter)) }
        onenativeEmit("CounterViewModel#13", "8.reset().message") { ((v.message).map { (x181: String) -> String in onenativeQuote(x181) } ?? "nil") }
        onenativeEmit("CounterViewModel#13", "8.reset().visible") { ("[" + (v.visible).map { (x182: Item) -> String in onenativeDescribe_Item(x182) }.joined(separator: ", ") + "]") }
    }),
]

var onenativeFrom = 0
if let i = CommandLine.arguments.firstIndex(of: "--from"), i + 1 < CommandLine.arguments.count { onenativeFrom = Int(CommandLine.arguments[i + 1]) ?? 0 }
for (index, vector) in onenativeVectors.enumerated() where index >= onenativeFrom {
    onenativePrint("@" + String(index) + " " + vector.0)
    vector.1()
}
onenativePrint("@end")
