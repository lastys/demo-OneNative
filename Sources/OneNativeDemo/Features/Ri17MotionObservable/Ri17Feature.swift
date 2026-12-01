import SwiftUI

/// ri-17: the iPhone run of OneNative's remaining-issues ticket 13 (MotionLayout release physics and in-place observable fields).
/// `Generated/` is OneNative's output, untouched, for a small Android sample written for the run (`shots/ri-17/android-sample/`; the conversion report is `shots/ri-17/conversion-report.md`):
/// three MotionLayout screens whose OnSwipe differ only in how the touch is released (`decelerate`, `decelerateAndComplete`, `autoCompleteMode="spring"`), and a data-binding screen whose
/// `Profile` (an `ObservableField` and a `MutableLiveData`) is changed in place by two buttons. The generated code was syntax-checked with tree-sitter and its release engine compiled and exercised
/// with swiftc off-device (stage engines reach the goal, a decelerate rests at start + v^2 / 2a, the spring settles); this run is the first on a device.
/// Only the hosts below are written for the run (a white box around each UIKit screen and a title).
struct Ri17SwipeHost<Content: View>: View {
    let hint: String
    let content: Content
    init(hint: String, @ViewBuilder content: () -> Content) { self.hint = hint; self.content = content() }

    var body: some View {
        VStack(spacing: 8) {
            Text(hint).font(.footnote).foregroundStyle(.secondary).padding(.horizontal, 16)
            content
                .frame(maxWidth: .infinity)
                .frame(height: 220)
                .background(Color.white)
                .border(Color.gray.opacity(0.4))
                .padding(.horizontal, 16)
            Spacer()
        }
        .padding(.top, 12)
    }
}

extension Feature {
    static let ri17MotionObservable = Feature(
        id: "ri-17",
        title: "MotionLayout release and observable fields",
        ticket: "remaining-issues 13",
        summary: "Android to iOS: three MotionLayout swipes that differ only in how a release behaves (decelerate, decelerateAndComplete, a spring), and a data-binding screen whose ObservableField and LiveData change in place, converted by OneNative; the Swift is its output, untouched. The release uses a port of androidx's StopLogic, Decelerate and Spring engines.",
        steps: [
            Step(id: "M1 · decelerate",
                 whatToDo: "Open \"Release: decelerate\". Put a finger on the \"Swipe me\" text and flick it to the right, then lift. Do it again with a slow short drag, then lift.",
                 whatYouShouldSee: "After a flick the text keeps coasting, slows down evenly and stops where the momentum runs out, usually in the middle: it does not snap to an end. A slow short drag stops almost where you lifted. A new touch while it coasts stops it at once and carries on from there. A very hard flick may reach the right edge and stop there. (maxAcceleration is 2.)"),
            Step(id: "M2 · decelerateAndComplete",
                 whatToDo: "Open \"Release: decelerate and complete\". Drag the text about a third of the way and lift slowly. Then flick it hard to the right. Then drag it back to the left with a flick.",
                 whatYouShouldSee: "Lifted slowly it finishes the move to the nearer end (left here) with a smooth speed-up and slow-down, not a straight-line slide. A hard flick toward the end carries it to the right edge and it stops there. A flick back to the left carries it to the left edge. It never rests in the middle."),
            Step(id: "M3 · spring",
                 whatToDo: "Open \"Release: spring\". Drag the text past the middle and lift; then past the middle on the way back.",
                 whatYouShouldSee: "After lifting it is pulled to the nearer end with a springy, accelerating-then-settling motion (stiffness 100, damping 8), and ends exactly at the edge. It is clearly different from the plain slide of a normal MotionLayout swipe."),
            Step(id: "M4 · following the finger",
                 whatToDo: "On any of the three screens drag the text slowly right and left without lifting.",
                 whatYouShouldSee: "The text follows the finger one to one between the two ends (it was already like that before this ticket), and rotating the phone keeps it working."),
            Step(id: "O1 · an ObservableField changes in place",
                 whatToDo: "Open \"Profile: observable fields\". Read the two lines, tap \"Rename\", then tap \"Reset the count\".",
                 whatYouShouldSee: "At first \"Hello\" and \"5\". Tapping \"Rename\" changes the first line to \"Renamed\" at once (nothing else changes); tapping \"Reset the count\" changes the second line to \"0\" at once. Both keep their values until the screen is closed. On Android the same buttons do the same to the same two fields."),
        ],
        entries: [
            Entry(id: "decelerate", title: "Release: decelerate") { AnyView(Ri17SwipeHost(hint: "Flick the text right, then lift: it coasts and may stop in the middle.") { SwipeDecelerateViewControllerRepresentable() }) },
            Entry(id: "complete", title: "Release: decelerate and complete") { AnyView(Ri17SwipeHost(hint: "Lift slowly: it completes to the nearer end. Flick: it carries to the end.") { SwipeCompleteViewControllerRepresentable() }) },
            Entry(id: "spring", title: "Release: spring") { AnyView(Ri17SwipeHost(hint: "Lift past the middle: a spring pulls it to the end.") { SwipeSpringViewControllerRepresentable() }) },
            Entry(id: "profile", title: "Profile: observable fields") { AnyView(ActivityProfileView()) },
        ]
    )
}
