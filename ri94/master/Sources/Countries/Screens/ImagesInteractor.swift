import Foundation
import UIKit

struct RealImagesInteractor {
    let webRepository: ImagesWebRepository

    // from RealImagesInteractor.load
    func load(image: LoadableSubject<UIImage>, url: URL?) {
        guard let url = url else {
            image.wrappedValue = Loadable.notRequested
            return
        }
        image.load {
                    webRepository.loadImage(url)
                }
    }
}

