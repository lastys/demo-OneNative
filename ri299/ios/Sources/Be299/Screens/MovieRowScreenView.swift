import SwiftUI

struct MovieRowScreenView: View {
    var movie: Movie

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            Image(systemName: movie.score > 0.5 ? "star.fill" : "star")
            Text(movie.title)
            Spacer()
                .frame(maxWidth: .infinity)
            Text("\(Int(movie.score * 100))")
                .opacity(Double(movie.score))
        }
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
