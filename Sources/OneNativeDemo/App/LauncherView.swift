import SwiftUI
import UIKit

/// The launcher (design/prototype.html): the mark and title, how many features have passed on a device, filters by direction or status, and one card per feature.
struct LauncherView: View {
    @Binding var path: [String]
    let start: (Feature, Feature.Entry) -> Void
    @State private var filter = Filter.all
    @ObservedObject private var results = RunResults.shared

    enum Filter: String, CaseIterable, Identifiable {
        case all = "All", iosToAndroid = "iOS → Android", androidToIos = "Android → iOS", waiting = "Waiting"
        var id: String { rawValue }

        func admits(_ feature: Feature, _ status: Feature.LiveStatus) -> Bool {
            switch self {
            case .all: true
            case .iosToAndroid: feature.direction == .iosToAndroid || feature.direction == .both
            case .androidToIos: feature.direction == .androidToIos || feature.direction == .both
            case .waiting: status != .passed
            }
        }
    }

    var body: some View {
        NavigationStack(path: $path) {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    HStack(spacing: 10) {
                        OneNativeMark(size: 38)
                        Text("OneNative").font(.largeTitle.weight(.bold)).foregroundStyle(DemoColor.ink)
                    }
                    Text("iPhone runs of the OneNative tracker. The Android demo app has the same features: open the same id there to compare.")
                        .font(.subheadline)
                        .foregroundStyle(DemoColor.inkSoft)
                    summary
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 6) {
                            ForEach(Filter.allCases) { item in
                                Button(item.rawValue) { filter = item }
                                    .font(.footnote.weight(.medium))
                                    .padding(.horizontal, 11)
                                    .padding(.vertical, 6)
                                    .foregroundStyle(filter == item ? DemoColor.paper : DemoColor.inkSoft)
                                    .background(filter == item ? DemoColor.ink : DemoColor.surface, in: Capsule())
                                    .overlay(Capsule().stroke(filter == item ? Color.clear : DemoColor.hairline))
                            }
                        }
                    }
                    ForEach(Feature.all.reversed().filter { filter.admits($0, results.status($0)) }) { feature in
                        NavigationLink(value: feature.id) {
                            FeatureCard(feature: feature, status: results.status(feature))
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(16)
            }
            .background(DemoColor.paper)
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: String.self) { id in
                if let feature = Feature.all.first(where: { $0.id == id }) { FeatureView(feature: feature, start: start) }
            }
        }
        .tint(DemoColor.accent)
    }

    private var summary: some View {
        let passed = Feature.all.filter { results.status($0) == .passed }.count
        return HStack(spacing: 8) {
            statTile("\(passed)", "passed on a device")
            statTile("\(Feature.all.count - passed)", "not passed yet")
        }
    }

    private func statTile(_ value: String, _ label: String) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(value).font(.title2.weight(.bold)).foregroundStyle(DemoColor.ink)
            Text(label).font(.caption).foregroundStyle(DemoColor.inkSoft)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(DemoColor.surface, in: RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(DemoColor.hairline))
    }
}

struct FeatureCard: View {
    let feature: Feature
    let status: Feature.LiveStatus

    var body: some View {
        DemoCard {
            HStack(spacing: 8) {
                FeatureIdTag(id: feature.id)
                DirectionBadge(direction: feature.direction)
                Spacer(minLength: 0)
                StatusPill(status: status)
            }
            .padding(.bottom, 6)
            Text(feature.title).font(.headline).foregroundStyle(DemoColor.ink)
            Text("\(feature.ticket) · \(feature.steps.count) steps").font(.footnote).foregroundStyle(DemoColor.inkSoft)
        }
    }
}

/// The step results on this device (pass / fail per step id, for every feature), kept between launches. Shared, so the launcher's status follows what is marked.
final class RunResults: ObservableObject {
    static let shared = RunResults()
    @Published private(set) var byFeature: [String: [String: String]] = [:]

    private init() {
        for feature in Feature.all {
            byFeature[feature.id] = (UserDefaults.standard.dictionary(forKey: Self.key(feature.id)) as? [String: String]) ?? [:]
        }
    }

    private static func key(_ featureId: String) -> String { "stepResults." + featureId }

    func results(_ feature: Feature) -> [String: String] { byFeature[feature.id] ?? [:] }

    func toggle(_ feature: Feature, _ stepId: String, _ verdict: String) {
        var results = self.results(feature)
        results[stepId] = results[stepId] == verdict ? nil : verdict
        byFeature[feature.id] = results
        UserDefaults.standard.set(results, forKey: Self.key(feature.id))
    }

    /// The feature's status as this device has it: every step marked pass is Passed, any fail is Failed, some marked is "n of m";
    /// with nothing marked, the status recorded in TESTS.md (Feature+RunInfo.swift).
    func status(_ feature: Feature) -> Feature.LiveStatus {
        let results = self.results(feature)
        let steps = feature.steps.count
        if results.values.contains("fail") { return .failed }
        if steps > 0 && feature.steps.allSatisfy({ results[$0.id] == "pass" }) { return .passed }
        if !results.isEmpty { return .inProgress(results.count, steps) }
        if case .passed = feature.status { return .passed }
        return .waiting
    }
}

/// The panel of one feature: what it checks, the ways in, then each step with what to do, what to expect, and Pass / Fail on this device.
struct FeatureView: View {
    let feature: Feature
    let start: (Feature, Feature.Entry) -> Void
    @ObservedObject private var run = RunResults.shared
    @State private var copied = false

    private var results: [String: String] { run.results(feature) }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                DemoCard {
                    HStack(spacing: 8) {
                        FeatureIdTag(id: feature.id)
                        DirectionBadge(direction: feature.direction)
                        Spacer(minLength: 0)
                        StatusPill(status: run.status(feature))
                    }
                    Text(feature.title).font(.title3.weight(.bold)).foregroundStyle(DemoColor.ink).padding(.top, 8)
                    Text(feature.summary).font(.subheadline).foregroundStyle(DemoColor.ink).padding(.top, 6)
                    HStack(spacing: 10) {
                        OneNativeMark(size: 22)
                        Text("Open \(feature.id) in the Android demo to compare.").font(.footnote).foregroundStyle(DemoColor.inkSoft)
                    }
                    .padding(10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(DemoColor.paper, in: RoundedRectangle(cornerRadius: 12))
                    .padding(.top, 10)
                }
                sectionLabel("Start")
                ForEach(feature.entries) { entry in
                    Button { start(feature, entry) } label: {
                        HStack {
                            Text(entry.title).font(.body.weight(.semibold)).multilineTextAlignment(.leading)
                            Spacer()
                            Image(systemName: "chevron.right")
                        }
                        .foregroundStyle(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 13)
                        .background(DemoColor.accent, in: RoundedRectangle(cornerRadius: 14))
                    }
                }
                HStack {
                    sectionLabel("Steps")
                    Spacer()
                    Text("\(results.count) of \(feature.steps.count)").font(.caption).foregroundStyle(DemoColor.inkSoft)
                }
                ProgressView(value: Double(results.count), total: Double(max(feature.steps.count, 1)))
                    .tint(DemoColor.pass)
                ForEach(Array(feature.steps.enumerated()), id: \.element.id) { index, step in
                    StepCard(number: index + 1, step: step, verdict: results[step.id]) { verdict in
                        run.toggle(feature, step.id, verdict)
                    }
                }
                Button(copied ? "Copied" : "Copy results for TESTS.md") { copyResults() }
                    .font(.body.weight(.semibold))
                    .foregroundStyle(DemoColor.accent)
                    .frame(maxWidth: .infinity)
                    .padding(12)
                    .background(DemoColor.surface, in: RoundedRectangle(cornerRadius: 14))
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(DemoColor.hairline))
                    .padding(.top, 6)
            }
            .padding(16)
        }
        .background(DemoColor.paper)
        .navigationTitle(feature.id)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func sectionLabel(_ text: String) -> some View {
        Text(text.uppercased()).font(.caption.weight(.semibold)).kerning(0.6).foregroundStyle(DemoColor.inkSoft).padding(.top, 8)
    }

    /// The steps as TESTS.md table rows (the step's short id, what to do, what to see, the result), ready to paste.
    private func copyResults() {
        let rows = feature.steps.map { step -> String in
            let short = step.id.components(separatedBy: " ").first ?? step.id
            return "| \(short) | \(step.whatToDo) | \(step.whatYouShouldSee) | \(results[step.id] ?? "") | iPhone |"
        }
        UIPasteboard.general.string = rows.joined(separator: "\n")
        copied = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { copied = false }
    }
}

struct StepCard: View {
    let number: Int
    let step: Feature.Step
    let verdict: String?
    let mark: (String) -> Void

    var body: some View {
        DemoCard {
            HStack(spacing: 8) {
                Text("\(number)")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(DemoColor.paper)
                    .frame(width: 22, height: 22)
                    .background(DemoColor.ink, in: Circle())
                Text(step.id).font(.subheadline.weight(.semibold)).foregroundStyle(DemoColor.ink)
            }
            .padding(.bottom, 8)
            label("What to do")
            Text(step.whatToDo).font(.subheadline).foregroundStyle(DemoColor.ink).padding(.bottom, 7)
            label("What you should see")
            Text(step.whatYouShouldSee).font(.subheadline).foregroundStyle(DemoColor.ink)
            HStack(spacing: 6) {
                verdictButton("Pass", "pass", DemoColor.pass, DemoColor.passSoft)
                verdictButton("Fail", "fail", DemoColor.fail, DemoColor.failSoft)
            }
            .padding(.top, 10)
        }
    }

    private func label(_ text: String) -> some View {
        Text(text.uppercased()).font(.caption2.weight(.semibold)).kerning(0.6).foregroundStyle(DemoColor.inkFaint)
    }

    private func verdictButton(_ title: String, _ value: String, _ fore: Color, _ back: Color) -> some View {
        Button { mark(value) } label: {
            Text(title)
                .font(.footnote.weight(.semibold))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .foregroundStyle(verdict == value ? fore : DemoColor.inkSoft)
                .background(verdict == value ? back : DemoColor.sunken, in: RoundedRectangle(cornerRadius: 10))
        }
        .buttonStyle(.plain)
    }
}
