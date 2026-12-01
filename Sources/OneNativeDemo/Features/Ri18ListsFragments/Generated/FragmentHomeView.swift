import SwiftUI

struct FragmentHomeView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("This is Home")
                .font(.system(size: 24))
            Button(action: { onNextClick() }) {
                Text("Go to Detail")
            }
        }
            .padding(16)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    @Environment(\.navGraphActions) private var navGraphActions

    private func onNextClick() {
        navGraphActions?.actionHomeToDetail()
    }
}
