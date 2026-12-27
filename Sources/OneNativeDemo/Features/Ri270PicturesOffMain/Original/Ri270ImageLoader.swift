import Combine
import UIKit

/// ri-270: MovieSwiftUI's `ImageLoader`, cut down: what the service does runs in the background, and `receive(on: DispatchQueue.main)`
/// brings the picture to the main thread before it is stored.
class Ri270ImageLoader: ObservableObject {
    let url: URL
    @Published var image: UIImage? = nil
    var cancellable: AnyCancellable?

    init(url: URL) {
        self.url = url
    }

    func load() {
        guard image == nil else { return }
        cancellable = Ri270ImageService.shared.fetchImage(url: url)
            .receive(on: DispatchQueue.main)
            .assign(to: \Ri270ImageLoader.image, on: self)
    }
}
