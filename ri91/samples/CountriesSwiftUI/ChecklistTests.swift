import XCTest

/// The behaviour checklist of each screen, run on a simulator (remaining-issues 91). Written by `OneNative checklist`; do not edit it.
/// The results are printed and written to `checklist-ios.txt` in `ONENATIVE_ARTIFACTS` (pass it to xcodebuild as `TEST_RUNNER_ONENATIVE_ARTIFACTS`).
/// Screens with no check: AppDelegateRoot, InspectableSheet, Query, QueryViewContainer, RootViewAppearance.
final class CountriesSwiftUIChecklistTests: XCTestCase {
    func test_AppEnvironmentRoot() { ChecklistRun.shared.run("AppEnvironmentRoot", in: self) }
    func test_CountriesList() { ChecklistRun.shared.run("CountriesList", in: self) }
    func test_CountryCell() { ChecklistRun.shared.run("CountryCell", in: self) }
    func test_CountryDetails() { ChecklistRun.shared.run("CountryDetails", in: self) }
    func test_DetailRow() { ChecklistRun.shared.run("DetailRow", in: self) }
    func test_Error() { ChecklistRun.shared.run("Error", in: self) }
    func test_Image() { ChecklistRun.shared.run("Image", in: self) }
    func test_ModalFlag() { ChecklistRun.shared.run("ModalFlag", in: self) }
}

private let checklistStart: String? = "countrieslist"
private let checklistLanguage: String? = "en"

private let checklistScreens: [Screen] = [
    Screen(name: "AppDelegateRoot", route: "appdelegateroot", opens: nil, checks: [
    ]),
    Screen(name: "AppEnvironmentRoot", route: "appenvironmentroot", opens: nil, checks: [
        Check(kind: .text, what: "shows \"Running unit tests\"", control: nil, label: "Running unit tests", target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .text, what: "shows \"⚠️ There is an issue with local database\"", control: nil, label: "⚠️ There is an issue with local database", target: nil, times: 1, always: 0, when: "under a condition"),
    ]),
    Screen(name: "CountriesList", route: "countrieslist", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .control, what: "a button", control: "a button", label: nil, target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .control, what: "a button \"Allow Push\"", control: "a button", label: "Allow Push", target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .control, what: "a progress indicator", control: "a progress indicator", label: nil, target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .text, what: "shows \"Allow Push\"", control: nil, label: "Allow Push", target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .text, what: "shows \"Countries\"", control: nil, label: "Countries", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"No matches found\"", control: nil, label: "No matches found", target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .tap, what: "tapping a button opens dbmodelcountry", control: "a button", label: nil, target: "countrydetails", times: 1, always: 0, when: "under a condition"),
    ]),
    Screen(name: "CountryCell", route: "countrycell", opens: nil, checks: [
        Check(kind: .text, what: "shows \"Population {}\"", control: nil, label: "Population {}", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "CountryDetails", route: "countrydetails", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .row, what: "a section \"Basic Info\"", control: "a section", label: "Basic Info", target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .row, what: "a section \"Currencies\"", control: "a section", label: "Currencies", target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .row, what: "a section \"Neighboring countries\"", control: "a section", label: "Neighboring countries", target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .control, what: "a button", control: "a button", label: nil, target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .control, what: "a button \"Cancel loading\"", control: "a button", label: "Cancel loading", target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .control, what: "a progress indicator", control: "a progress indicator", label: nil, target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .text, what: "shows \"Basic Info\"", control: nil, label: "Basic Info", target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .text, what: "shows \"Cancel loading\"", control: nil, label: "Cancel loading", target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .text, what: "shows \"Currencies\"", control: nil, label: "Currencies", target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .text, what: "shows \"Neighboring countries\"", control: nil, label: "Neighboring countries", target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping a button opens countrydetails", control: "a button", label: nil, target: "countrydetails", times: 1, always: 0, when: "under a condition"),
    ]),
    Screen(name: "DetailRow", route: "detailrow", opens: nil, checks: [
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 2, always: 2, when: nil),
    ]),
    Screen(name: "Error", route: "error", opens: nil, checks: [
        Check(kind: .control, what: "a button \"Retry\"", control: "a button", label: "Retry", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"An Error Occured\"", control: nil, label: "An Error Occured", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Retry\"", control: nil, label: "Retry", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Image", route: "image", opens: nil, checks: [
        Check(kind: .control, what: "a progress indicator", control: "a progress indicator", label: nil, target: nil, times: 1, always: 0, when: "under a condition"),
        Check(kind: .text, what: "shows \"Unable to load image\"", control: nil, label: "Unable to load image", target: nil, times: 1, always: 0, when: "under a condition"),
    ]),
    Screen(name: "InspectableSheet", route: "inspectablesheet", opens: nil, checks: [
    ]),
    Screen(name: "ModalFlag", route: "modalflag", opens: nil, checks: [
        Check(kind: .control, what: "a button \"Close\"", control: "a button", label: "Close", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Close\"", control: nil, label: "Close", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Query", route: "query", opens: nil, checks: [
    ]),
    Screen(name: "QueryViewContainer", route: "queryviewcontainer", opens: nil, checks: [
    ]),
    Screen(name: "RootViewAppearance", route: "rootviewappearance", opens: nil, checks: [
    ]),
]

private let checklistLinks: [Link] = [
    Link(from: "countrieslist", to: "countrydetails", step: Step(control: "a button", label: nil, isTab: false, atOnce: false), when: "under a condition"),
    Link(from: "countrieslist", to: "countrycell", step: nil, when: "under a condition"),
    Link(from: "countrieslist", to: "error", step: nil, when: "under a condition"),
    Link(from: "countrydetails", to: "image", step: nil, when: "under a condition"),
    Link(from: "countrydetails", to: "detailrow", step: nil, when: "under a condition"),
    Link(from: "countrydetails", to: "error", step: nil, when: "under a condition"),
    Link(from: "modalflag", to: "image", step: nil, when: "under a condition"),
    Link(from: "appenvironmentroot", to: "rootviewappearance", step: nil, when: "under a condition"),
    Link(from: "appenvironmentroot", to: "countrieslist", step: nil, when: "under a condition"),
]

// MARK: - The checklist as data

private struct Check {
    enum Kind { case row, control, text, tap, swipe, changes, input }
    let kind: Kind
    let what: String
    /// The control, in the checklist's words ("a button"); nil for a view that is no control.
    let control: String?
    /// The text or label, `{}` standing for what is computed in it; nil when nothing in it is fixed.
    let label: String?
    /// Where a tap goes, or what an input accepts.
    let target: String?
    let times: Int
    /// How many of the `times` hold as soon as the screen opens.
    let always: Int
    /// Why the others may not.
    let when: String?
}

private struct Screen {
    let name: String
    let route: String
    /// The name `-OneNativeScreen` opens it by, in an app OneNative wrote.
    let opens: String?
    let checks: [Check]

    /// What tells the screen from another: its fixed texts and labelled controls that are there as soon as it opens.
    var marks: [Check] { checks.filter { ($0.kind == .text || $0.kind == .control) && $0.always > 0 && $0.label != nil } }
}

private struct Step: Equatable {
    let control: String?
    let label: String?
    let isTab: Bool
    /// It is there as soon as its screen opens.
    let atOnce: Bool
    var told: String { "\(isTab ? "the tab" : control ?? "a row") \(label.map { "\"\($0)\"" } ?? "without a fixed label")" }
}

/// `step` is nil for a view that is a part of the screen it is linked from.
private struct Link {
    let from: String
    let to: String
    let step: Step?
    /// Why it may not be there.
    let when: String?
}

/// How to get to a screen from a start of the app.
private struct Route {
    var opens: String?
    var steps: [Step] = []
    /// The screen is a part of another that shows it only under a condition.
    var when: String?
}

// MARK: - What is on display

/// One element of an accessibility snapshot.
private final class Node {
    let type: XCUIElement.ElementType
    let label: String
    let value: String
    let placeholder: String
    let frame: CGRect
    let isEnabled: Bool
    let isSelected: Bool
    let children: [Node]
    /// What it says: its label (also the parts iOS joins with commas for a row), value, placeholder and title.
    let texts: [String]

    init(_ element: XCUIElementSnapshot) {
        type = element.elementType
        label = element.label
        value = element.value.map { "\($0)" } ?? ""
        placeholder = element.placeholderValue ?? ""
        frame = element.frame
        isEnabled = element.isEnabled
        isBackButton = element.elementType == .button && element.identifier == "BackButton"
        isSelected = element.isSelected
        children = element.children.filter { $0.elementType != .keyboard && $0.elementType != .statusBar }.map(Node.init)
        var said = [label, value, placeholder, element.title]
        if type == .navigationBar { said.append(element.identifier) }
        if label.contains(", ") { said += label.components(separatedBy: ", ") }
        let trimmed: [String] = said.map { (text: String) -> String in text.trimmingCharacters(in: .whitespacesAndNewlines) }
        texts = trimmed.filter { (text: String) -> Bool in !text.isEmpty }
    }

    /// It and everything in it.
    private(set) lazy var all: [Node] = [self] + children.flatMap { $0.all }

    func says(_ pattern: String) -> Bool {
        let parts: [String] = pattern.components(separatedBy: "{}").map { (part: String) -> String in NSRegularExpression.escapedPattern(for: part.trimmingCharacters(in: .newlines)) }
        let whole = "(?is)^\\s*" + parts.joined(separator: ".*") + "\\s*$"
        return texts.contains { $0.range(of: whole, options: .regularExpression) != nil }
    }

    let isBackButton: Bool
}

private final class Display {
    /// The app's windows; the app's own element says its name, which is no text of the screen.
    let nodes: [Node]
    let roots: [Node]
    let window: CGRect

    init(_ app: XCUIApplication) {
        guard app.state == .runningForeground, let snapshot = try? app.snapshot() else {
            (nodes, roots, window) = ([], [], .zero)
            return
        }
        roots = snapshot.children.map(Node.init)
        nodes = roots.flatMap { $0.all }
        window = snapshot.frame
    }

    /// What is shown, as one text: two displays with the same one look the same to the checklist.
    private(set) lazy var picture: String = {
        var lines: [String] = []
        for node in nodes where !node.texts.isEmpty || node.type == .alert || node.type == .sheet {
            lines.append("\(node.type.rawValue):\(node.texts.joined(separator: "/")):\(node.isSelected)")
        }
        return lines.joined(separator: "\n")
    }()
    private(set) lazy var places: String = {
        var lines: [String] = []
        for node in nodes where !node.texts.isEmpty && node.frame.minY.isFinite { lines.append("\(node.label)@\(Int(node.frame.minY))") }
        return lines.joined(separator: "\n")
    }()

    var isBusy: Bool { nodes.contains { $0.type == .activityIndicator } }

    func of(_ types: Set<XCUIElement.ElementType>) -> [Node] { nodes.filter { (node: Node) -> Bool in types.contains(node.type) } }

    /// What is in the elements of some types, themselves included.
    func inside(_ types: Set<XCUIElement.ElementType>) -> Set<ObjectIdentifier> {
        var found: Set<ObjectIdentifier> = []
        for node in of(types) { for inner in node.all { found.insert(ObjectIdentifier(inner)) } }
        return found
    }

    /// The outermost elements that say the text: a button and the text in it are one.
    func saying(_ pattern: String) -> [Node] {
        func outermost(_ node: Node) -> [Node] { node.says(pattern) ? [node] : node.children.flatMap(outermost) }
        return roots.flatMap(outermost)
    }

    static let types: [String: Set<XCUIElement.ElementType>] = [
        "a button": [.button, .cell, .menuItem, .menuButton, .popUpButton, .link, .tab],
        "a switch": [.switch, .toggle, .checkBox],
        "a text field": [.textField, .textView, .searchField],
        "a password field": [.secureTextField],
        "a picker": [.picker, .pickerWheel, .segmentedControl, .popUpButton, .menuButton, .button],
        "a slider": [.slider],
        "a stepper": [.stepper],
        "a date picker": [.datePicker, .picker, .button],
        "a colour picker": [.colorWell, .button],
        "a link": [.link, .button],
        "a menu": [.button, .menuButton, .popUpButton],
        "a share button": [.button, .popUpButton],
        "a progress indicator": [.progressIndicator, .activityIndicator],
    ]

    /// The controls of a kind with a label: their own, a text in them (a row), or, for one that has none, the text beside it.
    func controls(_ control: String, _ label: String?) -> [Node] {
        let types = Display.types[control] ?? []
        func outermost(_ node: Node) -> [Node] { types.contains(node.type) ? [node] : node.children.flatMap(outermost) }
        // a cell is a control only as a row that is tapped: what it holds may be one of its own
        var kind: [Node] = []
        for node in roots.flatMap(outermost) {
            kind.append(node)
            if node.type == .cell { kind += node.all.dropFirst().filter { (inner: Node) -> Bool in types.contains(inner.type) } }
        }
        guard let label else { return kind }
        let own = kind.filter { $0.says(label) }
        if !own.isEmpty { return own }
        let holding = kind.filter { (node: Node) -> Bool in
            guard node.type == .button || node.type == .cell else { return false }
            return node.all.contains { (inner: Node) -> Bool in inner.says(label) }
        }
        if !holding.isEmpty { return holding }
        let beside = saying(label)
        return kind.filter { node in
            guard node.label.isEmpty, node.type != .button, node.type != .cell else { return false }
            return beside.contains { (text: Node) -> Bool in
                let apart: CGFloat = abs(text.frame.midY - node.frame.midY)
                return apart < max(16, text.frame.height / 2)
            }
        }
    }

    /// How many of the marks of a screen are on display.
    func marks(of screen: Screen) -> Set<String> { Set(screen.marks.filter(holds).map(\.what)) }

    func holds(_ check: Check) -> Bool {
        guard let label = check.label else { return false }
        return check.control.map { !controls($0, label).isEmpty } ?? !saying(label).isEmpty
    }

    /// Where a tap reaches the element; nil when it is out of the window or under a bar.
    func place(of node: Node) -> CGPoint? {
        var free = window
        let bars = of([.navigationBar, .tabBar, .toolbar])
        if !inside([.navigationBar, .tabBar, .toolbar]).contains(ObjectIdentifier(node)) {
            for bar in bars where bar.frame.height < window.height / 3 {
                let top: CGFloat = bar.frame.midY < window.midY ? max(free.minY, bar.frame.maxY) : free.minY
                let bottom: CGFloat = bar.frame.midY < window.midY ? free.maxY : min(free.maxY, bar.frame.minY)
                free = CGRect(x: free.minX, y: top, width: free.width, height: max(0, bottom - top))
            }
        }
        let seen = node.frame.intersection(free)
        guard !seen.isNull, seen.width >= 4, seen.height >= min(12, node.frame.height) else { return nil }
        return CGPoint(x: seen.midX, y: seen.midY)
    }

    var shortly: String {
        var said: [String] = []
        for node in nodes where !node.label.isEmpty && !said.contains(node.label) { said.append(node.label) }
        return said.isEmpty ? "nothing" : said.prefix(8).joined(separator: " | ")
    }
}

// MARK: - The run

private final class ChecklistRun {
    static let shared = ChecklistRun()

    private enum Result: String { case yes, no, unchecked }

    private let app = XCUIApplication()
    private let springboard = XCUIApplication(bundleIdentifier: "com.apple.springboard")
    private let directory = ProcessInfo.processInfo.environment["ONENATIVE_ARTIFACTS"] ?? NSTemporaryDirectory()
    private var routes: [String: Route] = [:]
    private var hasLooked = false

    func run(_ name: String, in test: XCTestCase) {
        test.continueAfterFailure = true
        guard let screen = checklistScreens.first(where: { $0.name == name }) else { return XCTFail("no screen \(name)") }
        var results: [(Check, Result, String)] = []
        if let route = route(to: screen) { results = check(screen, route) } else {
            results = screen.checks.map { ($0, .unchecked, "no way to this screen was found") }
        }
        for (check, result, detail) in results { report(screen, check, result, detail) }
    }

    private func report(_ screen: Screen, _ check: Check, _ result: Result, _ detail: String) {
        func flat(_ text: String) -> String { text.replacingOccurrences(of: "\n", with: " ").replacingOccurrences(of: "\r", with: " ") }
        let line = [screen.name, result.rawValue, check.what.replacingOccurrences(of: "\t", with: "\\t"), flat(detail).replacingOccurrences(of: "\t", with: " ")].joined(separator: "\t")
        print("ONENATIVE-CHECKLIST\t\(line)")
        let file = URL(fileURLWithPath: directory).appendingPathComponent("checklist-ios.txt")
        try? FileManager.default.createDirectory(atPath: directory, withIntermediateDirectories: true)
        if let handle = try? FileHandle(forWritingTo: file) {
            handle.seekToEndOfFile()
            handle.write(Data((line + "\n").utf8))
            handle.closeFile()
        } else {
            try? Data((line + "\n").utf8).write(to: file)
        }
        if result == .no { XCTFail("\(screen.name): \(check.what): \(detail)") }
    }

    // MARK: Getting to a screen

    private func launch(_ opens: String?) {
        app.launchArguments = opens.map { ["-OneNativeScreen", $0] } ?? []
        if let language = checklistLanguage { app.launchArguments += ["-AppleLanguages", "(\(language))"] }
        app.launch()
        _ = app.wait(for: .runningForeground, timeout: 20)
        allowNothing()
    }

    /// A question of the system's (notifications, location) covers the app: it is answered with no.
    private func allowNothing() {
        for _ in 0..<3 {
            let alert = springboard.alerts.firstMatch
            guard alert.exists else { return }
            let no = alert.buttons.allElementsBoundByIndex.first { $0.label.hasPrefix("Don") || $0.label == "Cancel" || $0.label == "Not Now" }
            (no ?? alert.buttons.firstMatch).tap()
            Thread.sleep(forTimeInterval: 0.5)
        }
    }

    /// The display once it stays the same, or after `most`. A spinner says that more is coming: it is waited for, for `loading` at most
    /// (a picture that never loads keeps its spinner).
    private func settled(_ most: TimeInterval = 8, loading: TimeInterval = 1.5) -> Display {
        let end = Date().addingTimeInterval(most)
        let loaded = Date().addingTimeInterval(loading)
        var last = Display(app)
        while Date() < end {
            Thread.sleep(forTimeInterval: 0.3)
            let next = Display(app)
            if next.picture == last.picture && next.places == last.places && (!next.isBusy || Date() > loaded) { return next }
            last = next
        }
        return last
    }

    private func tap(_ point: CGPoint) {
        app.coordinate(withNormalizedOffset: .zero).withOffset(CGVector(dx: point.x, dy: point.y)).tap()
    }

    /// An alert of the app's that nobody asked for, over the screen that is checked.
    private func closeAlert(_ display: Display) -> Display {
        guard let alert = display.nodes.first(where: { $0.type == .alert }) else { return display }
        let buttons = alert.all.filter { $0.type == .button }
        guard let button = buttons.first(where: { ["cancel", "close", "ok"].contains($0.label.lowercased()) }) ?? buttons.first else { return display }
        tap(CGPoint(x: button.frame.midX, y: button.frame.midY))
        return settled()
    }

    private func scroll(_ display: Display, down: Bool = true) {
        let window = display.window
        let from = CGVector(dx: window.midX, dy: window.minY + window.height * (down ? 0.72 : 0.35))
        let to = CGVector(dx: window.midX, dy: window.minY + window.height * (down ? 0.35 : 0.72))
        let origin = app.coordinate(withNormalizedOffset: .zero)
        origin.withOffset(from).press(forDuration: 0.05, thenDragTo: origin.withOffset(to), withVelocity: .default, thenHoldForDuration: 0.1)
    }

    /// The display after a scroll; nil at the end. A slow machine can lose one, so a scroll that moves nothing is made twice.
    private func scrolled(_ display: Display, down: Bool = true) -> Display? {
        for _ in 0..<2 {
            scroll(display, down: down)
            let next = settled(3)
            if next.places != display.places { return next }
        }
        return nil
    }

    /// Scrolls until the element can be reached.
    private func reach(_ find: (Display) -> Node?) -> (Display, Node, CGPoint)? {
        var display = settled()
        for _ in 0..<12 {
            let node = find(display)
            if let node, let point = display.place(of: node) { return (display, node, point) }
            guard let next = scrolled(display, down: node.map { $0.frame.midY > display.window.midY } ?? true) else { return nil }
            display = next
        }
        return nil
    }

    /// What a step may mean: the control with its label, or, without a label, the rows first and then the buttons without one.
    private func candidates(_ step: Step, _ display: Display) -> [Node] {
        if step.isTab {
            let bar = display.inside([.tabBar])
            let tabs = display.of([.button, .tab]).filter { (node: Node) -> Bool in bar.contains(ObjectIdentifier(node)) }
            guard let label = step.label else { return tabs }
            return tabs.filter { (node: Node) -> Bool in node.says(label) }
        }
        if let label = step.label {
            let controls = step.control.map { display.controls($0, label) } ?? []
            if !controls.isEmpty { return controls }
            return step.control == nil ? display.saying(label) : []
        }
        let rows = display.of([.cell])
        var found: [Node] = []
        for row in rows { if let button = row.all.dropFirst().first(where: { (inner: Node) -> Bool in inner.type == .button }) { found.append(button) } }
        if found.isEmpty { found = rows }
        // then the buttons of the screen, and last those of its bars, which do not wait for anything to load
        let ofRows = display.inside([.cell])
        let ofBars = display.inside([.navigationBar, .tabBar])
        var last: [Node] = []
        for node in display.of([.button]) where !node.isBackButton && !ofRows.contains(ObjectIdentifier(node)) {
            if ofBars.contains(ObjectIdentifier(node)) { last.append(node) } else { found.append(node) }
        }
        return step.atOnce ? found + last : found
    }

    /// Taps what the step names; false when it is not there.
    private func perform(_ step: Step, candidate: Int = 0) -> Bool {
        var found: [Node] = []
        // A row may still be loading; one with a label may also be further down, which `reach` finds.
        let end = Date().addingTimeInterval(step.label == nil ? 8 : 2)
        repeat { found = candidates(step, settled(3)) } while found.count <= candidate && Date() < end
        guard let (_, _, point) = reach({ display in let all = self.candidates(step, display); return all.count > candidate ? all[candidate] : nil }) else { return false }
        tap(point)
        return true
    }

    /// Opens the screen from a start of the app; nil when a step of the way is not there.
    private func open(_ route: Route, _ screen: Screen?) -> Display? {
        launch(route.opens)
        for step in route.steps {
            _ = closeAlert(settled(loading: 6))
            if !perform(step) { return nil }
        }
        var display = settled(loading: 6)
        let end = Date().addingTimeInterval(8)
        while let screen, !screen.marks.isEmpty, !screen.marks.contains(where: display.holds), Date() < end {
            Thread.sleep(forTimeInterval: 0.5)
            display = Display(app)
        }
        return display
    }

    private func route(to screen: Screen) -> Route? {
        if routes.isEmpty {
            for screen in checklistScreens { if let opens = screen.opens { routes[screen.route] = Route(opens: opens) } }
            if let start = checklistStart { routes[start] = Route() }
            follow()
        }
        if routes[screen.route] == nil && !hasLooked { look() }
        return routes[screen.route]
    }

    /// The ways the checklist itself names: from each screen that is reached, the taps and tabs that open another, and its parts.
    private func follow() {
        var found = true
        while found {
            found = false
            for link in checklistLinks where routes[link.to] == nil {
                guard var route = routes[link.from] else { continue }
                if let step = link.step { route.steps.append(step) }
                route.when = link.step == nil ? route.when ?? link.when : nil
                routes[link.to] = route
                found = true
            }
        }
    }

    /// Looks for the screens no named way leads to (a callback that navigates, a UIKit app): presses what each display offers and
    /// takes a display for a screen when everything fixed on that screen is there.
    private func look() {
        hasLooked = true
        var queue: [[Step]] = [[]]
        var seen: Set<String> = []
        var launches = 0
        while !queue.isEmpty && launches < 40 {
            let missing = checklistScreens.filter { routes[$0.route] == nil && !$0.marks.isEmpty }
            if missing.isEmpty { return }
            let steps = queue.removeFirst()
            launches += 1
            guard let opened = open(Route(steps: steps), nil) else { continue }
            let display = closeAlert(opened)
            guard seen.insert(display.picture).inserted else { continue }
            let shown = checklistScreens.filter { screen in !screen.marks.isEmpty && screen.marks.allSatisfy(display.holds) }
            for screen in shown where routes[screen.route] == nil {
                // "Home" alone is also on a screen that says "Home" and more
                let marks = Set(screen.marks.map(\.what))
                if shown.contains(where: { $0.name != screen.name && Set($0.marks.map(\.what)).isStrictSuperset(of: marks) }) { continue }
                routes[screen.route] = Route(steps: steps)
                print("ONENATIVE-CHECKLIST-WAY\t\(screen.name)\t\(steps.map(\.told).joined(separator: ", then "))")
            }
            follow()
            if steps.count >= 4 { continue }
            let tabs = display.inside([.tabBar])
            var next: [Step] = []
            for node in display.of([.button, .cell]) where node.isEnabled && !node.isBackButton && display.place(of: node) != nil {
                let own: String? = node.label.isEmpty ? node.all.first { (inner: Node) -> Bool in !inner.texts.isEmpty }?.texts.first : node.label
                guard let label = own else { continue }
                let step = Step(control: "a button", label: label, isTab: tabs.contains(ObjectIdentifier(node)), atOnce: true)
                if !next.contains(step) { next.append(step) }
            }
            queue += next.prefix(12).map { steps + [$0] }
        }
    }

    // MARK: The checks of one screen

    private func check(_ screen: Screen, _ route: Route) -> [(Check, Result, String)] {
        let way = route.opens.map { "-OneNativeScreen \($0)" } ?? (route.steps.isEmpty ? "the start of the app" : route.steps.map(\.told).joined(separator: ", then "))
        guard let first = open(route, screen) ?? open(route, screen) else { return screen.checks.map { ($0, .unchecked, "not reached: the way to it (\(way)) ended before it") } }
        if app.state != .runningForeground { return screen.checks.map { ($0, .no, "the app closed when the screen opened (\(way))") } }
        shot(screen.name)
        // A screen that a tap should have opened and did not is a fault of that tap, which is a check of the screen it is on.
        if (!route.steps.isEmpty || route.when != nil) && !screen.marks.isEmpty && !isOpen(screen, first) {
            return screen.checks.map { ($0, .unchecked, "not reached: \(way) shows \(first.shortly)\(route.when.map { "; this part shows \($0)" } ?? "")") }
        }

        var most = [Int](repeating: 0, count: screen.checks.count)
        func look(_ display: Display) {
            for (i, check) in screen.checks.enumerated() {
                switch check.kind {
                case .text: if let label = check.label { most[i] = max(most[i], display.saying(label).count) }
                case .control: most[i] = max(most[i], self.controls(check, screen, display).count)
                case .row: most[i] = max(most[i], self.rows(check, display))
                default: break
                }
            }
        }
        func missing() -> [Int] {
            screen.checks.indices.filter { (i: Int) -> Bool in
                let check = screen.checks[i]
                guard check.kind == .text || check.kind == .control || check.kind == .row else { return false }
                return !(check.kind == .text && check.label == nil) && most[i] < check.times
            }
        }

        look(first)
        var display = closeAlert(first)
        look(display)
        for _ in 0..<8 where !missing().isEmpty {
            guard let next = scrolled(display) else { break }
            display = next
            look(display)
        }

        var results: [Int: (Result, String)] = [:]
        for (i, check) in screen.checks.enumerated() where check.kind == .tap { results[i] = tapped(check, route, screen, look) }
        // What is in a menu shows when the menu is open.
        for check in screen.checks where check.kind == .control && check.control == "a menu" {
            // One without a fixed label looks like any button: a few are tried, those of the bars first, where a menu mostly is, and none of a row.
            for candidate in 0..<(check.label == nil ? 3 : 1) where screen.checks.indices.contains(where: { screen.checks[$0].when == "in a menu" && missing().contains($0) }) {
                guard let opened = open(route, screen) else { break }
                _ = closeAlert(opened)
                guard let (_, _, point) = reach({ display in
                    let menus = self.menus(check, screen, display)
                    return menus.count > candidate ? menus[candidate] : nil
                }) else { break }
                tap(point)
                look(settled())
            }
        }
        for (i, check) in screen.checks.enumerated() {
            switch check.kind {
            case .swipe: results[i] = swiped(check, route, screen, look)
            case .input: results[i] = typed(check, route, screen, look)
            case .changes: results[i] = changed(check, route, screen, look)
            default: break
            }
        }
        for (i, check) in screen.checks.enumerated() where results[i] == nil { results[i] = presence(check, most[i]) }
        return screen.checks.enumerated().map { ($1, results[$0]!.0, results[$0]!.1) }
    }

    /// Whether the display is that screen: half of what is fixed on it is there, further down included. One text alone may be another screen's too.
    private func isOpen(_ screen: Screen, _ first: Display) -> Bool {
        let enough = (Set(screen.marks.map(\.what)).count + 1) / 2
        var found = first.marks(of: screen)
        var display = first
        for _ in 0..<8 where found.count < enough {
            guard let next = scrolled(display) else { break }
            display = next
            found.formUnion(display.marks(of: screen))
        }
        return found.count >= enough
    }

    private func presence(_ check: Check, _ count: Int) -> (Result, String) {
        if check.kind == .text && check.label == nil { return (.unchecked, "the text is computed, so there is nothing to compare it with") }
        if check.kind == .row && check.control == "a section" && check.label == nil { return (.unchecked, "a section without a fixed header has no element of its own") }
        if count >= max(check.always, 1) { return (.yes, count < check.times ? "\(count) of \(check.times); the others show \(check.when ?? "later")" : "") }
        if check.always == 0 { return (.unchecked, "not on display: it shows \(check.when ?? "later")") }
        return (.no, count == 0 ? "not on display" : "\(count) of \(check.always) on display")
    }

    /// The controls a check is about. One whose label is computed is any of its kind that no other check of the screen names.
    private func controls(_ check: Check, _ screen: Screen, _ display: Display) -> [Node] {
        guard let control = check.control else { return check.label.map(display.saying) ?? [] }
        let found = display.controls(control, check.label)
        if check.label != nil { return found }
        var named: [String] = []
        for other in screen.checks where other.kind == .control { if let label = other.label { named.append(label) } }
        let tabs = display.inside([.tabBar])
        return found.filter { (node: Node) -> Bool in
            if node.isBackButton || tabs.contains(ObjectIdentifier(node)) { return false }
            return !named.contains { (label: String) -> Bool in node.says(label) }
        }
    }

    private func menus(_ check: Check, _ screen: Screen, _ display: Display) -> [Node] {
        let found = controls(check, screen, display)
        if check.label != nil { return found }
        let inBars = display.inside([.navigationBar, .toolbar])
        let inRows = display.inside([.cell])
        let free = found.filter { (node: Node) -> Bool in !inRows.contains(ObjectIdentifier(node)) }
        let first = free.filter { (node: Node) -> Bool in inBars.contains(ObjectIdentifier(node)) }
        return first + free.filter { (node: Node) -> Bool in !inBars.contains(ObjectIdentifier(node)) }
    }

    private func rows(_ check: Check, _ display: Display) -> Int {
        if check.control == "a section" { return check.label.map { display.saying($0).count } ?? 0 }
        return display.of([.table, .collectionView, .scrollView, .grid, .outline]).count
    }

    /// Opens the screen again and taps the control; the reason when it cannot, else the displays before and after.
    private func afterTap(_ check: Check, _ route: Route, _ screen: Screen, _ candidate: Int) -> Result2 {
        guard let opened = open(route, screen) else { return .failed(.unchecked, "the screen did not open again") }
        let before = closeAlert(opened)
        let step = Step(control: check.control, label: check.label, isTab: false, atOnce: check.always > 0)
        if !perform(step, candidate: candidate) {
            if candidate > 0 { return .failed(.no, "") }
            return check.always > 0 && !(check.label == nil && before.nodes.allSatisfy { $0.type != .cell })
                ? .failed(.no, "\(step.told) is not on display") : .failed(.unchecked, "\(step.told) is not on display: it shows \(check.when ?? "later")")
        }
        let end = Date().addingTimeInterval(6)
        var after = Display(app)
        while after.picture == before.picture && app.state == .runningForeground && Date() < end {
            Thread.sleep(forTimeInterval: 0.4)
            after = Display(app)
        }
        if app.state == .notRunning || app.state == .unknown { return .failed(.no, "the app closed") }
        return .done(before, settled())
    }

    private enum Result2 { case failed(Result, String), done(Display, Display) }

    private func tapped(_ check: Check, _ route: Route, _ screen: Screen, _ look: (Display) -> Void) -> (Result, String) {
        let target = check.target ?? ""
        var last: (Result, String) = (.no, "nothing changed")
        // A control without a fixed label may be any of a few.
        for candidate in 0..<(check.label == nil ? 3 : 1) {
            switch afterTap(check, route, screen, candidate) {
            case .failed(let result, let why):
                return candidate == 0 ? (result, why) : last
            case .done(let before, let after):
                if after.picture == before.picture { continue }
                if target == "an alert" {
                    look(after)
                    if after.nodes.contains(where: { $0.type == .alert }) { return (.yes, "") }
                    last = (.no, "no alert; the screen shows \(after.shortly)")
                } else if target.hasPrefix("a ") {
                    look(after)
                    return (.yes, "then on display: \(after.shortly)")
                } else if let opened = checklistScreens.first(where: { $0.route == target }), !opened.marks.isEmpty {
                    let new = after.marks(of: opened).subtracting(before.marks(of: opened))
                    if isOpen(opened, after) { return (.yes, new.sorted().first ?? "") }
                    last = (.no, "the screen then shows \(after.shortly)")
                } else if let sign = checklistScreens.first(where: { $0.route == target })?.checks.first(where: { after.holds($0) && !before.holds($0) }) {
                    return (.yes, sign.what)
                } else {
                    return (.yes, "the display changed; nothing fixed tells the screen it opened: \(after.shortly)")
                }
            }
        }
        return last
    }

    private func swiped(_ check: Check, _ route: Route, _ screen: Screen, _ look: (Display) -> Void) -> (Result, String) {
        guard let label = check.label else { return (.unchecked, "its label is computed") }
        for toTheLeft in [true, false] {
            guard let opened = open(route, screen) else { return (.unchecked, "the screen did not open again") }
            let display = closeAlert(opened)
            guard let row = display.nodes.first(where: { $0.type == .cell && display.place(of: $0) != nil }), let point = display.place(of: row) else { return (.unchecked, "no row on display to swipe") }
            let origin = app.coordinate(withNormalizedOffset: .zero)
            let (right, left) = (display.window.width * 0.85, display.window.width * 0.45)
            origin.withOffset(CGVector(dx: toTheLeft ? right : left, dy: point.y)).press(forDuration: 0.05, thenDragTo: origin.withOffset(CGVector(dx: toTheLeft ? left : right, dy: point.y)))
            let after = settled()
            look(after)
            if after.nodes.contains(where: { $0.type == .button && $0.says(label) }) { return (.yes, "") }
        }
        return (.no, "a swipe to either side of the first row shows no such button")
    }

    /// The control on the screen, opened again; the result when it cannot be reached.
    private func shown(_ check: Check, _ route: Route, _ screen: Screen) -> (found: (Display, Node, CGPoint)?, why: (Result, String)) {
        let later: (Result, String) = check.always > 0 ? (.no, "the control is not on display") : (.unchecked, "not on display: it shows \(check.when ?? "later")")
        guard let opened = open(route, screen) else { return (nil, (.unchecked, "the screen did not open again")) }
        _ = closeAlert(opened)
        return (reach { self.controls(check, screen, $0).first }, later)
    }

    private func changed(_ check: Check, _ route: Route, _ screen: Screen, _ look: (Display) -> Void) -> (Result, String) {
        if check.control == "a date picker" || check.control == "a colour picker" { return (.unchecked, "the test does not operate \(check.control!)") }
        if check.control == "a picker" && check.label == nil { return (.unchecked, "a picker without a fixed label cannot be told from a button") }
        let (found, why) = shown(check, route, screen)
        guard let (before, node, point) = found else { return why }
        func now() -> Node? { self.controls(check, screen, Display(app)).first }
        switch check.control {
        case "a switch":
            // The element may be the whole row; the switch itself is its inner one, or stands at its end.
            let inner = node.all.last { $0.type == .switch || $0.type == .toggle } ?? node
            tap(inner !== node ? CGPoint(x: inner.frame.midX, y: inner.frame.midY) : CGPoint(x: max(node.frame.maxX - 30, node.frame.midX), y: point.y))
            look(settled())
            let value = now()?.value ?? "nothing"
            return value != node.value ? (.yes, "\(node.value) to \(value)") : (.no, "it stays \(node.value)")
        case "a slider":
            let origin = app.coordinate(withNormalizedOffset: .zero)
            let digits: String = node.value.filter { (c: Character) -> Bool in c.isNumber || c == "." }
            var at: Double = Double(digits) ?? 0
            if node.value.contains("%") { at /= 100 }
            at = min(max(at, 0), 1)
            func x(_ share: Double) -> Double {
                let width: Double = Double(node.frame.width) - 28
                return Double(node.frame.minX) + 14 + width * share
            }
            origin.withOffset(CGVector(dx: x(at), dy: Double(point.y))).press(forDuration: 0.2, thenDragTo: origin.withOffset(CGVector(dx: x(at > 0.5 ? 0.2 : 0.8), dy: Double(point.y))))
            look(settled())
            let value = now()?.value ?? "nothing"
            return value != node.value ? (.yes, "\(node.value) to \(value)") : (.no, "it stays \(node.value)")
        case "a stepper":
            for way in ["Increment", "Decrement"] {
                let near = node.frame.insetBy(dx: -8, dy: -8)
                guard let button = before.nodes.first(where: { $0.type == .button && $0.isEnabled && $0.label.contains(way) && $0.frame.intersects(near) }) else { continue }
                tap(CGPoint(x: button.frame.midX, y: button.frame.midY))
                let after = settled()
                look(after)
                if after.picture != before.picture { return (.yes, "") }
            }
            return (.no, "nothing on display changes")
        case "a picker":
            if node.type == .segmentedControl {
                guard let other = node.all.dropFirst().first(where: { $0.type == .button && !$0.isSelected }) else { return (.unchecked, "it has one choice") }
                tap(CGPoint(x: other.frame.midX, y: other.frame.midY))
                return settled().picture != before.picture ? (.yes, other.label) : (.no, "choosing \(other.label) changes nothing on display")
            }
            tap(point)
            let choices = settled()
            look(choices)
            let old = Set(before.nodes.map(\.label))
            func isOther(_ choice: Node) -> Bool {
                guard choice.type == .button || choice.type == .menuItem || choice.type == .cell else { return false }
                return !choice.isSelected && !choice.label.isEmpty && !old.contains(choice.label) && !node.says(choice.label) && !choice.isBackButton
            }
            guard let other = choices.nodes.first(where: isOther) else { return (.unchecked, "its choices were not found") }
            tap(CGPoint(x: other.frame.midX, y: other.frame.midY))
            let after = settled()
            if after.saying(other.label).isEmpty && after.picture == before.picture { return (.no, "choosing \(other.label) changes nothing on display") }
            return (.yes, other.label)
        default:
            return (.unchecked, "the test does not operate \(check.control ?? "it")")
        }
    }

    private static let samples = ["an email address": "a@b.co", "a number": "42", "a decimal number": "42", "a phone number": "5551234", "a web address": "https://a.co", "a number password": "1234"]

    private func typed(_ check: Check, _ route: Route, _ screen: Screen, _ look: (Display) -> Void) -> (Result, String) {
        let (found, why) = shown(check, route, screen)
        guard let (_, node, point) = found else { return why }
        if !node.isEnabled { return (.unchecked, "the field is disabled") }
        let sample = ChecklistRun.samples[check.target ?? ""] ?? "Ab12"
        tap(point)
        guard app.keyboards.firstMatch.waitForExistence(timeout: 6) else { return (.no, "no keyboard comes up") }
        app.typeText(sample)
        let display = settled(4)
        look(display)   // what stands over the keyboard shows now
        // The field is the one at its place: what was typed may have taken the placeholder it was found by.
        func apart(_ field: Node) -> CGFloat { abs(field.frame.midX - node.frame.midX) + abs(field.frame.minY - node.frame.minY) }
        let fields = display.nodes.filter { $0.type == node.type }
        let value = fields.min { apart($0) < apart($1) }?.value ?? ""
        if node.type == .secureTextField { return !value.isEmpty && value != node.value && !value.contains(sample) ? (.yes, "hidden") : (.no, "the field shows \(value)") }
        if value.lowercased().contains(sample.lowercased()) { return (.yes, sample) }
        return !value.isEmpty && value != node.value && value != node.placeholder ? (.yes, "\(sample) is shown as \(value)") : (.no, "\(sample) was typed and the field shows \(value)")
    }

    private func shot(_ name: String) {
        try? FileManager.default.createDirectory(atPath: directory, withIntermediateDirectories: true)
        try? XCUIScreen.main.screenshot().pngRepresentation.write(to: URL(fileURLWithPath: directory).appendingPathComponent("checklist-\(name).png"))
    }
}
