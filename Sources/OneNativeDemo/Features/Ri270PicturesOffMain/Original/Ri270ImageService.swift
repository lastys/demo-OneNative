import Combine
import UIKit

/// ri-270: MovieSwiftUI's `ImageService`, cut down: a picture is fetched with `dataTaskPublisher` and decoded in its `tryMap`,
/// on URLSession's background queue. A failure gives no picture.
class Ri270ImageService {
    static let shared = Ri270ImageService()

    func fetchImage(url: URL) -> AnyPublisher<UIImage?, Never> {
        return URLSession.shared.dataTaskPublisher(for: url)
            .tryMap { (data, response) -> UIImage? in
                return UIImage(data: data)
        }.catch { error in
            return Just(nil)
        }
        .eraseToAnyPublisher()
    }
}
