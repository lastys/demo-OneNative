import SwiftUI

struct AnimationsScreenView: View {
    @State private var started = false

    var body: some View {
        let transition = updateTransition(targetState: started)
        VStack {
            VStack(alignment: .leading, spacing: 0) {
                Text("ri-53 animations")
                Spacer()
                    .frame(height: 16)
                HStack(alignment: .top, spacing: 0) {
                    GrowingBar(transition: transition)
                    Spacer()
                        .frame(width: 40)
                    ScalingBox(started: started)
                }
                    .frame(height: 160)
                Spacer()
                    .frame(height: 24)
                HStack(alignment: .top, spacing: 0) {
                    if started {
                        SpinningBar()
                    }
                    Spacer()
                        .frame(width: 40)
                    if started {
                        Bubbles(count: 3)
                    }
                }
                    .frame(height: 160)
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                .padding(24)
        }
            .task {
                try? await Task.sleep(nanoseconds: UInt64(1500) * 1_000_000)
        started = true
            }
    }
}
