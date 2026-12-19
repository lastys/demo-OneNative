import SwiftUI

// ri-30: OneNative's notes sample (OneNative.Tests/Fixtures/Projects/Notes/ContentView.swift), the original Swift.
// Renamed for this app, whose type names are shared by every feature: ContentView is Ri30NotesView, Note is Ri30Note,
// NoteDetailView is Ri30NoteDetailView. NotesApp (the @main App) is left out: the feature's entry is the app's root.
// Nothing else is changed.

struct Ri30Note: Identifiable {
    let id = UUID()
    var title: String
    var body: String
}

struct Ri30NotesView: View {
    @State private var notes = [Ri30Note(title: "Hello", body: "First note")]
    @State private var showAdd = false

    var body: some View {
        NavigationStack {
            List(notes) { note in
                NavigationLink(destination: Ri30NoteDetailView(note: note)) {
                    VStack(alignment: .leading) {
                        Text(note.title).font(.headline)
                        Text(note.body).foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Notes")
            .toolbar {
                Button("Add") { showAdd = true }
            }
            .sheet(isPresented: $showAdd) {
                Text("New note")
            }
        }
    }
}
