import SwiftUI
import UIKit
import Ri31Logic

/// ri-31: one project's vectors as `OneNative logic --embed` wrote them, with what the other platform printed for them.
struct Ri31Suite: Identifiable {
    let id: String
    let title: String
    let direction: String
    let count: Int
    let run: (Int, inout [String]) -> Void
    let expected: [String]

    static let all: [Ri31Suite] = [
        Ri31Suite(id: "jetnews", title: "JetNews", direction: "Android to iOS: OneNative's Swift, compared with Google's Kotlin",
                  count: Ri31JetNews.count, run: Ri31JetNews.run(_:into:), expected: Ri31JetNews.expected),
        Ri31Suite(id: "notes", title: "notes", direction: "iOS to Android: the original Swift, compared with OneNative's Kotlin",
                  count: Ri31Notes.count, run: Ri31Notes.run(_:into:), expected: Ri31Notes.expected),
        Ri31Suite(id: "models", title: "models", direction: "iOS to Android: the original Swift, compared with OneNative's Kotlin",
                  count: Ri31Models.count, run: Ri31Models.run(_:into:), expected: Ri31Models.expected),
    ]
}

/// What the phone has run of a suite, kept in a file so that a Swift trap (which ends the app) loses nothing: the next Run starts after the vector that stopped it.
struct Ri31Progress: Codable {
    var next = 0
    var lines: [String] = []
    var stopped: [Int] = []
}

enum Ri31Store {
    private static var folder: URL {
        let url = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0].appendingPathComponent("ri31", isDirectory: true)
        try? FileManager.default.createDirectory(at: url, withIntermediateDirectories: true)
        return url
    }
    /// The vector being run: written before it runs, removed after, so a file left at launch names the vector that ended the app.
    private static var marker: URL { folder.appendingPathComponent("running.txt") }
    private static func file(_ suite: String) -> URL { folder.appendingPathComponent("\(suite).json") }

    static func load(_ suite: String) -> Ri31Progress {
        guard let data = try? Data(contentsOf: file(suite)), let progress = try? JSONDecoder().decode(Ri31Progress.self, from: data) else { return Ri31Progress() }
        return progress
    }
    static func save(_ progress: Ri31Progress, _ suite: String) {
        if let data = try? JSONEncoder().encode(progress) { try? data.write(to: file(suite), options: .atomic) }
    }
    static func markRunning(_ suite: String, _ index: Int) { try? Data("\(suite) \(index)".utf8).write(to: marker, options: .atomic) }
    static func clearRunning() { try? FileManager.default.removeItem(at: marker) }
    /// The suite and vector that ended the app last time, if one did.
    static func stoppedRun() -> (String, Int)? {
        guard let text = try? String(contentsOf: marker, encoding: .utf8) else { return nil }
        let parts = text.split(separator: " ")
        guard parts.count == 2, let index = Int(parts[1]) else { return nil }
        return (String(parts[0]), index)
    }
    static func reset() {
        clearRunning()
        for suite in Ri31Suite.all { try? FileManager.default.removeItem(at: file(suite.id)) }
    }
}

/// One property that printed differently, or a vector that did not finish.
struct Ri31Difference: Identifiable {
    let id = UUID()
    let vector: Int
    let text: String
}

struct Ri31Comparison {
    var ran = 0
    var agree = 0
    var differences: [Ri31Difference] = []
    var differing: Set<Int> = []
}

enum Ri31Compare {
    /// The lines of each vector, by its index (`@<index> <id>` starts a vector).
    static func byVector(_ lines: [String]) -> [Int: [String]] {
        var groups: [Int: [String]] = [:]
        var current: Int?
        for line in lines {
            if line.hasPrefix("@"), let index = Int(line.dropFirst().prefix(while: { $0 != " " })) {
                current = index
                groups[index] = [line]
            } else if let current {
                groups[current, default: []].append(line)
            }
        }
        return groups
    }

    /// A case name compared as OneNative compares it: `CodeBlock`, `codeBlock` and `CODE_BLOCK` are one case.
    static func normalized(_ line: String) -> String {
        var out = ""
        var rest = Substring(line)
        while let range = rest.range(of: "case:") {
            out += rest[..<range.upperBound]
            rest = rest[range.upperBound...]
            let name = rest.prefix(while: { $0.isLetter || $0.isNumber || $0 == "_" })
            out += name.lowercased().replacingOccurrences(of: "_", with: "")
            rest = rest[name.endIndex...]
        }
        return out + rest
    }

    private static func split(_ line: String) -> (String, String) {
        guard let range = line.range(of: " = ") else { return (line, "") }
        return (String(line[..<range.lowerBound]), String(line[range.upperBound...]))
    }

    static func compare(_ suite: Ri31Suite, _ progress: Ri31Progress) -> Ri31Comparison {
        let phone = byVector(progress.lines)
        let kotlin = byVector(suite.expected)
        var result = Ri31Comparison()
        for index in 0..<suite.count {
            if progress.stopped.contains(index) {
                result.ran += 1
                result.differing.insert(index)
                let id = kotlin[index]?.first.map { String($0.split(separator: " ").last ?? "") } ?? "vector \(index)"
                result.differences.append(Ri31Difference(vector: index, text: "\(id): the iPhone stopped (a Swift trap ended the app)"))
                continue
            }
            guard let got = phone[index] else { continue }
            result.ran += 1
            let want = kotlin[index] ?? []
            if got.map(normalized) == want.map(normalized) { result.agree += 1; continue }
            result.differing.insert(index)
            let gotValues = Dictionary(got.dropFirst().map(split), uniquingKeysWith: { a, _ in a })
            let wantValues = Dictionary(want.dropFirst().map(split), uniquingKeysWith: { a, _ in a })
            for (key, value) in want.dropFirst().map(split) {
                let mine = gotValues[key]
                if mine.map(normalized) != normalized(value) {
                    result.differences.append(Ri31Difference(vector: index, text: "\(key): iPhone \(mine ?? "(not printed)") · Kotlin \(value)"))
                }
            }
            for (key, value) in got.dropFirst().map(split) where wantValues[key] == nil {
                result.differences.append(Ri31Difference(vector: index, text: "\(key): iPhone \(value) · Kotlin (not printed)"))
            }
            if want.isEmpty { result.differences.append(Ri31Difference(vector: index, text: "vector \(index): Kotlin has no lines for it")) }
        }
        return result
    }
}

struct Ri31LogicView: View {
    @State private var progress: [String: Ri31Progress] = [:]
    @State private var running = false
    @State private var copied = false
    @State private var stoppedLastTime: (String, Int)?

    var body: some View {
        NavigationStack {
            List {
                if let stopped = stoppedLastTime {
                    Section {
                        Text("The app ended while it ran \(stopped.0)'s vector \(stopped.1): a Swift trap. Tap Run to carry on after it; it is listed as a difference.")
                            .font(.callout)
                    }
                }
                ForEach(Ri31Suite.all) { suite in
                    let mine = progress[suite.id] ?? Ri31Progress()
                    let comparison = Ri31Compare.compare(suite, mine)
                    Section {
                        HStack {
                            Text("\(comparison.ran) of \(suite.count) vectors run")
                            Spacer()
                            Text("\(comparison.agree) agree")
                                .foregroundStyle(comparison.ran > 0 && comparison.agree == comparison.ran ? Color.green : Color.primary)
                        }
                        .font(.body.monospacedDigit())
                        ForEach(comparison.differences.prefix(40)) { difference in
                            Text(difference.text).font(.caption.monospaced()).foregroundStyle(.orange)
                        }
                        if comparison.differences.count > 40 {
                            Text("and \(comparison.differences.count - 40) more (in Copy results)").font(.caption)
                        }
                    } header: {
                        Text(suite.title)
                    } footer: {
                        Text(suite.direction)
                    }
                }
                Section {
                    Button(running ? "Running…" : "Run") { runAll() }.disabled(running)
                    Button(copied ? "Copied" : "Copy results") { copyResults() }
                    Button("Start again", role: .destructive) {
                        Ri31Store.reset()
                        stoppedLastTime = nil
                        reload()
                    }
                }
                Color.clear.frame(height: 40).listRowBackground(Color.clear)
            }
            .navigationTitle("Logic parity")
            .navigationBarTitleDisplayMode(.inline)
        }
        .onAppear {
            stoppedLastTime = Ri31Store.stoppedRun()
            reload()
        }
    }

    private func reload() {
        var all: [String: Ri31Progress] = [:]
        for suite in Ri31Suite.all { all[suite.id] = Ri31Store.load(suite.id) }
        progress = all
    }

    /// Runs every vector not run yet, one at a time, saving after each; a vector that ended the app last time is recorded as stopped and skipped.
    private func runAll() {
        running = true
        if let last = Ri31Store.stoppedRun() {
            let (suiteId, index) = last
            var stopped = Ri31Store.load(suiteId)
            if !stopped.stopped.contains(index) { stopped.stopped.append(index) }
            stopped.next = max(stopped.next, index + 1)
            Ri31Store.save(stopped, suiteId)
            Ri31Store.clearRunning()
        }
        for suite in Ri31Suite.all {
            var mine = Ri31Store.load(suite.id)
            while mine.next < suite.count {
                let index = mine.next
                Ri31Store.markRunning(suite.id, index)
                var out: [String] = []
                suite.run(index, &out)
                mine.lines += out
                mine.next = index + 1
                Ri31Store.save(mine, suite.id)
            }
        }
        Ri31Store.clearRunning()
        stoppedLastTime = nil
        reload()
        running = false
    }

    private func copyResults() {
        var text: [String] = ["ri-31 logic parity · iOS \(UIDevice.current.systemVersion) · \(UIDevice.current.model) · \(Date().formatted(date: .abbreviated, time: .shortened))"]
        var details: [String] = []
        for suite in Ri31Suite.all {
            let mine = progress[suite.id] ?? Ri31Progress()
            let comparison = Ri31Compare.compare(suite, mine)
            text.append("\(suite.title): \(comparison.ran) of \(suite.count) vectors run, \(comparison.agree) agree, \(comparison.differences.count) differences")
            guard !comparison.differences.isEmpty else { continue }
            details.append("")
            details.append("== \(suite.title): differences")
            details += comparison.differences.map { "- " + $0.text }
            details.append("== \(suite.title): the iPhone's lines for those vectors")
            let phone = Ri31Compare.byVector(mine.lines)
            for index in comparison.differing.sorted() { details += phone[index] ?? ["@\(index) (no lines: stopped)"] }
        }
        UIPasteboard.general.string = (text + details).joined(separator: "\n")
        copied = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { copied = false }
    }
}
