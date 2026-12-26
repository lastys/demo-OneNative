import SwiftUI

struct SheetViewScreenView: View {
    var movie: Movie

    var body: some View {
        NavigationStack {
            VStack(alignment: .center, spacing: 0) {
                Text("in sheet")
                MovieRowScreenView(movie: movie)
            }
        }
    }
}
