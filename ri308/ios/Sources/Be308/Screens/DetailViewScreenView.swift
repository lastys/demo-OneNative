import SwiftUI

struct DetailViewScreenView: View {
    var movie: Movie

    var body: some View {
        Text("detail \(movie.title)")
    }
}
