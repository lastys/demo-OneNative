import SwiftUI

struct LinkRowScreenView: View {
    var movie: Movie

    var body: some View {
        NavigationLink(destination: {
            DetailViewScreenView(movie: movie)
                .navigationBarTitleDisplayMode(.inline)
        }) {
            TitleRowScreenView(title: "open \(movie.title)")
        }
            .padding(0)
            .buttonStyle(.plain)
    }
}
