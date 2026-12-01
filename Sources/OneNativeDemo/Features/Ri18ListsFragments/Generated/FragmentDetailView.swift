import SwiftUI

struct FragmentDetailView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("This is Detail")
                .font(.system(size: 24))
            Button(action: { onBackClick() }) {
                Text("Back to Home")
            }
        }
            .padding(16)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    @Environment(\.dismiss) private var dismissFromOnBackClick

    private func onBackClick() {
        dismissFromOnBackClick()
    }
}
