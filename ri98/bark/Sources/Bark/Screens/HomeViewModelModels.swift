import Foundation
import RxCocoa

extension HomeViewModel {
    struct Input {
        let exampleType: Driver<ExampleType>
        let testExample: Driver<ExampleType>
    }

    struct Output {
        let title: Driver<String>
        let exampleText: Driver<String>
        let showSnackbar: Driver<String>
    }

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

