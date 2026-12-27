import SwiftUI
import UIKit

/// ri-245: the phone run of OneNative's remaining-issues ticket 245 (formatting: what ticket 230 left).
/// `Original/` is a screen written for this run: a number field (`TextField(value:format:)`) and the texts of ticket 245 for English, Khmer and German,
/// each with a code (`1a en currency`) so the two phones can be compared line by line: a currency, a relative date, a number in words, an ordinal,
/// a time in a zone given by its seconds (item 1); `MeasurementFormatter` with natural units, the short and narrow relative styles, byte counts and
/// `zeroFormattingBehavior` (item 2); a list, an interval and a verbatim date (item 5's new rules).
/// In the Android demo app the same screen is OneNative's converted Kotlin, untouched (OneNative branch `remaining-issues-245-formatting-what-230-left`).
/// Only this file and the Android entry's Copy button are written by hand.
extension Feature {
    static let ri245Formatting = Feature(
        id: "ri-245",
        title: "Formatting: what 230 left",
        ticket: "remaining-issues 245",
        summary: "iOS to Android: a number field and 37 formatted texts (currency, relative dates, numbers in words, ordinals, a time zone, distances, byte counts, durations, lists, intervals) in English, Khmer and German. On the iPhone the original Swift; in the Android demo app OneNative's converted Kotlin. Copy texts on each phone and paste both to Claude: the texts are recorded in OneNative's parity table.",
        steps: [
            Step(id: "F1 · Number field",
                 whatToDo: "Open \"Formatting\". Tap the Amount field, delete it, type 5678.9 without leaving the field, look at the Value line, then tap Return (or another row).",
                 whatYouShouldSee: "While you type, Value still shows 1,234.50 (or 1.234,50). After Return it shows 5,678.90, and the field shows 5,678.9 with its grouping. The same on both phones."),
            Step(id: "F2 · Texts",
                 whatToDo: "Scroll through the Texts on both phones and compare them row by row (the grey code above each text).",
                 whatYouShouldSee: "Each row has the same text on both phones. Khmer rows are in Khmer script with Khmer or Latin digits as iOS writes them. Note any row that differs."),
            Step(id: "F3 · Copy texts",
                 whatToDo: "Tap \"Copy texts\" at the top on each phone and paste both into the chat with Claude, saying which is the iPhone and which is Android.",
                 whatYouShouldSee: "Starts with \"ri-245 texts\" and the system version, then one line per row: its code and its text."),
            Step(id: "F4 · Phone language",
                 whatToDo: "Set each phone's language to German (Settings), open \"Formatting\" again, tap Copy texts and paste it to Claude. Then set it back.",
                 whatYouShouldSee: "The field and Value use German separators (1.234,5). The \"2d bytes\" rows' first half (ByteCountFormatter, which follows the phone's language) is in German."),
        ],
        entries: [
            Entry(id: "formatting", title: "Formatting") { AnyView(NavigationStack { Ri245CopyTexts() }) },
        ]
    )
}

/// Written by hand: the screen with a Copy texts button above it.
private struct Ri245CopyTexts: View {
    @State private var copied = false

    var body: some View {
        VStack(spacing: 0) {
            Button(copied ? "Copied" : "Copy texts") {
                UIPasteboard.general.string = (["ri-245 texts", "iOS \(UIDevice.current.systemVersion), \(Locale.current.identifier)"] + Ri245Samples.all().map { "\($0.id)\t\($0.text)" }).joined(separator: "\n")
                copied = true
            }
            .buttonStyle(.borderedProminent)
            .padding(8)
            Ri245FormattingView()
        }
    }
}
