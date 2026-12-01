import SwiftUI

/// ri-13: the Android-to-iOS half. `Generated/` is OneNative's SwiftUI, untouched, for a small Android sample written for this run (four custom Views using the
/// drawing, touch and ValueAnimator shapes the converter translates, in one LinearLayout) and for a Compose screen of tap gestures written from Google's
/// compose-samples shapes (Jetchat's double-tap bubble, JetLagged's ripple-less clickable, Jetchat's and Jetsnack's buttons with a role, a hint and `enabled`).
/// The Android originals ran on an emulator (Pixel, density 3) in a 360 x 560 dp box at the top left; their screenshots at five animation checkpoints are
/// `shots/ri-13/android-checkpoint-<fraction>.png`. Only the hosts below are written for the run.

/// The two animators of the sample run for 2000 ms (SpinnerView: 0 to 360 degrees, linear, repeating; EasingView: x 20 to 300, the default ease, reversing).
let ri13AnimatorSeconds = 2.0

/// The sample's activity_main.xml as OneNative converted it (Generated/ActivityMainView.swift), rebuilt here only to pass each animated view the checkpoint:
/// the same column, frames and order; `parityElapsed` is the converted views' own checkpoint parameter.
struct Ri13CheckpointColumn: View {
    let fraction: Double

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ShapesView()
                .frame(maxWidth: .infinity, minHeight: 200, maxHeight: 200)
            SpinnerView(parityElapsed: fraction * ri13AnimatorSeconds)
                .frame(maxWidth: .infinity, minHeight: 100, maxHeight: 100)
            EasingView(parityElapsed: fraction * ri13AnimatorSeconds)
                .frame(maxWidth: .infinity, minHeight: 60, maxHeight: 60)
            DotView()
                .frame(maxWidth: .infinity, minHeight: 200, maxHeight: 200)
        }
    }
}

/// The 360 x 560 pt white box at the top left of a grey screen, as the Android probe shows it.
struct Ri13Box<Content: View>: View {
    @ViewBuilder let content: () -> Content

    var body: some View {
        content()
            .frame(width: 360, height: 560, alignment: .top)
            .background(Color.white)
            .clipped()
    }
}

struct Ri13CheckpointsView: View {
    static let fractions: [Double] = [0, 0.25, 0.5, 0.75, 1]
    @State private var fraction = 0.25

    var body: some View {
        ZStack(alignment: .topLeading) {
            Color(white: 0.933).ignoresSafeArea()
            VStack(alignment: .leading, spacing: 12) {
                Ri13Box { Ri13CheckpointColumn(fraction: fraction) }
                Picker("Checkpoint", selection: $fraction) {
                    ForEach(Ri13CheckpointsView.fractions, id: \.self) { f in
                        Text(f == 0 || f == 1 ? String(format: "%.0f", f) : String(format: "%.2f", f)).tag(f)
                    }
                }
                .pickerStyle(.segmented)
                .frame(width: 360)
                Text("Checkpoint \(String(format: "%.2f", fraction)) of 2 s: compare with shots/ri-13/android-checkpoint-\(fraction == 0 || fraction == 1 ? String(format: "%.0f", fraction) : String(format: "%g", fraction)).png")
                    .font(.footnote)
                    .frame(width: 360, alignment: .leading)
            }
        }
    }
}

struct Ri13LiveView: View {
    var body: some View {
        ZStack(alignment: .topLeading) {
            Color(white: 0.933).ignoresSafeArea()
            Ri13Box { ActivityMainView() }
        }
    }
}

struct Ri13TapsView: View {
    var body: some View {
        ScrollView { TapsScreenView() }
    }
}
