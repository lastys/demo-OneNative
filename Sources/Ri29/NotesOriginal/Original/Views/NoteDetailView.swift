import SwiftUI

struct NoteDetailView: View {
    let note: Note
    @State private var liked = false

    var body: some View {
        VStack(spacing: 12) {
            Text(note.title).font(.largeTitle)
            Text(note.body)
            Toggle("Liked", isOn: $liked)
            Button("Share") { }
        }
        .padding()
    }
}
