import SwiftUI

struct CardViewScreenView: View {
    var body: some View {
        List {
            Group {
                ForEach(movies, id: \.self) { movie in
                    ZStack(alignment: .topLeading) {
                        MovieRowScreenView(movie: movie)
                    }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .listRowInsets(EdgeInsets())
        }
        .listStyle(.insetGrouped)
    }
}
