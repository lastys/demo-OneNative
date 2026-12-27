import SwiftUI

/// ri-270: the phone run of OneNative's remaining-issues ticket 270 (a Combine pipeline decodes pictures on the main thread).
/// `Original/` is a page of 24 large pictures written for this run in MovieSwiftUI's shape: `ImageService` fetches with `dataTaskPublisher`
/// and decodes in `tryMap`, `ImageLoader` adds `receive(on: DispatchQueue.main)`, `ImageLoaderCache` makes the loaders. A counter at the top
/// counts ten times a second on the main thread, so it stops whenever the main thread is busy.
/// In the Android demo app the same page is OneNative's converted Kotlin, untouched, twice: `ri270posters` from the converter with ticket 270's
/// fix (OneNative PR 139: `.flowOn(Dispatchers.Default)` where the Swift has `receive(on:)`), and `ri270before` from OneNative master
/// without it. Only this file is written for the run.
extension Feature {
    static let ri270PicturesOffMain = Feature(
        id: "ri-270",
        title: "Pictures decoded off the main thread",
        ticket: "remaining-issues 270",
        summary: "iOS to Android: a page of 24 large pictures loaded with Combine, as MovieSwiftUI does. On the iPhone the original Swift; in the Android demo app OneNative's converted Kotlin, once with ticket 270's fix and once without it. The Ticks counter stops while the main thread is busy: with the fix it should keep counting on Android, as on the iPhone. Needs the network (picsum.photos).",
        steps: [
            Step(id: "P1 · iPhone",
                 whatToDo: "On the iPhone, open \"Posters\" and watch Ticks while the pictures come in, then scroll down and up.",
                 whatYouShouldSee: "Ticks counts up about ten a second and does not stop while the 24 pictures appear. Scrolling is smooth."),
            Step(id: "P2 · Android before the fix",
                 whatToDo: "In the Android demo app, open \"Posters, before the fix\" and watch Ticks while the pictures come in, then scroll down and up.",
                 whatYouShouldSee: "This is the bug: Ticks stops or jumps while pictures are decoded, and scrolling stutters. Note in Notes about how long it stopped. If it never stops, the phone is fast enough to hide the bug: say so."),
            Step(id: "P3 · Android with the fix",
                 whatToDo: "Close the Android demo app (swipe it away), open it again, open \"Posters\" and watch Ticks while the pictures come in, then scroll down and up.",
                 whatYouShouldSee: "Ticks counts up about ten a second without stopping while the pictures appear, as on the iPhone. Scrolling is smooth."),
            Step(id: "P4 · The pictures",
                 whatToDo: "Compare the pictures of \"Posters\" on the two phones.",
                 whatYouShouldSee: "The same 24 pictures in the same places, three to a row, none missing."),
        ],
        entries: [
            Entry(id: "posters", title: "Posters") { AnyView(NavigationStack { Ri270PostersView() }) },
        ]
    )
}
