import SwiftUI

struct NoteDetailViewScreenView: View {
    @State private var liked = false
    var note: Note

    var body: some View {
        VStack(alignment: .center, spacing: 12) {
            Text(note.title)
                .font(.largeTitle)
            Text(note.body)
            HStack(alignment: .top, spacing: 0) {
                Text("Liked")
                Toggle("", isOn: $liked)
            }
            Button(action: {  }) {
                Text("Share")
            }
                .buttonStyle(.plain)
        }
            .padding(16)
    }
}
