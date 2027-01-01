import SwiftUI

@main
struct PostsApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @State private var posts: [Post] = []
    var body: some View {
        List(posts, id: \.id) { post in Text(post.title) }
            .task { posts = (try? await PostsAPI().posts(page: 1)) ?? [] }
    }
}
