import Foundation

extension String {
    /// The string for the device language from the app's localization tables, or the key itself: what `NSLocalizedString` does.
    var localized: String { NSLocalizedString(self, comment: "") }

    /// `"key".localized(n)` and `"key".localized(with: n)`: the string for the key as a format of the arguments.
    func localized(_ arguments: CVarArg...) -> String { String(format: NSLocalizedString(self, comment: ""), arguments: arguments) }
    func localized(with argument: CVarArg) -> String { String(format: NSLocalizedString(self, comment: ""), argument) }
}
