import Foundation

extension HomeViewModel {
    enum ExampleType: Int {
        case get = 0
        case post = 1
        case json = 2
    }

    enum ExampleParams {
        static let title = "title"
        static let body = "body"
        static let group = "example"
        static let ttl = 600
    }
}

