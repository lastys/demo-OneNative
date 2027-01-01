@testable import Shelf

enum BookFactory {
    static func make(_ title: String) -> Book {
        Book(title: title, pages: 100)
    }
}
