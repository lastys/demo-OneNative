import SwiftUI

struct ActivityProfileView: View {
    @StateObject private var user = Profile.make()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(user.title)
                .font(.system(size: 24))
            Text(user.count)
                .font(.system(size: 24))
            Button(action: { rename() }) {
                Text("Rename")
            }
            Button(action: { resetCount() }) {
                Text("Reset the count")
            }
        }
            .padding(16)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func rename() {
        user.setTitle("Renamed")
    }

    private func resetCount() {
        user.setCount("0")
    }
}
