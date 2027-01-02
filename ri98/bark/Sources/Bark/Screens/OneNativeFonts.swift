import UIKit

extension UIFont {
    /// This font in bold.
    func bold() -> UIFont { adding(.traitBold) }

    /// This font in italics.
    func italic() -> UIFont { adding(.traitItalic) }

    private func adding(_ trait: UIFontDescriptor.SymbolicTraits) -> UIFont {
        guard let descriptor = fontDescriptor.withSymbolicTraits(fontDescriptor.symbolicTraits.union(trait)) else { return self }
        return UIFont(descriptor: descriptor, size: pointSize)
    }
}
