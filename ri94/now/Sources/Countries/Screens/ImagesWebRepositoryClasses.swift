import Foundation
import UIKit

protocol ImagesWebRepository {
    func loadImage(_ url: URL) -> UIImage
}

