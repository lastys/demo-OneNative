import SwiftUI

struct MoviesListScreenView: View {
    var movies: [Movie]

    var body: some View {
        ZStack(alignment: .top) {
            List {
                Section {
                    ForEach(movies, id: \.self) { movie in
                        NavigationLink(destination: {
                            MovieDetailScreenView(movie: movie)
                        }) {
                            HStack(alignment: .center, spacing: 0) {
                                Text("page \(movie.title)")
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                            .frame(maxWidth: .infinity)
                            .buttonStyle(.plain)
                    }
                }
            }
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}
