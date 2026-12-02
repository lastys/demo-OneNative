import Foundation

extension String {
    /// The string for the device language from the app's localization tables, or the key itself: what `NSLocalizedString` does.
    var localized: String { NSLocalizedString(self, comment: "") }
}
