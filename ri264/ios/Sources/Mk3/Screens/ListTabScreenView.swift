import SwiftUI

struct ListTabScreenView: View {
    @State private var showSheet = false

    var body: some View {
        let movies = [Movie(id: 1, title: "Alien"), Movie(id: 2, title: "Brazil")]
        VStack {
            NavigationStack {
                List {
                    Group {
                        VStack(alignment: .leading, spacing: 0) {
                            ForEach(movies, id: \.self) { movie in
                                MovieRowScreenView(movie: movie)
                            }
                            Divider()
                                .foregroundColor(Color(.separator))
                            Button(action: { showSheet = true }) {
                                Text("open sheet")
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                                .frame(maxWidth: .infinity)
                                .padding(.horizontal, 18)
                                .padding(.vertical, 14)
                                .buttonStyle(.plain)
                        }
                            .padding(.horizontal, 18)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color(.systemBackground))
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                    }
                    .listRowInsets(EdgeInsets())
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
                }
                .listStyle(.plain)
                    .navigationBarTitleDisplayMode(.large)
                    .navigationTitle("Films")
            }
        }
            .sheet(isPresented: $showSheet) {
                VStack(alignment: .leading, spacing: 0) {
                    SheetViewScreenView(movie: Movie(id: 9, title: "Sheet"))
                }
                    /* declined (no iOS form): .consumeWindowInsets(WindowInsets.statusBars) */
                .presentationDetents([.large])
            }
    }
}
