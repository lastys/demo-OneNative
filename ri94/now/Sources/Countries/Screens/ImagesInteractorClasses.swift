import Foundation
import UIKit

protocol ImagesInteractor {
    func load(_ image: LoadableSubject<UIImage>, _ url: URL?)
}

