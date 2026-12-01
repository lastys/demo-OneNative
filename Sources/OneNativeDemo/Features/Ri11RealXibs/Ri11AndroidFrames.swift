import Foundation

/// Generated from the emulator run of the converted screens (the RI11 log of the probe app, OneNative tools/autolayout-runtime/android-probe): every Compose node that has text, in dp inside a 360 x 640 dp host.
/// Pixel_10_Pro emulator, density 3.0, 2026-11-28. Do not edit by hand; run the probe again.

struct Ri11AndroidNode {
    let text: String
    let x: Double
    let y: Double
    let w: Double
    let h: Double
}

enum Ri11AndroidFrames {
    static let nodes: [String: [Ri11AndroidNode]] = [
        "ShareView": [
            Ri11AndroidNode(text: "Building Share-a-fact card...", x: 0.0, y: 0.0, w: 0.0, h: 0.0),
            Ri11AndroidNode(text: "Cancel", x: 155.0, y: 577.0, w: 50.3, h: 24.0),
        ],
        "ShareAFact": [
            Ri11AndroidNode(text: "Made with the Wikipedia app", x: 204.3, y: 601.0, w: 140.7, h: 24.0),
            Ri11AndroidNode(text: "Title", x: 15.0, y: 72.0, w: 33.7, h: 24.0),
        ],
        "WelcomePanel": [
            Ri11AndroidNode(text: "Label", x: 0.0, y: 0.0, w: 360.0, h: 590.0),
        ],
        "InsertMedia": [
        ],
        "ImageDimming": [
        ],
        "TextSize": [
        ],
    ]
}
