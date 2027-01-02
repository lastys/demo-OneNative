// remaining-issues 96: what Swift says of texts whose characters are several UTF-16 units each.
func show(_ s: String) -> String { s.unicodeScalars.map { $0.value >= 32 && $0.value < 127 ? String($0) : "\\u{" + String($0.value, radix: 16, uppercase: true) + "}" }.joined() }
let texts: [(String, String)] = [
    ("family", "\u{1F468}\u{200D}\u{1F469}\u{200D}\u{1F467}\u{200D}\u{1F466}!"),
    ("flags", "\u{1F1F0}\u{1F1ED}\u{1F1EB}\u{1F1F7}"),
    ("combining", "e\u{301}a\u{323}\u{302}"),
    ("crlf", "a\u{D}\u{A}b\u{A}"),
    ("khmer", "\u{1780}\u{17D2}\u{179A}\u{17BB}\u{1798}"),
    ("khmer2", "\u{179F}\u{17BD}\u{179F}\u{17D2}\u{178F}\u{17B8}"),
    ("keycap", "1\u{FE0F}\u{20E3}2"),
    ("heart", "\u{2764}\u{FE0F}a"),
    ("hangul", "\u{1112}\u{1161}\u{11AB}x"),
    ("thai", "\u{E01}\u{E33}"),
    ("devanagari", "\u{928}\u{92E}\u{938}\u{94D}\u{924}\u{947}"),
    ("tones", "\u{1F44D}\u{1F3FD}\u{1F44B}\u{1F3FF}"),
    ("health", "\u{1F9D1}\u{1F3FD}\u{200D}\u{2695}\u{FE0F}"),
    ("tag", "\u{1F3F4}\u{E0067}\u{E0062}\u{E0073}\u{E0063}\u{E0074}\u{E007F}"),
    ("copyright", "\u{A9}\u{FE0F}\u{AE}"),
    ("zwnj", "a\u{200C}b"),
]
for (i, (name, text)) in texts.enumerated() {
    print("Characters.\(name)#\(i).count = \(text.count)")
    print("Characters.\(name)#\(i).units = \(text.utf16.count)")
    print("Characters.\(name)#\(i).first = \(show(String(text.prefix(1))))")
    print("Characters.\(name)#\(i).rest = \(show(String(text.dropFirst(1))))")
    print("Characters.\(name)#\(i).last = \(show(String(text.suffix(1))))")
    print("Characters.\(name)#\(i).cut = \(show(String(text.dropLast(1))))")
}
