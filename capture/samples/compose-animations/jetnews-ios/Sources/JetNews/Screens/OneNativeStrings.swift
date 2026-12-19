import Foundation

/// Reads the app's String Catalog (Localizable.xcstrings, generated from res/values*/strings.xml). The default language is `en`.
enum OneNativeStrings {
    static func string(_ key: String) -> String {
        NSLocalizedString(key, comment: "")
    }

    /// A string with `%1$@` / `%ld` placeholders (converted from `%1$s` / `%d`), filled in with the arguments.
    static func format(_ key: String, _ args: CVarArg...) -> String {
        String(format: string(key), locale: Locale.current, arguments: args)
    }

    /// A `<plurals>` entry: the catalog's plural variation for the language and the count (CLDR quantities), with the count as `%lld`.
    static func plural(_ key: String, count: Int) -> String {
        String.localizedStringWithFormat(string(key), count)
    }
}
