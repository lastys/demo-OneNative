import SwiftUI
import Ri23RecyclerViewSimple

/// ri-23: the iPhone run of OneNative's remaining-issues ticket 19 (an Android XML sample, on the iPhone).
/// `Sources/Ri23RecyclerViewSimple/Generated/` is OneNative's Swift, untouched, for Google's RecyclerViewSimple sample (android/views-widgets-samples, Apache License 2.0; its source is in
/// `shots/ri-23/android-sample-src/`, the conversion report is `shots/ri-23/conversion-report.md`): one Activity, a RecyclerView of the 13 flower names of `R.array.flower_array`, a row layout
/// with one TextView at 50 dp. It lives in a framework of its own because its screen is called `ActivityMainView`, as ri-13's is. Only `Ri23RecyclerViewSimpleRoot` (in the framework) and this file are written for the run.
extension Feature {
    static let ri23RecyclerViewSimple = Feature(
        id: "ri-23",
        title: "An Android XML sample, converted",
        ticket: "remaining-issues 19",
        summary: "Google's RecyclerViewSimple sample (an XML layout with a RecyclerView, a row layout with one big TextView, the names read from a string-array) converted by OneNative to SwiftUI, untouched. The Android original runs in the Android demo app.",
        steps: [
            Step(id: "S1 · The list",
                 whatToDo: "Open \"RecyclerViewSimple\" and read the list.",
                 whatYouShouldSee: "Thirteen flower names in this order: Lily, Poppy, Sunflower, Freesia, Daisy, Rose, Daffodil, Lavender, Peony, Lilac, Dahlia, Tulip, Dandelion. Each is one line of large text (50 points, about 5 times the size of body text) at the left, and no row shows \"TextView\" (the layout's placeholder). The list fills the screen below the status bar."),
            Step(id: "S2 · Scrolling",
                 whatToDo: "Scroll to the end of the list and back to the top.",
                 whatYouShouldSee: "The list scrolls smoothly; \"Dandelion\" is reachable as the last row and \"Lily\" is the first when you return. Nothing is repeated or missing. (iOS draws thin separators between rows and an inset at the left; Android's original has none: both are expected.)"),
            Step(id: "R1 · Rotation",
                 whatToDo: "Rotate the phone to landscape and back.",
                 whatYouShouldSee: "The list is still the same thirteen names and stays usable in both orientations."),
        ],
        entries: [
            Entry(id: "recyclerview-simple", title: "RecyclerViewSimple") { AnyView(Ri23RecyclerViewSimpleRoot()) },
        ]
    )
}
