import SwiftUI

/// ri-270: a page of 24 large pictures, like a movie's page in MovieSwiftUI, loaded at once. The counter at the top counts ten times a second
/// on the main thread: it stops while the main thread is busy, for example decoding pictures.
struct Ri270PostersView: View {
    @State private var ticks = 0

    var body: some View {
        VStack {
            Text("Ticks: \(ticks)")
                .font(.headline)
                .task {
                    while true {
                        do {
                            try await Task.sleep(nanoseconds: 100_000_000)
                        } catch {
                            return
                        }
                        ticks += 1
                    }
                }
            ScrollView {
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]) {
                    ForEach(1..<25) { index in
                        Ri270PosterCell(loader: Ri270ImageLoaderCache.shared.loaderFor(url: URL(string: "https://picsum.photos/id/\(index + 10)/1600/2400")!))
                    }
                }
            }
        }
        .navigationTitle("Posters")
    }
}

struct Ri270PosterCell: View {
    @ObservedObject var loader: Ri270ImageLoader

    var body: some View {
        ZStack {
            Rectangle()
                .fill(Color.gray.opacity(0.3))
            if let image = loader.image {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            }
        }
        .frame(height: 150)
        .clipped()
        .onAppear {
            loader.load()
        }
    }
}
