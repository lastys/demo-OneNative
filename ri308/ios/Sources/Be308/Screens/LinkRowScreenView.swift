import SwiftUI

struct LinkRowScreenView: View {
    var movie: Movie

    var body: some View {
        NavigationLink(destination: {
            DetailViewScreenView(movie: movie)
                .navigationBarTitleDisplayMode(.inline)
        }) {
            Text("open \(movie.title)")
        }
            .padding(0)
            .buttonStyle(.plain)
    }
}
