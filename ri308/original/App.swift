import SwiftUI

struct Movie: Identifiable, Hashable { let id: Int; let title: String; let score: Double }

let movies = [Movie(id: 1, title: "Alien", score: 0.9), Movie(id: 2, title: "Brazil", score: 0.4), Movie(id: 3, title: "Casablanca", score: 0.8)]

struct MovieRow: View {
    let movie: Movie
    var body: some View { HStack { Image(systemName: "star"); Text(movie.title); Spacer(); Text("\(Int(movie.score * 100))") } }
}

struct DetailView: View { let movie: Movie; var body: some View { Text("detail \(movie.title)") } }

struct LinkRow: View {
    let movie: Movie
    var body: some View { NavigationLink(destination: DetailView(movie: movie)) { Text("open \(movie.title)") } }
}

struct SwitchRow: View { @Binding var on: Bool; var body: some View { Toggle("a switch view", isOn: $on) } }

struct CardView: View { var body: some View { List(movies) { movie in MovieRow(movie: movie) } } }

struct LinksView: View {
    let films: [Movie] = [Movie(id: 1, title: "Alien", score: 0.9), Movie(id: 2, title: "Brazil", score: 0.4), Movie(id: 3, title: "Casablanca", score: 0.8)]
    var body: some View {
        NavigationView {
            List(films) { movie in NavigationLink(destination: DetailView(movie: movie)) { MovieRow(movie: movie) } }
                .navigationTitle("Links")
        }
    }
}

struct PlainView: View {
    @State private var more = false
    var body: some View {
        List {
            Text("static")
            ForEach(movies) { movie in MovieRow(movie: movie) }
            if more { Text("more shown") }
            Button("show more") { more = true }
            Text("no line").listRowSeparator(.hidden)
        }
        .listStyle(.plain)
    }
}

struct ControlsView: View {
    @State private var on = true
    @State private var count = 0
    var body: some View {
        NavigationView {
            VStack {
                Button("blue button") { count += 1 }
                Button("plain button") { count += 1 }.buttonStyle(.plain)
                Button("red button") { count += 1 }.foregroundColor(.red)
                Toggle("wide switch", isOn: $on)
                HStack { Toggle("in a row", isOn: $on); Text("after") }
                Text("count \(count) \(on ? "is on" : "is off")")
                List {
                    SwitchRow(on: $on)
                    LinkRow(movie: movies[0])
                    HStack { Button("one") { count += 10 }; Button("two") { count += 100 } }.buttonStyle(.borderless)
                }
            }
            .navigationTitle("Controls")
        }
    }
}

@main struct TheApp: App {
    var body: some Scene { WindowGroup { TabView {
        ControlsView().tabItem { Label("Controls", systemImage: "gear") }
        CardView().tabItem { Label("Card", systemImage: "list.bullet") }
        PlainView().tabItem { Label("Plain", systemImage: "star") }
        LinksView().tabItem { Label("Links", systemImage: "house") }
    } } }
}
