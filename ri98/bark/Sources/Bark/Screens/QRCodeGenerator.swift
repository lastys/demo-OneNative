import Foundation
import UIKit
import CoreImage.CIFilterBuiltins

enum QRCodeGenerator {

    // from QRCodeGenerator.image
    static func image(`for`: String, size: CGFloat) -> UIImage? {
        let string = `for`
        if (!(!string.isEmpty)) {
            return nil
        }
        let filter = CIFilter.qrCodeGenerator()
        filter.message = Data(string.utf8)
        filter.correctionLevel = "M"
        let outputImage = filter.outputImage
        guard let outputImage else {
            return nil
        }
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: size, height: size))
        return renderer.image() { context in
                        context.cgContext.interpolationQuality = CGInterpolationQuality.none
                        UIImage(ciImage: outputImage).draw(in: CGRect(x: 0, y: 0, width: size, height: size))
                    }
    }
}

