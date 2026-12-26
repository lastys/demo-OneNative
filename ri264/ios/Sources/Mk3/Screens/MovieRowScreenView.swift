import SwiftUI

struct MovieRowScreenView: View {
    var movie: Movie

    var body: some View {
        NavigationLink(destination: {
            MovieDetailScreenView(movie: movie)
        }) {
            HStack(alignment: .center, spacing: 0) {
                Text("film \(movie.title)")
                Spacer()
                    .frame(maxWidth: .infinity)
            }
                .frame(maxWidth: .infinity, alignment: .leading)
        }
            .padding(0)
            .buttonStyle(.plain)
    }
}
