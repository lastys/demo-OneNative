import XCTest

/// The behaviour checklist of each screen, run on a simulator (remaining-issues 91). Written by `OneNative checklist`; do not edit it.
/// The results are printed and written to `checklist-ios.txt` in `ONENATIVE_ARTIFACTS` (pass it to xcodebuild as `TEST_RUNNER_ONENATIVE_ARTIFACTS`).
/// Screens with no check: Dates, Page, Red, WebPage, Zoom.
final class SwiftUiFormsChecklistTests: XCTestCase {
    func test_Alert() { ChecklistRun.shared.run("Alert", in: self) }
    func test_Amount() { ChecklistRun.shared.run("Amount", in: self) }
    func test_Bell() { ChecklistRun.shared.run("Bell", in: self) }
    func test_Browser() { ChecklistRun.shared.run("Browser", in: self) }
    func test_Card() { ChecklistRun.shared.run("Card", in: self) }
    func test_DragDrop() { ChecklistRun.shared.run("DragDrop", in: self) }
    func test_Effects() { ChecklistRun.shared.run("Effects", in: self) }
    func test_Feed() { ChecklistRun.shared.run("Feed", in: self) }
    func test_Files() { ChecklistRun.shared.run("Files", in: self) }
    func test_FocusForm() { ChecklistRun.shared.run("FocusForm", in: self) }
    func test_Grid() { ChecklistRun.shared.run("Grid", in: self) }
    func test_Inspector() { ChecklistRun.shared.run("Inspector", in: self) }
    func test_Measured() { ChecklistRun.shared.run("Measured", in: self) }
    func test_OpenTrips() { ChecklistRun.shared.run("OpenTrips", in: self) }
    func test_Outline() { ChecklistRun.shared.run("Outline", in: self) }
    func test_PeopleTable() { ChecklistRun.shared.run("PeopleTable", in: self) }
    func test_Picture() { ChecklistRun.shared.run("Picture", in: self) }
    func test_Pinch() { ChecklistRun.shared.run("Pinch", in: self) }
    func test_Ring() { ChecklistRun.shared.run("Ring", in: self) }
    func test_Root() { ChecklistRun.shared.run("Root", in: self) }
    func test_Rows() { ChecklistRun.shared.run("Rows", in: self) }
    func test_SalesChart() { ChecklistRun.shared.run("SalesChart", in: self) }
    func test_SavedItems() { ChecklistRun.shared.run("SavedItems", in: self) }
    func test_ScrollPosition() { ChecklistRun.shared.run("ScrollPosition", in: self) }
    func test_Search() { ChecklistRun.shared.run("Search", in: self) }
    func test_Split() { ChecklistRun.shared.run("Split", in: self) }
    func test_Tags() { ChecklistRun.shared.run("Tags", in: self) }
    func test_Trips() { ChecklistRun.shared.run("Trips", in: self) }
    func test_Wave() { ChecklistRun.shared.run("Wave", in: self) }
}

private let checklistStart: String? = "root"
private let checklistLanguage: String? = nil

private let checklistScreens: [Screen] = [
    Screen(name: "Alert", route: "alert", opens: nil, checks: [
        Check(kind: .control, what: "a button \"Save\"", control: "a button", label: "Save", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Save\"", control: nil, label: "Save", target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Amount", route: "amount", opens: nil, checks: [
        Check(kind: .control, what: "a text field \"Amount\"", control: "a text field", label: "Amount", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Amount\"", control: nil, label: "Amount", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 3, always: 3, when: nil),
        Check(kind: .input, what: "\"Amount\" takes text", control: "a text field", label: "Amount", target: "text", times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Bell", route: "bell", opens: nil, checks: [
        Check(kind: .control, what: "a button \"Ring\"", control: "a button", label: "Ring", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Ring\"", control: nil, label: "Ring", target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Browser", route: "browser", opens: nil, checks: [
        Check(kind: .control, what: "a button \"Clear\"", control: "a button", label: "Clear", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Clear\"", control: nil, label: "Clear", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Card", route: "card", opens: nil, checks: [
        Check(kind: .control, what: "a button \"Tap\"", control: "a button", label: "Tap", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Tap\"", control: nil, label: "Tap", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Taps: {}\"", control: nil, label: "Taps: {}", target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Dates", route: "dates", opens: nil, checks: [
    ]),
    Screen(name: "DragDrop", route: "dragdrop", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 2, always: 0, when: "as rows without a list of their own"),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 2, always: 0, when: "in the rows of a list"),
    ]),
    Screen(name: "Effects", route: "effects", opens: nil, checks: [
        Check(kind: .control, what: "a button \"Switch\"", control: "a button", label: "Switch", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Switch\"", control: nil, label: "Switch", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Feed", route: "feed", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 0, when: "in the rows of a list"),
    ]),
    Screen(name: "Files", route: "files", opens: nil, checks: [
        Check(kind: .control, what: "a button \"Export\"", control: "a button", label: "Export", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Import\"", control: "a button", label: "Import", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Export\"", control: nil, label: "Export", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Import\"", control: nil, label: "Import", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "FocusForm", route: "focusform", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Done\"", control: "a button", label: "Done", target: nil, times: 1, always: 0, when: "over the keyboard"),
        Check(kind: .control, what: "a password field \"Password\"", control: "a password field", label: "Password", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a text field \"User\"", control: "a text field", label: "User", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Done\"", control: nil, label: "Done", target: nil, times: 1, always: 0, when: "over the keyboard"),
        Check(kind: .text, what: "shows \"Password\"", control: nil, label: "Password", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"User\"", control: nil, label: "User", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .input, what: "\"Password\" takes a password", control: "a password field", label: "Password", target: "a password", times: 1, always: 1, when: nil),
        Check(kind: .input, what: "\"User\" takes text", control: "a text field", label: "User", target: "text", times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Grid", route: "grid", opens: nil, checks: [
        Check(kind: .text, what: "shows \"a\"", control: nil, label: "a", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"b\"", control: nil, label: "b", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"c\"", control: nil, label: "c", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"d\"", control: nil, label: "d", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"e\"", control: nil, label: "e", target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Inspector", route: "inspector", opens: nil, checks: [
        Check(kind: .control, what: "a button \"Info\"", control: "a button", label: "Info", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Info\"", control: nil, label: "Info", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Main\"", control: nil, label: "Main", target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Measured", route: "measured", opens: nil, checks: [
        Check(kind: .text, what: "shows \"Height {}\"", control: nil, label: "Height {}", target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "OpenTrips", route: "opentrips", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Add\"", control: "a button", label: "Add", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Add\"", control: nil, label: "Add", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 0, when: "in the rows of a list"),
        Check(kind: .swipe, what: "swiping a row offers \"Delete\"", control: nil, label: "Delete", target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Outline", route: "outline", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 0, when: "in the rows of a list"),
    ]),
    Screen(name: "Page", route: "page", opens: nil, checks: [
    ]),
    Screen(name: "PeopleTable", route: "peopletable", opens: nil, checks: [
        Check(kind: .text, what: "shows \"{}\"", control: nil, label: nil, target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Picture", route: "picture", opens: nil, checks: [
        Check(kind: .control, what: "a progress indicator", control: "a progress indicator", label: nil, target: nil, times: 1, always: 0, when: "while a picture loads or when it fails"),
        Check(kind: .control, what: "a share button", control: "a share button", label: nil, target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Pinch", route: "pinch", opens: nil, checks: [
        Check(kind: .text, what: "shows \"{}\"", control: nil, label: nil, target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Red", route: "red", opens: nil, checks: [
    ]),
    Screen(name: "Ring", route: "ring", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 0, when: "as rows without a list of their own"),
        Check(kind: .control, what: "a button \"Glow\"", control: "a button", label: "Glow", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Glow\"", control: nil, label: "Glow", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"One\"", control: nil, label: "One", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Top\"", control: nil, label: "Top", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Wide\"", control: nil, label: "Wide", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"{}\"", control: nil, label: nil, target: nil, times: 1, always: 0, when: "in the rows of a list"),
    ]),
    Screen(name: "Root", route: "root", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 1, when: nil),
        Check(kind: .row, what: "a section \"Drawing and motion\"", control: "a section", label: "Drawing and motion", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .row, what: "a section \"Input\"", control: "a section", label: "Input", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .row, what: "a section \"Layout\"", control: "a section", label: "Layout", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .row, what: "a section \"Lists\"", control: "a section", label: "Lists", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .row, what: "a section \"Models\"", control: "a section", label: "Models", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .row, what: "a section \"Other views\"", control: "a section", label: "Other views", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Alert\"", control: "a button", label: "Alert", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Amount\"", control: "a button", label: "Amount", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Bell\"", control: "a button", label: "Bell", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Browser\"", control: "a button", label: "Browser", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Card\"", control: "a button", label: "Card", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Chart\"", control: "a button", label: "Chart", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Dates\"", control: "a button", label: "Dates", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Drag and drop\"", control: "a button", label: "Drag and drop", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Effects\"", control: "a button", label: "Effects", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Feed\"", control: "a button", label: "Feed", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Files\"", control: "a button", label: "Files", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Focus\"", control: "a button", label: "Focus", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Grid\"", control: "a button", label: "Grid", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Inspector\"", control: "a button", label: "Inspector", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Measured\"", control: "a button", label: "Measured", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Open trips\"", control: "a button", label: "Open trips", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Outline\"", control: "a button", label: "Outline", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Picture\"", control: "a button", label: "Picture", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Pinch and rotate\"", control: "a button", label: "Pinch and rotate", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Red controller\"", control: "a button", label: "Red controller", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Ring\"", control: "a button", label: "Ring", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Rows\"", control: "a button", label: "Rows", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Saved items\"", control: "a button", label: "Saved items", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Scroll\"", control: "a button", label: "Scroll", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Search\"", control: "a button", label: "Search", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Shape\"", control: "a button", label: "Shape", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Split\"", control: "a button", label: "Split", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Table\"", control: "a button", label: "Table", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Tags\"", control: "a button", label: "Tags", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Trips\"", control: "a button", label: "Trips", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Web page\"", control: "a button", label: "Web page", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Zoom\"", control: "a button", label: "Zoom", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Alert\"", control: nil, label: "Alert", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Amount\"", control: nil, label: "Amount", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Bell\"", control: nil, label: "Bell", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Browser\"", control: nil, label: "Browser", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Card\"", control: nil, label: "Card", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Chart\"", control: nil, label: "Chart", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Dates\"", control: nil, label: "Dates", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Drag and drop\"", control: nil, label: "Drag and drop", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Drawing and motion\"", control: nil, label: "Drawing and motion", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Effects\"", control: nil, label: "Effects", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Feed\"", control: nil, label: "Feed", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Files\"", control: nil, label: "Files", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Focus\"", control: nil, label: "Focus", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Forms\"", control: nil, label: "Forms", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Grid\"", control: nil, label: "Grid", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Input\"", control: nil, label: "Input", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Inspector\"", control: nil, label: "Inspector", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Layout\"", control: nil, label: "Layout", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Lists\"", control: nil, label: "Lists", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Measured\"", control: nil, label: "Measured", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Models\"", control: nil, label: "Models", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Open trips\"", control: nil, label: "Open trips", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Other views\"", control: nil, label: "Other views", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Outline\"", control: nil, label: "Outline", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Picture\"", control: nil, label: "Picture", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Pinch and rotate\"", control: nil, label: "Pinch and rotate", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Red controller\"", control: nil, label: "Red controller", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Ring\"", control: nil, label: "Ring", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Rows\"", control: nil, label: "Rows", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Saved items\"", control: nil, label: "Saved items", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Scroll\"", control: nil, label: "Scroll", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Search\"", control: nil, label: "Search", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Shape\"", control: nil, label: "Shape", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Split\"", control: nil, label: "Split", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Table\"", control: nil, label: "Table", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Tags\"", control: nil, label: "Tags", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Trips\"", control: nil, label: "Trips", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Web page\"", control: nil, label: "Web page", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Zoom\"", control: nil, label: "Zoom", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Alert\" opens alert", control: "a button", label: "Alert", target: "alert", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Amount\" opens amount", control: "a button", label: "Amount", target: "amount", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Bell\" opens bell", control: "a button", label: "Bell", target: "bell", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Browser\" opens browser", control: "a button", label: "Browser", target: "browser", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Card\" opens card", control: "a button", label: "Card", target: "card", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Chart\" opens saleschart", control: "a button", label: "Chart", target: "saleschart", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Dates\" opens dates", control: "a button", label: "Dates", target: "dates", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Drag and drop\" opens dragdrop", control: "a button", label: "Drag and drop", target: "dragdrop", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Effects\" opens effects", control: "a button", label: "Effects", target: "effects", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Feed\" opens feed", control: "a button", label: "Feed", target: "feed", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Files\" opens files", control: "a button", label: "Files", target: "files", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Focus\" opens focusform", control: "a button", label: "Focus", target: "focusform", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Grid\" opens grid", control: "a button", label: "Grid", target: "grid", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Inspector\" opens inspector", control: "a button", label: "Inspector", target: "inspector", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Measured\" opens measured", control: "a button", label: "Measured", target: "measured", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Open trips\" opens opentrips", control: "a button", label: "Open trips", target: "opentrips", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Outline\" opens outline", control: "a button", label: "Outline", target: "outline", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Picture\" opens picture", control: "a button", label: "Picture", target: "picture", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Pinch and rotate\" opens pinch", control: "a button", label: "Pinch and rotate", target: "pinch", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Red controller\" opens red", control: "a button", label: "Red controller", target: "red", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Ring\" opens ring", control: "a button", label: "Ring", target: "ring", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Rows\" opens rows", control: "a button", label: "Rows", target: "rows", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Saved items\" opens saveditems", control: "a button", label: "Saved items", target: "saveditems", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Scroll\" opens scrollposition", control: "a button", label: "Scroll", target: "scrollposition", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Search\" opens search", control: "a button", label: "Search", target: "search", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Shape\" opens wave", control: "a button", label: "Shape", target: "wave", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Split\" opens split", control: "a button", label: "Split", target: "split", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Table\" opens peopletable", control: "a button", label: "Table", target: "peopletable", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Tags\" opens tags", control: "a button", label: "Tags", target: "tags", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Trips\" opens trips", control: "a button", label: "Trips", target: "trips", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Web page\" opens webpage", control: "a button", label: "Web page", target: "webpage", times: 1, always: 1, when: nil),
        Check(kind: .tap, what: "tapping \"Zoom\" opens zoom", control: "a button", label: "Zoom", target: "zoom", times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Rows", route: "rows", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 3, always: 2, when: "as rows without a list of their own"),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 3, always: 0, when: "in the rows of a list"),
    ]),
    Screen(name: "SalesChart", route: "saleschart", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 0, when: "as rows without a list of their own"),
    ]),
    Screen(name: "SavedItems", route: "saveditems", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 0, when: "in the rows of a list"),
    ]),
    Screen(name: "ScrollPosition", route: "scrollposition", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 0, when: "as rows without a list of their own"),
        Check(kind: .text, what: "shows \"Row {}\"", control: nil, label: "Row {}", target: nil, times: 1, always: 0, when: "in the rows of a list"),
    ]),
    Screen(name: "Search", route: "search", opens: nil, checks: [
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Split", route: "split", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 0, when: "in the rows of a list"),
    ]),
    Screen(name: "Tags", route: "tags", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 0, when: "as rows without a list of their own"),
        Check(kind: .text, what: "shows \"Tag {}\"", control: nil, label: "Tag {}", target: nil, times: 1, always: 0, when: "in the rows of a list"),
    ]),
    Screen(name: "Trips", route: "trips", opens: nil, checks: [
        Check(kind: .row, what: "a list", control: "a list", label: nil, target: nil, times: 1, always: 1, when: nil),
        Check(kind: .control, what: "a button \"Add\"", control: "a button", label: "Add", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Add\"", control: nil, label: "Add", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows a value", control: nil, label: nil, target: nil, times: 1, always: 0, when: "in the rows of a list"),
        Check(kind: .swipe, what: "swiping a row offers \"Delete\"", control: nil, label: "Delete", target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "Wave", route: "wave", opens: nil, checks: [
        Check(kind: .control, what: "a button \"Go\"", control: "a button", label: "Go", target: nil, times: 1, always: 1, when: nil),
        Check(kind: .text, what: "shows \"Go\"", control: nil, label: "Go", target: nil, times: 1, always: 1, when: nil),
    ]),
    Screen(name: "WebPage", route: "webpage", opens: nil, checks: [
    ]),
    Screen(name: "Zoom", route: "zoom", opens: nil, checks: [
    ]),
]

private let checklistLinks: [Link] = [
    Link(from: "root", to: "rows", step: Step(control: "a button", label: "Rows", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "dragdrop", step: Step(control: "a button", label: "Drag and drop", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "outline", step: Step(control: "a button", label: "Outline", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "peopletable", step: Step(control: "a button", label: "Table", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "split", step: Step(control: "a button", label: "Split", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "feed", step: Step(control: "a button", label: "Feed", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "alert", step: Step(control: "a button", label: "Alert", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "search", step: Step(control: "a button", label: "Search", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "trips", step: Step(control: "a button", label: "Trips", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "opentrips", step: Step(control: "a button", label: "Open trips", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "saveditems", step: Step(control: "a button", label: "Saved items", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "focusform", step: Step(control: "a button", label: "Focus", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "dates", step: Step(control: "a button", label: "Dates", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "amount", step: Step(control: "a button", label: "Amount", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "files", step: Step(control: "a button", label: "Files", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "grid", step: Step(control: "a button", label: "Grid", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "tags", step: Step(control: "a button", label: "Tags", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "measured", step: Step(control: "a button", label: "Measured", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "inspector", step: Step(control: "a button", label: "Inspector", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "saleschart", step: Step(control: "a button", label: "Chart", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "wave", step: Step(control: "a button", label: "Shape", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "ring", step: Step(control: "a button", label: "Ring", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "card", step: Step(control: "a button", label: "Card", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "zoom", step: Step(control: "a button", label: "Zoom", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "bell", step: Step(control: "a button", label: "Bell", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "effects", step: Step(control: "a button", label: "Effects", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "scrollposition", step: Step(control: "a button", label: "Scroll", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "pinch", step: Step(control: "a button", label: "Pinch and rotate", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "picture", step: Step(control: "a button", label: "Picture", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "webpage", step: Step(control: "a button", label: "Web page", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "browser", step: Step(control: "a button", label: "Browser", isTab: false, atOnce: true), when: nil),
    Link(from: "root", to: "red", step: Step(control: "a button", label: "Red controller", isTab: false, atOnce: true), when: nil),
    Link(from: "browser", to: "page", step: nil, when: nil),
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
