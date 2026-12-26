import SwiftUI

struct PlainViewScreenView: View {
    @State private var more = false

    var body: some View {
        List {
            Group {
                ZStack(alignment: .topLeading) {
                    Text("static")
                }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                ForEach(movies, id: \.self) { movie in
                    ZStack(alignment: .topLeading) {
                        MovieRowScreenView(movie: movie)
                    }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                if more {
                    ZStack(alignment: .topLeading) {
                        Text("more shown")
                    }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 14)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                Button(action: { more = true }) {
                    Text("show more")
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 18)
                    .padding(.vertical, 14)
                    .buttonStyle(.plain)
                ZStack(alignment: .topLeading) {
                    Text("no line")
                }
                    .padding(.horizontal, 18)
                    .padding(.vertical, 14)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .listRowInsets(EdgeInsets())
            .listRowBackground(Color.clear)
        }
        .listStyle(.plain)
    }
}
