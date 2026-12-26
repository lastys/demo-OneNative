import SwiftUI

struct LinksViewScreenView: View {
    @State private var navigationPath = NavigationPath()
    @State private var selectedMovie: Movie? = nil

    var body: some View {
        let _ = selectedMovie   // the screen it opens reads it: SwiftUI passes on only what the body reads
        let films: [Movie] = [Movie(id: 1, title: "Alien", score: 0.9), Movie(id: 2, title: "Brazil", score: 0.4), Movie(id: 3, title: "Casablanca", score: 0.8)]
        NavigationStack(path: $navigationPath) {
            List {
                Group {
                    ForEach(films, id: \.self) { movie in
                        Button(action: { selectedMovie = movie; navigationPath.append(LinksViewScreenRoute.detailView) }) {
                            HStack(alignment: .center, spacing: 0) {
                                ZStack(alignment: .leading) {
                                    MovieRowScreenView(movie: movie)
                                }
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                Image(systemName: "chevron.right")
                                    .frame(width: 16, height: 16)
                            }
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                            .frame(maxWidth: .infinity)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .buttonStyle(.plain)
                    }
                }
                .listRowInsets(EdgeInsets())
            }
            .listStyle(.insetGrouped)
                .navigationBarTitleDisplayMode(.large)
                .navigationTitle("Links")
            .navigationDestination(for: LinksViewScreenRoute.self) { route in
                switch route {
                case .detailView:
                    DetailViewScreenView(movie: selectedMovie!)
                        .navigationBarTitleDisplayMode(.inline)
                }
            }
        }
    }
}

enum LinksViewScreenRoute: Hashable {
    case detailView
}
