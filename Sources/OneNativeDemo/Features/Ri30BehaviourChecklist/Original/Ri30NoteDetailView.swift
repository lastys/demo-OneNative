import SwiftUI

// ri-30: OneNative's notes sample (OneNative.Tests/Fixtures/Projects/Notes/Views/NoteDetailView.swift), the original Swift.
// Renamed for this app: NoteDetailView is Ri30NoteDetailView, Note is Ri30Note. Nothing else is changed.

struct Ri30NoteDetailView: View {
    let note: Ri30Note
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
