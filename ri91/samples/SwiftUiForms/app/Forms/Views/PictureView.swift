import SwiftUI

struct PictureView: View {
    let url = URL(string: "https://example.com/a.png")!

    var body: some View {
        VStack {
            AsyncImage(url: url) { phase in
                switch phase {
                case .success(let image):
                    image.resizable()
                case .failure:
                    Image(systemName: "xmark")
                default:
                    ProgressView()
                }
            }
            ShareLink(item: url)
        }
    }
}
