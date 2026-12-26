import SwiftUI

struct MoviesListScreenView: View {
    var movies: [Movie]

    var body: some View {
        ZStack(alignment: .top) {
            List {
                Group {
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
                            .padding(.horizontal, 18)
                            .padding(.vertical, 14)
                            .buttonStyle(.plain)
                    }
                }
                .listRowInsets(EdgeInsets())
            }
            .listStyle(.insetGrouped)
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}
