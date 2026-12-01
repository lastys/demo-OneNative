import SwiftUI

/// ri-12: the iOS column of the Android-to-iOS acceptance of OneNative's remaining-issues ticket 10 (see Ri12Check.swift).
extension Feature {
    static let ri12AndroidLayouts = Feature(
        id: "ri-12",
        title: "Android layouts, converted to iOS",
        ticket: "remaining-issues 10",
        summary: "Two of Google's own Android ConstraintLayout examples, converted by OneNative to UIKit Auto Layout. Each is laid out here by iOS and every view's frame is compared with the frame real Android ConstraintLayout gave the original layout on an emulator. The app is left-to-right only (the sample's manifest says supportsRtl=\"true\"; the run uses it as false, and says so).",
        steps: [
            Step(id: "A1 · Every view is where Android put it",
                 whatToDo: "Start the Android layouts check. Read the line at the top and the line under each box.",
                 whatYouShouldSee: "\"14 of 14 views are where Android put them\" in green, \"6 of 6 match\" under Basic centering and \"8 of 8 match\" under Basic chains, and PASS on every view. The first iPhone run had button33 collapsed to 0 x 0 (the converter's spacer guides needed a negative width); it is now centred on its anchor, as Android does. A FAIL: screenshot it and name the view."),
            Step(id: "A2 · The centred layout",
                 whatToDo: "Under \"Basic centering\" look at the box and at shots/ri-12/android-constraint_example_1.png in the demo repository.",
                 whatYouShouldSee: "The same arrangement: the heading at the top, \"Centered Button\" below it, four buttons placed relative to each other and to the edges, one at the bottom centre. Fonts differ; positions are the same."),
            Step(id: "A3 · The chains",
                 whatToDo: "Under \"Basic chains\" look at the box and at shots/ri-12/android-constraint_example_6.png.",
                 whatYouShouldSee: "A column of four buttons at the left, a heading above, and a row of three buttons spread across the bottom, the same as in the Android picture."),
            Step(id: "A4 · The phone does not matter",
                 whatToDo: "Rotate the phone to landscape and back.",
                 whatYouShouldSee: "The boxes and numbers do not change: each is a fixed 360 x 640 pt."),
        ],
        entries: [
            Entry(id: "check", title: "Start the Android layouts check") {
                AnyView(Ri12RunView())
            },
        ]
    )
}
