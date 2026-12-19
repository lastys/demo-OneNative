import SwiftUI
import Ri29NotesOriginal
import Ri29NotesRoundTrip
import Ri29ModelsOriginal
import Ri29ModelsRoundTrip
import Ri29TabsOriginal
import Ri29TabsRoundTrip

/// ri-29: the three samples of the round trip.
enum Ri29Sample: String, CaseIterable, Identifiable {
    case notes, models, tabs
    var id: String { rawValue }

    /// A: the sample as written.
    @ViewBuilder var original: some View {
        switch self {
        case .notes: Ri29NotesOriginalRoot()
        case .models: Ri29ModelsOriginalRoot()
        case .tabs: Ri29TabsOriginalRoot()
        }
    }

    /// A': what came back from Android.
    @ViewBuilder var roundTrip: some View {
        switch self {
        case .notes: Ri29NotesRoundTripRoot()
        case .models: Ri29ModelsRoundTripRoot()
        case .tabs: Ri29TabsRoundTripRoot()
        }
    }
}

/// One sample, the original and the round-tripped copy, with a switch at the top: Original, Round trip, or Both (A above A').
/// Original and Round trip stay alive while the switch flips between them, so what you changed on one (a toggle, a pushed page) is still there when you come back;
/// Both shows fresh copies of the two.
struct Ri29CompareView: View {
    enum Side: String, CaseIterable, Identifiable {
        case original = "Original", roundTrip = "Round trip", both = "Both"
        var id: String { rawValue }
    }

    let sample: Ri29Sample
    @State private var side = Side.original

    var body: some View {
        VStack(spacing: 0) {
            Picker("Version", selection: $side) {
                ForEach(Side.allCases) { Text($0.rawValue).tag($0) }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color(.secondarySystemBackground))

            switch side {
            case .both:
                VStack(spacing: 0) {
                    labelled("Original (A)") { sample.original }
                    Divider().overlay(Color.primary.opacity(0.4))
                    labelled("Round trip (A')") { sample.roundTrip }
                }
            case .original, .roundTrip:
                ZStack {
                    sample.original
                        .opacity(side == .original ? 1 : 0)
                        .allowsHitTesting(side == .original)
                    sample.roundTrip
                        .opacity(side == .roundTrip ? 1 : 0)
                        .allowsHitTesting(side == .roundTrip)
                }
            }
        }
    }

    private func labelled<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        content()
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .clipped()
            .overlay(alignment: .topTrailing) {
                Text(title)
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(Color.black.opacity(0.6), in: Capsule())
                    .padding(4)
                    .allowsHitTesting(false)
            }
    }
}
