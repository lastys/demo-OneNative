import SwiftUI

struct MovieRowScreenView: View {
    var movie: Movie

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            Image(systemName: "star")
            Text(movie.title)
            Spacer()
                .frame(maxWidth: .infinity)
            Text("\(Int(movie.score * 100))")
        }
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
