import SwiftUI

struct SecondViewScreenView: View {
    var body: some View {
        List {
            Group {
                ForEach(movies, id: \.self) { movie in
                    MovieRowScreenView(movie: movie)
                }
            }
            .listRowInsets(EdgeInsets())
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
        }
        .listStyle(.plain)
    }
}
