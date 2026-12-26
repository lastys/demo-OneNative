import SwiftUI

struct MovieDetailScreenView: View {
    @State private var navigationPath = NavigationPath()
    @SceneStorage("MovieDetailScreen.navigationPath") private var navigationPathData: Data?
    var movie: Movie

    var body: some View {
        NavigationStack(path: $navigationPath) {
            VStack(alignment: .center, spacing: 0) {
                Text("detail \(movie.title)")
                Button(action: { navigationPath.append(MovieDetailScreenRoute.castView) }) {
                    Text("cast")
                }
                    .padding(0)
                    .buttonStyle(.plain)
            }
                .navigationBarTitleDisplayMode(.inline)
                .navigationTitle("Film")
            .navigationDestination(for: MovieDetailScreenRoute.self) { route in
                switch route {
                case .castView:
                    CastViewScreenView(name: movie.title)
                        .navigationBarTitleDisplayMode(.inline)
                }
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

enum MovieDetailScreenRoute: Hashable, Codable {
    case castView
}
