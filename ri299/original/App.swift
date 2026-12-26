import SwiftUI

struct Movie: Identifiable, Hashable { let id: Int; let title: String; let score: Double }

let movies = [Movie(id: 1, title: "Alien", score: 0.9), Movie(id: 2, title: "Brazil", score: 0.4)]

struct MovieRow: View {
    let movie: Movie
    var body: some View {
        HStack {
            Image(systemName: movie.score > 0.5 ? "star.fill" : "star")
            Text(movie.title)
            Spacer()
            Text("\(Int(movie.score * 100))").opacity(movie.score)
        }
    }
}

struct TitleRow: View { let title: String; var body: some View { Text(title) } }

struct ButtonRow: View { let title: String; let action: () -> Void; var body: some View { Button(title) { action() } } }

struct LinkRow: View {
    let movie: Movie
    var body: some View { NavigationLink(destination: DetailView(movie: movie)) { TitleRow(title: "open \(movie.title)") } }
}

struct DetailView: View { let movie: Movie; var body: some View { Text("detail \(movie.title)") } }

struct FadeRow: View {
    let level: Double
    let size: CGFloat
    var angle: Double = 0
    var body: some View { Text("fade").opacity(level).scaleEffect(size).rotationEffect(.degrees(angle)) }
}

struct HomeView: View {
    @State private var count = 0
    @State private var level: Double = 0.5
    var body: some View {
        NavigationView {
            List {
                Section("Plain") {
                    Text("a text")
                    TitleRow(title: "a view")
                    Button("a button") { count += 1 }
                    ButtonRow(title: "a button view") { count += 1 }
                    NavigationLink("a link", destination: DetailView(movie: movies[0]))
                    NavigationLink(destination: DetailView(movie: movies[1])) { MovieRow(movie: movies[1]) }
                    LinkRow(movie: movies[0])
                }
                Section("Movies") {
                    ForEach(movies) { movie in MovieRow(movie: movie) }
                    if count > 0 { TitleRow(title: "count \(count)") }
                }
                Section("Fade") {
                    FadeRow(level: level, size: 1, angle: 0)
                    Text("own padding").padding()
                    TitleRow(title: "padded view").padding()
                    TitleRow(title: "no inset").listRowInsets(EdgeInsets())
                    Text("level").opacity(level)
                }
            }
            .navigationTitle("Rows")
        }
    }
}

struct SecondView: View { var body: some View { List(movies) { movie in MovieRow(movie: movie) } } }
struct PlainView: View { var body: some View { List(movies) { movie in MovieRow(movie: movie) }.listStyle(.plain) } }
struct FormView: View { @State private var on = true; var body: some View { Form { Toggle("on", isOn: $on); SwitchRow(on: $on); TitleRow(title: "form view") } } }
struct SwitchRow: View { @Binding var on: Bool; var body: some View { Toggle("a switch view", isOn: $on) } }

@main struct TheApp: App {
    var body: some Scene { WindowGroup { TabView {
        HomeView().tabItem { Label("Home", systemImage: "house") }
        SecondView().tabItem { Label("Second", systemImage: "list.bullet") }
        PlainView().tabItem { Label("Plain", systemImage: "star") }
        FormView().tabItem { Label("Form", systemImage: "gear") }
    } } }
}
