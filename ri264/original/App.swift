import SwiftUI
struct Movie: Identifiable, Hashable { let id: Int; let title: String }
struct MovieDetail: View {
    let movie: Movie
    var body: some View { VStack { Text("detail \(movie.title)"); NavigationLink(destination: CastView(name: movie.title)) { Text("cast") } }.navigationTitle("Film") }
}
struct CastView: View { let name: String; var body: some View { Text("cast of \(name)") } }
struct MovieRow: View {
    let movie: Movie
    var body: some View { NavigationLink(destination: MovieDetail(movie: movie)) { HStack { Text("film \(movie.title)"); Spacer() } } }
}
struct MoviesList: View {
    let movies: [Movie]
    var body: some View { List { ForEach(movies) { movie in NavigationLink(destination: MovieDetail(movie: movie)) { Text("page \(movie.title)") } } } }
}
struct ListTab: View {
    @State private var showSheet = false
    let movies = [Movie(id: 1, title: "Alien"), Movie(id: 2, title: "Brazil")]
    var body: some View {
        NavigationStack {
            List { ForEach(movies) { movie in MovieRow(movie: movie) }; Button("open sheet") { showSheet = true } }
                .navigationTitle("Films")
        }
        .sheet(isPresented: $showSheet) { SheetView(movie: Movie(id: 9, title: "Sheet")) }
    }
}
struct SheetView: View { let movie: Movie; var body: some View { NavigationView { VStack { Text("in sheet"); MovieRow(movie: movie) } } } }
struct PagesTab: View {
    let first = [Movie(id: 3, title: "Casablanca")]
    let second = [Movie(id: 4, title: "Dune")]
    var body: some View {
        NavigationView {
            TabView { MoviesList(movies: first).tag(0); MoviesList(movies: second).tag(1) }
                .tabViewStyle(.page(indexDisplayMode: .never)).navigationTitle("Pages")
        }
    }
}
struct AloneTab: View { var body: some View { VStack { Text("alone"); NavigationLink(destination: CastView(name: "nobody")) { Text("go alone") } } } }
struct HomeView: View {
    var body: some View {
        TabView {
            ListTab().tabItem { Label("List", systemImage: "list.bullet") }
            PagesTab().tabItem { Label("Pages", systemImage: "book") }
            AloneTab().tabItem { Label("Alone", systemImage: "star") }
        }
    }
}
@main struct DemoApp: App { var body: some Scene { WindowGroup { HomeView() } } }
