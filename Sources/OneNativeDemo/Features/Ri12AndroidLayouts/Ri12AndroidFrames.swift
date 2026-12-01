import Foundation

/// Generated from the emulator run of Google's own ConstraintLayout examples (views-widgets-samples, Apache-2.0), inflated unchanged by the real Android ConstraintLayout 2.1.4 in a 360 x 640 dp box
/// (OneNative tools/autolayout-runtime/android-probe/real-layouts, the RI12 log; Pixel_10_Pro emulator, density 3.0, 2026-11-28): every view in the layout's order, with its frame in dp. Do not edit by hand.

struct Ri12Expected {
    let name: String
    let text: String
    let x: Double
    let y: Double
    let w: Double
    let h: Double
}

enum Ri12Android {
    /// constraint_example_1.xml
    static let example1: [Ri12Expected] = [
        Ri12Expected(name: "button3", text: "Centered Button", x: 79.7, y: 87.3, w: 201.0, h: 48.0),
        Ri12Expected(name: "textView2", text: "Basic Centering", x: 75.0, y: 16.0, w: 210.0, h: 40.3),
        Ri12Expected(name: "button31", text: "Button", x: 136.0, y: 568.0, w: 88.0, h: 48.0),
        Ri12Expected(name: "button32", text: "Button", x: 136.0, y: 328.3, w: 88.0, h: 48.0),
        Ri12Expected(name: "button33", text: "Button", x: 236.7, y: 304.3, w: 88.0, h: 48.0),
        Ri12Expected(name: "button34", text: "Button", x: 108.0, y: 207.3, w: 88.0, h: 48.0),
    ]
    /// constraint_example_6.xml
    static let example6: [Ri12Expected] = [
        Ri12Expected(name: "button4", text: "Button", x: 24.0, y: 296.0, w: 88.0, h: 48.0),
        Ri12Expected(name: "button5", text: "Button", x: 24.0, y: 344.0, w: 88.0, h: 48.0),
        Ri12Expected(name: "button6", text: "Button", x: 24.0, y: 392.0, w: 88.0, h: 48.0),
        Ri12Expected(name: "textView3", text: "Basic Chains", x: 93.7, y: 20.0, w: 172.7, h: 40.3),
        Ri12Expected(name: "button7", text: "Button", x: 24.0, y: 440.0, w: 88.0, h: 48.0),
        Ri12Expected(name: "button8", text: "Button", x: 24.0, y: 488.0, w: 88.0, h: 48.0),
        Ri12Expected(name: "button9", text: "Button", x: 136.0, y: 488.0, w: 88.0, h: 48.0),
        Ri12Expected(name: "button10", text: "Button", x: 248.0, y: 488.0, w: 88.0, h: 48.0),
    ]
}
