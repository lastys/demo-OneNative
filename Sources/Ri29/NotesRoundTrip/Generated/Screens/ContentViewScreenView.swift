import SwiftUI

struct ContentViewScreenView: View {
    @State private var navigationPath = NavigationPath()
    @SceneStorage("ContentViewScreen.navigationPath") private var navigationPathData: Data?
    @State private var notes = [Note(title: "Hello", body: "First note")]
    @State private var showAdd = false
    @State private var selectedNote: Note? = nil

    var body: some View {
        NavigationStack(path: $navigationPath) {
            ZStack(alignment: .topLeading) {
                List {
                    Group {
                        ForEach(notes, id: \.self) { note in
                            Button(action: { navigationPath.append(ContentViewScreenRoute.noteDetailView) }) {
                                HStack(alignment: .center, spacing: 0) {
                                    VStack(alignment: .leading, spacing: 0) {
                                        Text(note.title)
                                            .font(.headline)
                                        Text(note.body)
                                            .foregroundColor(Color.secondary)
                                    }
                                        .frame(maxWidth: .infinity)
                                    Image(systemName: "chevron.right")
                                        .frame(width: 16, height: 16)
                                }
                                    .frame(maxWidth: .infinity)
                            }
                                .frame(maxWidth: .infinity)
                                .padding(.horizontal, 18)
                                .padding(.vertical, 14)
                                .buttonStyle(.plain)
                        }
                    }
                    .listRowInsets(EdgeInsets())
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                }
                .listStyle(.plain)
            }
                .navigationBarTitleDisplayMode(.large)
                .navigationTitle("Notes")
                .toolbar(content: { ToolbarItem(placement: .topBarTrailing) { Button(action: { showAdd = true }) {
    Text("Add")
}
    .buttonStyle(.plain)
 } })
                .sheet(isPresented: $showAdd) {
                    Text("New note")
                    .presentationDetents([.medium, .large])
                }
        }
        .navigationDestination(for: ContentViewScreenRoute.self) { route in
            switch route {
            case .noteDetailView:
                NoteDetailViewScreenView(note: selectedNote!)
                    .navigationBarHidden(true)
            }
        }
        .onAppear {
            if navigationPath.isEmpty, let saved = navigationPathData, let representation = try? JSONDecoder().decode(NavigationPath.CodableRepresentation.self, from: saved) { navigationPath = NavigationPath(representation) }
        }
        .onChange(of: navigationPath) { _, newValue in
            navigationPathData = newValue.codable.flatMap { try? JSONEncoder().encode($0) }
        }
    }
}

enum ContentViewScreenRoute: Hashable, Codable {
    case noteDetailView
}
