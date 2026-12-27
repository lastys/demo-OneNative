import SwiftUI

/// ri-241: the iPhone run of OneNative's remaining-issues ticket 241 (structs that change: a `mutating` method that also returns a value, a protocol's `mutating` requirement, `for var` and
/// `if var`, `didSet`, a `subscript` with a `set`, and changes of a list and a set). `Original/` is the Swift OneNative converted; the Android app runs the Compose it wrote, untouched.
extension Feature {
    static let ri241StructChanges = Feature(
        id: "ri-241",
        title: "Structs that change",
        ticket: "remaining-issues 241",
        summary: "A Swift struct is copied when it is assigned; OneNative's Kotlin gives each change a new value instead. Ticket 241 adds a mutating method that also returns a value, a protocol's mutating method, for var and if var, didSet, a subscript's set, and the changes of a list and a set. Tap each button once, top to bottom, on both phones: the six rows should read the same.",
        steps: [
            Step(id: "B · Build",
                 whatToDo: "The GitHub Actions builds of the IPA and of the Android app.",
                 whatYouShouldSee: "Both build. On Android this is the first Gradle build of the converted screen (the PC compiled only its models)."),
            Step(id: "C1 · Start",
                 whatToDo: "Open \"Struct changes\" on both phones before tapping anything.",
                 whatYouShouldSee: "S1 stack 3 items, last popped 0, size 0 · S2 counter 0 · S3 level 0, changes 0, clamped 0 · S4 cells 0 0 0 · S5 list 4 first 5, tags a · S6 copies 137, list 3."),
            Step(id: "C2 · Tap each once",
                 whatToDo: "Tap Pop, Push 9, Bump, Level up, Clamp 30, Cell and Tidy, once each, in that order.",
                 whatYouShouldSee: "S1 stack 3 items, last popped 3, size 3 · S2 counter 1 · S3 level 1, changes 1, clamped 10 · S4 cells 0 5 0 · S5 list 3 first 1, tags b · S6 copies 137, list 3."),
            Step(id: "C3 · Again",
                 whatToDo: "Tap Pop twice, Level up twice and Clamp 30 once more.",
                 whatYouShouldSee: "S1 stack 1 items, last popped 2, size 3 · S3 level 3, changes 3, clamped 10. The two phones read the same."),
        ],
        entries: [
            Entry(id: "changes", title: "Struct changes") { AnyView(Ri241ChangesView()) },
        ]
    )
}
