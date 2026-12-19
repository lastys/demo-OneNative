import UIKit

final class BadgeView: UIView {
    private var touchPoint = CGPoint(x: 50, y: 40)

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        touchPoint = touch.location(in: self)
        setNeedsDisplay()
    }

    override func draw(_ rect: CGRect) {
        UIColor.red.setFill()
        UIBezierPath(rect: CGRect(x: 20, y: 20, width: 100, height: 60)).fill()
        UIColor.green.setFill()
        UIBezierPath(rect: CGRect(x: 0, y: bounds.height - 10, width: bounds.width, height: 10)).fill()
        UIColor.blue.setFill()
        UIBezierPath(ovalIn: CGRect(x: touchPoint.x - 10, y: touchPoint.y - 10, width: 20, height: 20)).fill()
        ("Hi" as NSString).draw(at: CGPoint(x: 140, y: 20), withAttributes: [.font: UIFont.systemFont(ofSize: 40), .foregroundColor: UIColor.black])
    }
}
