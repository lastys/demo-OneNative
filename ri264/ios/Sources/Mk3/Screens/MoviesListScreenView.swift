import SwiftUI

struct MoviesListScreenView: View {
    var movies: [Movie]

    var body: some View {
        ZStack(alignment: .top) {
            List {
                Group {
                    VStack(alignment: .leading, spacing: 0) {
                        ForEach(movies, id: \.self) { movie in
                            NavigationLink(destination: {
                                MovieDetailScreenView(movie: movie)
                            }) {
                                HStack(alignment: .center, spacing: 0) {
                                    Text("page \(movie.title)")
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
                        .padding(.horizontal, 18)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                }
                .listRowInsets(EdgeInsets())
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
            }
            .listStyle(.plain)
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
}
