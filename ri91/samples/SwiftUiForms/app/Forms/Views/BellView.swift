import SwiftUI

struct BellView: View {
    @State private var count = 0

    var body: some View {
        VStack {
            Image(systemName: "bell")
                .phaseAnimator([false, true], trigger: count) { view, phase in
                    view.scaleEffect(phase ? 1.5 : 1)
                }
            Image(systemName: "bell.fill")
                .symbolEffect(.bounce, value: count)
            Button("Ring") {
                count += 1
            }
        }
    }
}
