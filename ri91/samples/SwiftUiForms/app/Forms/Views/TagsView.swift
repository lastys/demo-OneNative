import SwiftUI

struct TagsView: View {
    var body: some View {
        FlowLayout(spacing: 8) {
            ForEach(0..<9) { index in
                Text("Tag \(index)")
            }
        }
    }
}
