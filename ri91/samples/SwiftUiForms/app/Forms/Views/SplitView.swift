import SwiftUI

struct SplitView: View {
    @State private var selection: String?

    var body: some View {
        NavigationSplitView {
            List(["A", "B"], id: \.self, selection: $selection) {
                Text($0)
            }
        } detail: {
            Text(selection ?? "None")
        }
    }
}
