import Foundation
import RxCocoa

extension HomeViewModel {
    struct Input {
        let exampleType: Driver<ExampleType>
        let testExample: Driver<ExampleType>
    }

    struct Output {
        // declined (no iOS form): `String`
        // let title: Driver<String>
        // declined (no iOS form): `String`
        // let exampleText: Driver<String>
        // declined (no iOS form): `String`
        // let showSnackbar: Driver<String>
    }

    enum ExampleType: Int {
        case get = 0
        case post = 1
        case json = 2
    }

    enum ExampleParams {
        // declined (no iOS form): `title`
        // static let title = "title"
        static let body = "body"
        static let group = "example"
        static let ttl = 600
    }
}

