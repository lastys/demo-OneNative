import UIKit

// Pictures the app draws in code (OneNative remaining-issues 258 translates these members; 319 shows them in a screen).
extension UIColor {
    class func image(color: UIColor, size: CGSize = CGSize(width: 1, height: 1)) -> UIImage {
        UIGraphicsBeginImageContext(size)
        let context = UIGraphicsGetCurrentContext()
        context?.setFillColor(color.cgColor)
        context?.fill(CGRect(origin: CGPoint.zero, size: size))
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return image!
    }

    var image: UIImage { return UIColor.image(color: self) }

    func circle(diameter: CGFloat) -> UIImage {
        return UIGraphicsImageRenderer(size: CGSize(width: diameter, height: diameter)).image { context in
            self.setFill()
            UIBezierPath(ovalIn: CGRect(x: 0, y: 0, width: diameter, height: diameter)).fill()
        }
    }

    class var brand: UIColor { return UIColor(red: 74/255, green: 174/255, blue: 169/255, alpha: 1.0) }
}
