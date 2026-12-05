import Foundation

enum WatchNotificationCategory {
    static let markdown = "myNotificationCategory"
}

enum MarkdownText {

    // from MarkdownText.attributed
    static func attributed(source: String) -> NSAttributedString {
        return MarkdownParser(configuration: configuration).parse(source)
    }

    // from MarkdownText.plain
    static func plain(source: String) -> String {
        return attributed(source: source).string
    }

    // from MarkdownText.swiftUIAttributed
    static func swiftUIAttributed(source: String) -> Any? {
        fatalError("Port from Swift: swiftUIAttributed")
    }

    // from MarkdownText.swiftUIAttributed
    static func swiftUIAttributed(from: NSAttributedString) -> Any? {
        fatalError("Port from Swift: swiftUIAttributed")
    }

    // from MarkdownText.configuration
    // ONENATIVE-REVIEW (confidence: low): not translated — its Kotlin getter is a TODO. Original Kotlin:
    // val configuration: MarkdownParser.Configuration
    //             get() = TODO(
    static var configuration: MarkdownParser.Configuration {
        fatalError("Port from Swift: configuration")
    }
}

