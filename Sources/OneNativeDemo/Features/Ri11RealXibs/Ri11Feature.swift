import SwiftUI

/// ri-11: the iPhone column of the parity run of the real converted screens (OneNative, remaining-issues ticket 10).
/// Wikipedia iOS's own XIB files (MIT, `Original/`, unchanged) are loaded by UIKit and laid out in a fixed 360 x 640 point host; the frame of every view is listed, next to the frame of the matching node
/// of OneNative's converted Compose screen, which ran on an Android emulator in a 360 x 640 dp host (screenshots in `shots/ri-11/`). The code that loads and reads the XIBs is written only for the run.
extension Feature {
    static let ri11RealXibs = Feature(
        id: "ri-11",
        title: "Real screens, converted",
        ticket: "remaining-issues 10",
        summary: "Six real Wikipedia screens (XIB files, unchanged) laid out by UIKit, with every view's frame, beside the same screens converted by OneNative to Compose and run on an Android emulator. Its first run found a real fault: a popover collapsed to nothing in Compose (fixed).",
        steps: [
            Step(id: "R1 · The six screens open",
                 whatToDo: "Start the real screens run. Open each of the six screens in turn.",
                 whatYouShouldSee: "Each shows its screen inside a grey-outlined 360 x 640 box and a list of frames below it. No crash, no red message. \"Text size example\" is blank on purpose: its label's text is set by Wikipedia's code."),
            Step(id: "R2 · Same arrangement as the Android screenshot",
                 whatToDo: "For each screen, look at the picture in the box and at shots/ri-11/android-<name>.png in the demo repository: ShareView, ShareAFact, WelcomePanel, InsertMedia, ImageDimming, TextSize.",
                 whatYouShouldSee: "The same arrangement: Share has a picture centred in the screen and a Cancel button at the bottom centre; Welcome panel has one \"Label\" at the top left filling the width; Insert media has an activity indicator in the middle; Share-a-fact has \"Title\" at the top left and \"Made with the Wikipedia app\" at the bottom right. Fonts differ (San Francisco, Roboto)."),
            Step(id: "R3 · Read the frames",
                 whatToDo: "On Share and Share-a-fact read the lines under the box that say \"Android Δ\".",
                 whatYouShouldSee: "A green line means the iOS frame's x and y are within 2 pt of the Android node's. Cancel and the labels pinned by fixed offsets are expected to be green or to differ only by the font's size; write any orange line (its numbers) in Notes. Centred or text-sized views may be orange by the difference between the two fonts."),
            Step(id: "R4 · The phone does not matter",
                 whatToDo: "Rotate the phone to landscape and back on any screen.",
                 whatYouShouldSee: "The box and its numbers do not change: the host is a fixed 360 x 640 pt."),
        ],
        entries: [
            Entry(id: "run", title: "Start the real screens run") {
                AnyView(Ri11RunView())
            },
        ]
    )
}
