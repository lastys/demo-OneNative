import UIKit

/// ri-13: what Bark's two original files in `Original/` (MessageGroupHeaderView.swift, ShowLessAndClearView.swift, MIT, unchanged) use from the rest of Bark.
/// Written for the run as copies of Bark's own code (Common/BKColor.swift, Common/UIFont+Extension.swift, Common/String+Extension.swift, MIT), cut down to what the two files call.
/// The colours are Bark's colour sets (grey_lighten5, grey_darken2/3/4, light and dark) and the two icons are Bark's image sets, copied into Resources/Assets.xcassets.
/// `localized` returns Bark's English strings for the two keys the files read, as Bark's Localizable.xcstrings has them; SnapKit is the same package Bark uses.
class BKColor: NSObject {
    enum grey {
        public static let darken2 = UIColor(named: "grey_darken2")!
        public static let darken3 = UIColor(named: "grey_darken3")!
        public static let darken4 = UIColor(named: "grey_darken4")!
        public static let lighten5 = UIColor(named: "grey_lighten5")!
    }
}

extension UIFont {
    class func preferredFont(ofSize size: CGFloat, weight: Weight = .regular) -> UIFont {
        return UIFontMetrics.default.scaledFont(for: UIFont.systemFont(ofSize: size, weight: weight))
    }
}

extension String {
    /// Bark's English values (Localizable.xcstrings, "en") for the keys the header reads.
    private static let barkEnglish = ["showLess": "Show less", "clear": "Clear"]

    var localized: String {
        return String.barkEnglish[self] ?? NSLocalizedString(self, comment: "")
    }
}
