import SwiftUI

struct PostsView: View {
    @State private var viewModel = PostsViewModel()
    @Environment(Session.self) private var session
    @AppStorage("sort") private var sort = "date"
    @State private var selected: Post?
    @State private var showFilter = false

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("posts_title")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Menu {
                            Picker("Sort", selection: $sort) {
                                Text("Date").tag("date")
                                Text("Title").tag("title")
                            }
                            Button("Log out", role: .destructive) {
                                session.logout()
                            }
                        } label: {
                            Image(systemName: "ellipsis.circle")
                        }
                    }
                }
                .navigationDestination(for: Post.self) { post in
                    PostDetail(post: post)
                }
                .sheet(item: $selected) { post in
                    PostDetail(post: post)
                        .presentationDetents([.medium, .large])
                }
                .alert("Error", isPresented: $viewModel.showError) {
                    Button("Retry") {
                        viewModel.reload()
                    }
                    Button("Cancel", role: .cancel) {}
                } message: {
                    Text("Could not load")
                }
        }
        .task {
            await viewModel.load()
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView()
        case .loaded(let posts):
            List {
                ForEach(posts) { post in
                    NavigationLink(value: post) {
                        PostRow(post: post)
                    }
                    .swipeActions {
                        Button {
                            selected = post
                        } label: {
                            Label("Peek", systemImage: "eye")
                        }
                        .tint(.blue)
                    }
                }
            }
            .refreshable {
                await viewModel.load()
            }
        case .failed(let message):
            ContentUnavailableView("Oops", systemImage: "wifi.slash", description: Text(message))
        }
    }
}

struct PostRow: View {
    let post: Post

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(post.title)
                .font(.headline)
                .lineLimit(2)
            Text(post.createdAt.formatted(date: .abbreviated, time: .omitted))
                .font(.caption)
                .foregroundStyle(.secondary)
            if let tags = post.tags, !tags.isEmpty {
                Text(tags.joined(separator: ", "))
            }
            Text("\(post.tags?.count ?? 0) tags")
        }
    }
}

struct PostDetail: View {
    let post: Post
    @Environment(\.dismiss) private var dismiss
    @Environment(\.colorScheme) private var colorScheme
    @State private var draft = PostDraft()

    var body: some View {
        Form {
            Section("Edit") {
                TextField("Title", text: $draft.title)
                Toggle("Public", isOn: $draft.isPublic)
                Stepper("Copies: \(draft.copies)", value: $draft.copies, in: 1...10)
            }
            Button("Close") {
                dismiss()
            }
            .disabled(draft.title.isEmpty)
        }
        .onChange(of: draft.title) { old, new in
            print(old, new)
        }
        .navigationBarBackButtonHidden(colorScheme == .dark)
    }
}

struct PostDraft {
    var title = ""
    var isPublic = false
    var copies = 1
}
