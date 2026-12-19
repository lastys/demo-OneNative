import SwiftUI

struct Note: Identifiable {
    let id = UUID()
    var title: String
    var body: String
}

struct ContentView: View {
    @State private var notes = [Note(title: "Hello", body: "First note")]
    @State private var showAdd = false

    var body: some View {
        NavigationStack {
            List(notes) { note in
                NavigationLink(destination: NoteDetailView(note: note)) {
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
