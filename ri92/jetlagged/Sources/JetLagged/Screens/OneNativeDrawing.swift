import SwiftUI

// Compose's drawing in Swift (OneNative, remaining-issues 92): `Modifier.drawBehind`, `drawWithCache`, `drawWithContent` and `Canvas`, over SwiftUI's Canvas.
// A drawing works in the device's pixels, as it does on Android (`2.dp.toPx()` is `scope.toPx(2)`), and may reach past the edges of its view.

struct Offset: Hashable {
    var x: CGFloat
    var y: CGFloat

    init(x: CGFloat, y: CGFloat) {
        self.x = x
        self.y = y
    }

    static let Zero = Offset(x: 0, y: 0)

    func getDistance() -> CGFloat { getDistanceSquared().squareRoot() }
    func getDistanceSquared() -> CGFloat { x * x + y * y }
    func copy(x: CGFloat? = nil, y: CGFloat? = nil) -> Offset { Offset(x: x ?? self.x, y: y ?? self.y) }

    static func + (a: Offset, b: Offset) -> Offset { Offset(x: a.x + b.x, y: a.y + b.y) }
    static func - (a: Offset, b: Offset) -> Offset { Offset(x: a.x - b.x, y: a.y - b.y) }
    static func * (a: Offset, k: CGFloat) -> Offset { Offset(x: a.x * k, y: a.y * k) }
    static func / (a: Offset, k: CGFloat) -> Offset { Offset(x: a.x / k, y: a.y / k) }
    static prefix func - (a: Offset) -> Offset { Offset(x: -a.x, y: -a.y) }

    fileprivate var point: CGPoint { CGPoint(x: x, y: y) }
}

func lerp(_ start: Offset, _ stop: Offset, _ fraction: CGFloat) -> Offset { Offset(x: lerp(start.x, stop.x, fraction), y: lerp(start.y, stop.y, fraction)) }

struct Size: Hashable {
    var width: CGFloat
    var height: CGFloat

    static let Zero = Size(width: 0, height: 0)

    var minDimension: CGFloat { min(abs(width), abs(height)) }
    var maxDimension: CGFloat { max(abs(width), abs(height)) }
    var center: Offset { Offset(x: width / 2, y: height / 2) }

    func copy(width: CGFloat? = nil, height: CGFloat? = nil) -> Size { Size(width: width ?? self.width, height: height ?? self.height) }
    func toRect() -> Rect { Rect(offset: .Zero, size: self) }
    func toSize() -> Size { self }

    static func * (a: Size, k: CGFloat) -> Size { Size(width: a.width * k, height: a.height * k) }
    static func / (a: Size, k: CGFloat) -> Size { Size(width: a.width / k, height: a.height / k) }
}

struct Rect: Hashable {
    var left: CGFloat
    var top: CGFloat
    var right: CGFloat
    var bottom: CGFloat

    init(left: CGFloat, top: CGFloat, right: CGFloat, bottom: CGFloat) {
        self.left = left
        self.top = top
        self.right = right
        self.bottom = bottom
    }

    init(offset: Offset, size: Size) { self.init(left: offset.x, top: offset.y, right: offset.x + size.width, bottom: offset.y + size.height) }
    init(topLeft: Offset, bottomRight: Offset) { self.init(left: topLeft.x, top: topLeft.y, right: bottomRight.x, bottom: bottomRight.y) }
    init(center: Offset, radius: CGFloat) { self.init(left: center.x - radius, top: center.y - radius, right: center.x + radius, bottom: center.y + radius) }

    static let Zero = Rect(left: 0, top: 0, right: 0, bottom: 0)

    var width: CGFloat { right - left }
    var height: CGFloat { bottom - top }
    var extent: Size { Size(width: width, height: height) }
    var center: Offset { Offset(x: (left + right) / 2, y: (top + bottom) / 2) }
    var topLeft: Offset { Offset(x: left, y: top) }
    var topRight: Offset { Offset(x: right, y: top) }
    var bottomLeft: Offset { Offset(x: left, y: bottom) }
    var bottomRight: Offset { Offset(x: right, y: bottom) }

    func inflate(delta: CGFloat) -> Rect { Rect(left: left - delta, top: top - delta, right: right + delta, bottom: bottom + delta) }
    func deflate(delta: CGFloat) -> Rect { inflate(delta: -delta) }
    func translate(offset: Offset) -> Rect { translate(translateX: offset.x, translateY: offset.y) }
    func translate(translateX: CGFloat, translateY: CGFloat) -> Rect { Rect(left: left + translateX, top: top + translateY, right: right + translateX, bottom: bottom + translateY) }
    func contains(offset: Offset) -> Bool { offset.x >= left && offset.x < right && offset.y >= top && offset.y < bottom }

    fileprivate var cg: CGRect { CGRect(x: min(left, right), y: min(top, bottom), width: abs(width), height: abs(height)) }
}

struct CornerRadius: Hashable {
    var x: CGFloat
    var y: CGFloat

    init(x: CGFloat, y: CGFloat? = nil) {
        self.x = x
        self.y = y ?? x
    }

    static let Zero = CornerRadius(x: 0)
}

struct RoundRect: Hashable {
    var rect: Rect
    var cornerRadius: CornerRadius

    init(rect: Rect, cornerRadius: CornerRadius) {
        self.rect = rect
        self.cornerRadius = cornerRadius
    }

    init(left: CGFloat, top: CGFloat, right: CGFloat, bottom: CGFloat, cornerRadius: CornerRadius) { self.init(rect: Rect(left: left, top: top, right: right, bottom: bottom), cornerRadius: cornerRadius) }
    init(rect: Rect, radiusX: CGFloat, radiusY: CGFloat) { self.init(rect: rect, cornerRadius: CornerRadius(x: radiusX, y: radiusY)) }

    fileprivate var cg: CGPath {
        let bounds = rect.cg
        // Core Graphics stops on a radius over half the side; Android makes it smaller
        return CGPath(roundedRect: bounds, cornerWidth: max(0, min(cornerRadius.x, bounds.width / 2)), cornerHeight: max(0, min(cornerRadius.y, bounds.height / 2)), transform: nil)
    }
}

/// Compose's `Path`: an object that is added to in place (SwiftUI's `Path` is a value).
final class DrawPath {
    fileprivate var cg = CGMutablePath()

    init() {}

    /// A line with nothing before it starts at the origin, as Android's does.
    private func started() -> CGMutablePath {
        if cg.isEmpty { cg.move(to: .zero) }
        return cg
    }

    private var current: CGPoint { cg.isEmpty ? .zero : cg.currentPoint }

    var isEmpty: Bool { cg.isEmpty }

    func moveTo(x: CGFloat, y: CGFloat) { cg.move(to: CGPoint(x: x, y: y)) }
    func lineTo(x: CGFloat, y: CGFloat) { started().addLine(to: CGPoint(x: x, y: y)) }
    func relativeMoveTo(dx: CGFloat, dy: CGFloat) { moveTo(x: current.x + dx, y: current.y + dy) }
    func relativeLineTo(dx: CGFloat, dy: CGFloat) { lineTo(x: current.x + dx, y: current.y + dy) }
    func quadraticTo(x1: CGFloat, y1: CGFloat, x2: CGFloat, y2: CGFloat) { started().addQuadCurve(to: CGPoint(x: x2, y: y2), control: CGPoint(x: x1, y: y1)) }
    func quadraticBezierTo(x1: CGFloat, y1: CGFloat, x2: CGFloat, y2: CGFloat) { quadraticTo(x1: x1, y1: y1, x2: x2, y2: y2) }

    func cubicTo(x1: CGFloat, y1: CGFloat, x2: CGFloat, y2: CGFloat, x3: CGFloat, y3: CGFloat) {
        started().addCurve(to: CGPoint(x: x3, y: y3), control1: CGPoint(x: x1, y: y1), control2: CGPoint(x: x2, y: y2))
    }

    /// Degrees from three o'clock, clockwise on the screen.
    func arcTo(rect: Rect, startAngleDegrees: CGFloat, sweepAngleDegrees: CGFloat, forceMoveTo: Bool) {
        let oval = rect.cg
        let start = startAngleDegrees * .pi / 180
        if forceMoveTo || cg.isEmpty { cg.move(to: CGPoint(x: oval.midX + cos(start) * oval.width / 2, y: oval.midY + sin(start) * oval.height / 2)) }
        let unit = CGAffineTransform(translationX: oval.midX, y: oval.midY).scaledBy(x: oval.width / 2, y: oval.height / 2)
        cg.addRelativeArc(center: .zero, radius: 1, startAngle: start, delta: sweepAngleDegrees * .pi / 180, transform: unit)
    }

    func addArc(oval: Rect, startAngleDegrees: CGFloat, sweepAngleDegrees: CGFloat) { arcTo(rect: oval, startAngleDegrees: startAngleDegrees, sweepAngleDegrees: sweepAngleDegrees, forceMoveTo: true) }
    func addRect(rect: Rect) { cg.addRect(rect.cg) }
    func addOval(oval: Rect) { cg.addEllipse(in: oval.cg) }
    func addRoundRect(roundRect: RoundRect) { cg.addPath(roundRect.cg) }
    func addPath(path: DrawPath, offset: Offset = .Zero) { cg.addPath(path.cg, transform: CGAffineTransform(translationX: offset.x, y: offset.y)) }

    func translate(offset: Offset) {
        let moved = CGMutablePath()
        moved.addPath(cg, transform: CGAffineTransform(translationX: offset.x, y: offset.y))
        cg = moved
    }

    func close() { if !cg.isEmpty { cg.closeSubpath() } }
    func reset() { cg = CGMutablePath() }

    func getBounds() -> Rect {
        let bounds = cg.isEmpty ? .zero : cg.boundingBox
        return Rect(left: bounds.minX, top: bounds.minY, right: bounds.maxX, bottom: bounds.maxY)
    }

    /// Kotlin's `apply`.
    func apply(_ block: (DrawPath) -> Void) -> DrawPath {
        block(self)
        return self
    }
}

enum StrokeCap {
    case Butt, Round, Square

    fileprivate var cg: CGLineCap { self == .Butt ? .butt : self == .Round ? .round : .square }
}

enum StrokeJoin {
    case Miter, Round, Bevel

    fileprivate var cg: CGLineJoin { self == .Miter ? .miter : self == .Round ? .round : .bevel }
}

struct PathEffect: Hashable {
    fileprivate var corner: CGFloat = 0
    fileprivate var intervals: [CGFloat] = []
    fileprivate var phase: CGFloat = 0

    /// Rounds the corners between straight lines.
    static func cornerPathEffect(radius: CGFloat) -> PathEffect { PathEffect(corner: radius) }
    static func dashPathEffect(intervals: [CGFloat], phase: CGFloat = 0) -> PathEffect { PathEffect(intervals: intervals, phase: phase) }
}

/// Compose's `Fill` and `Stroke(...)`.
struct DrawStyle {
    fileprivate var line: StrokeStyle?
    fileprivate var corner: CGFloat = 0

    static let fill = DrawStyle(line: nil)

    /// A width of 0 is a line one pixel wide.
    static func stroke(width: CGFloat = 0, miter: CGFloat = 4, cap: StrokeCap = .Butt, join: StrokeJoin = .Miter, pathEffect: PathEffect? = nil) -> DrawStyle {
        let dash = pathEffect.map { $0.intervals.contains { $0 > 0 } ? $0.intervals : [] } ?? []
        return DrawStyle(line: StrokeStyle(lineWidth: max(1, width), lineCap: cap.cg, lineJoin: join.cg, miterLimit: miter, dash: dash, dashPhase: pathEffect?.phase ?? 0), corner: pathEffect?.corner ?? 0)
    }
}

/// Compose's `Brush`: a colour or a gradient, in the coordinates of the drawing. An end that is not given is the edge of what the brush is given to.
struct Brush {
    fileprivate enum Kind {
        case solid
        case linear(Offset, Offset)
        case radial(Offset?, CGFloat)
        case sweep(Offset?)
    }

    fileprivate let kind: Kind
    fileprivate let stops: [(CGFloat, Color)]

    private static func even(_ colors: [Color]) -> [(CGFloat, Color)] { colors.enumerated().map { (colors.count < 2 ? 0 : CGFloat($0.offset) / CGFloat(colors.count - 1), $0.element) } }

    static func solid(_ color: Color) -> Brush { Brush(kind: .solid, stops: [(0, color)]) }
    static func linearGradient(colorStops: [(CGFloat, Color)], start: Offset = .Zero, end: Offset = Offset(x: .infinity, y: .infinity)) -> Brush { Brush(kind: .linear(start, end), stops: colorStops) }
    static func linearGradient(colors: [Color], start: Offset = .Zero, end: Offset = Offset(x: .infinity, y: .infinity)) -> Brush { linearGradient(colorStops: even(colors), start: start, end: end) }
    static func verticalGradient(colorStops: [(CGFloat, Color)], startY: CGFloat = 0, endY: CGFloat = .infinity) -> Brush { linearGradient(colorStops: colorStops, start: Offset(x: 0, y: startY), end: Offset(x: 0, y: endY)) }
    static func verticalGradient(colors: [Color], startY: CGFloat = 0, endY: CGFloat = .infinity) -> Brush { verticalGradient(colorStops: even(colors), startY: startY, endY: endY) }
    static func horizontalGradient(colorStops: [(CGFloat, Color)], startX: CGFloat = 0, endX: CGFloat = .infinity) -> Brush { linearGradient(colorStops: colorStops, start: Offset(x: startX, y: 0), end: Offset(x: endX, y: 0)) }
    static func horizontalGradient(colors: [Color], startX: CGFloat = 0, endX: CGFloat = .infinity) -> Brush { horizontalGradient(colorStops: even(colors), startX: startX, endX: endX) }
    static func radialGradient(colorStops: [(CGFloat, Color)], center: Offset? = nil, radius: CGFloat = .infinity) -> Brush { Brush(kind: .radial(center, radius), stops: colorStops) }
    static func radialGradient(colors: [Color], center: Offset? = nil, radius: CGFloat = .infinity) -> Brush { radialGradient(colorStops: even(colors), center: center, radius: radius) }
    static func sweepGradient(colorStops: [(CGFloat, Color)], center: Offset? = nil) -> Brush { Brush(kind: .sweep(center), stops: colorStops) }
    static func sweepGradient(colors: [Color], center: Offset? = nil) -> Brush { sweepGradient(colorStops: even(colors), center: center) }

    fileprivate func shading(_ size: Size) -> GraphicsContext.Shading {
        let gradient = Gradient(stops: stops.map { Gradient.Stop(color: $0.1, location: $0.0) })
        func inside(_ at: Offset) -> CGPoint { CGPoint(x: at.x == .infinity ? size.width : at.x, y: at.y == .infinity ? size.height : at.y) }
        switch kind {
        case .solid: return .color(stops[0].1)
        case let .linear(start, end): return .linearGradient(gradient, startPoint: inside(start), endPoint: inside(end))
        case let .radial(center, radius): return .radialGradient(gradient, center: inside(center ?? size.center), startRadius: 0, endRadius: radius == .infinity ? size.minDimension / 2 : radius)
        case let .sweep(center): return .conicGradient(gradient, center: inside(center ?? size.center), angle: .zero)
        }
    }
}

/// What a drawing draws on, and where: Compose's `DrawScope` (and `ContentDrawScope`).
final class DrawScope {
    fileprivate enum Part {
        case all, belowContent, aboveContent
    }

    /// The drawing in progress.
    fileprivate static var current: DrawScope?

    private(set) var canvasSize: Size
    /// The pixels of one point.
    let density: CGFloat
    private var context: GraphicsContext
    private let part: Part
    private var isPastContent = false

    fileprivate init(_ context: GraphicsContext, size: Size, density: CGFloat, part: Part) {
        self.context = context
        self.canvasSize = size
        self.density = density
        self.part = part
    }

    var center: Offset { canvasSize.center }

    func toPx(_ points: CGFloat) -> CGFloat { points * density }
    func roundToPx(_ points: CGFloat) -> Int { Int((points * density + 0.5).rounded(.down)) }
    func toDp(_ pixels: CGFloat) -> CGFloat { pixels / density }

    /// Where the view itself is drawn. What was drawn before is below it, what comes after above.
    func drawContent() { isPastContent = true }

    private func draw(_ alpha: CGFloat, _ work: (inout GraphicsContext) -> Void) {
        if part == .belowContent && isPastContent || part == .aboveContent && !isPastContent { return }
        var layer = context
        layer.opacity *= Double(alpha)
        work(&layer)
    }

    private func paint(_ path: CGPath, _ shading: GraphicsContext.Shading, _ style: DrawStyle, _ alpha: CGFloat) {
        draw(alpha) { layer in
            if let line = style.line {
                layer.stroke(Path(style.corner > 0 ? DrawScope.rounded(path, style.corner) : path), with: shading, style: line)
            } else {
                layer.fill(Path(path), with: shading)
            }
        }
    }

    private func box(_ topLeft: Offset, _ size: Size?) -> Rect {
        Rect(offset: topLeft, size: size ?? Size(width: canvasSize.width - topLeft.x, height: canvasSize.height - topLeft.y))
    }

    func drawLine(color: Color, start: Offset, end: Offset, strokeWidth: CGFloat = 0, cap: StrokeCap = .Butt, pathEffect: PathEffect? = nil, alpha: CGFloat = 1) {
        drawLine(brush: .solid(color), start: start, end: end, strokeWidth: strokeWidth, cap: cap, pathEffect: pathEffect, alpha: alpha)
    }

    func drawLine(brush: Brush, start: Offset, end: Offset, strokeWidth: CGFloat = 0, cap: StrokeCap = .Butt, pathEffect: PathEffect? = nil, alpha: CGFloat = 1) {
        let line = CGMutablePath()
        line.move(to: start.point)
        line.addLine(to: end.point)
        paint(line, brush.shading(canvasSize), .stroke(width: strokeWidth, cap: cap, pathEffect: pathEffect), alpha)
    }

    func drawRect(color: Color, topLeft: Offset = .Zero, size: Size? = nil, alpha: CGFloat = 1, style: DrawStyle = .fill) {
        drawRect(brush: .solid(color), topLeft: topLeft, size: size, alpha: alpha, style: style)
    }

    func drawRect(brush: Brush, topLeft: Offset = .Zero, size: Size? = nil, alpha: CGFloat = 1, style: DrawStyle = .fill) {
        let rect = box(topLeft, size)
        paint(CGPath(rect: rect.cg, transform: nil), brush.shading(rect.extent), style, alpha)
    }

    func drawRoundRect(color: Color, topLeft: Offset = .Zero, size: Size? = nil, cornerRadius: CornerRadius = .Zero, style: DrawStyle = .fill, alpha: CGFloat = 1) {
        drawRoundRect(brush: .solid(color), topLeft: topLeft, size: size, cornerRadius: cornerRadius, alpha: alpha, style: style)
    }

    func drawRoundRect(brush: Brush, topLeft: Offset = .Zero, size: Size? = nil, cornerRadius: CornerRadius = .Zero, alpha: CGFloat = 1, style: DrawStyle = .fill) {
        let rect = box(topLeft, size)
        paint(RoundRect(rect: rect, cornerRadius: cornerRadius).cg, brush.shading(rect.extent), style, alpha)
    }

    func drawCircle(color: Color, radius: CGFloat? = nil, center: Offset? = nil, alpha: CGFloat = 1, style: DrawStyle = .fill) {
        drawCircle(brush: .solid(color), radius: radius, center: center, alpha: alpha, style: style)
    }

    func drawCircle(brush: Brush, radius: CGFloat? = nil, center: Offset? = nil, alpha: CGFloat = 1, style: DrawStyle = .fill) {
        let circle = Rect(center: center ?? self.center, radius: radius ?? canvasSize.minDimension / 2)
        paint(CGPath(ellipseIn: circle.cg, transform: nil), brush.shading(canvasSize), style, alpha)
    }

    func drawOval(color: Color, topLeft: Offset = .Zero, size: Size? = nil, alpha: CGFloat = 1, style: DrawStyle = .fill) {
        drawOval(brush: .solid(color), topLeft: topLeft, size: size, alpha: alpha, style: style)
    }

    func drawOval(brush: Brush, topLeft: Offset = .Zero, size: Size? = nil, alpha: CGFloat = 1, style: DrawStyle = .fill) {
        let rect = box(topLeft, size)
        paint(CGPath(ellipseIn: rect.cg, transform: nil), brush.shading(rect.extent), style, alpha)
    }

    func drawArc(color: Color, startAngle: CGFloat, sweepAngle: CGFloat, useCenter: Bool, topLeft: Offset = .Zero, size: Size? = nil, alpha: CGFloat = 1, style: DrawStyle = .fill) {
        drawArc(brush: .solid(color), startAngle: startAngle, sweepAngle: sweepAngle, useCenter: useCenter, topLeft: topLeft, size: size, alpha: alpha, style: style)
    }

    func drawArc(brush: Brush, startAngle: CGFloat, sweepAngle: CGFloat, useCenter: Bool, topLeft: Offset = .Zero, size: Size? = nil, alpha: CGFloat = 1, style: DrawStyle = .fill) {
        let rect = box(topLeft, size)
        let arc = DrawPath()
        if useCenter { arc.moveTo(x: rect.center.x, y: rect.center.y) }
        arc.arcTo(rect: rect, startAngleDegrees: startAngle, sweepAngleDegrees: sweepAngle, forceMoveTo: !useCenter)
        if useCenter { arc.close() }
        paint(arc.cg, brush.shading(rect.extent), style, alpha)
    }

    func drawPath(path: DrawPath, color: Color, alpha: CGFloat = 1, style: DrawStyle = .fill) { paint(path.cg, .color(color), style, alpha) }
    func drawPath(path: DrawPath, brush: Brush, alpha: CGFloat = 1, style: DrawStyle = .fill) { paint(path.cg, brush.shading(canvasSize), style, alpha) }

    private func changed(_ change: () -> Void, _ block: () -> Void) {
        let (before, area) = (context, canvasSize)
        change()
        block()
        context = before
        canvasSize = area
    }

    func translate(left: CGFloat = 0, top: CGFloat = 0, _ block: () -> Void) { changed({ context.translateBy(x: left, y: top) }, block) }

    private func around(_ pivot: Offset?, _ change: () -> Void) {
        let at = pivot ?? center
        context.translateBy(x: at.x, y: at.y)
        change()
        context.translateBy(x: -at.x, y: -at.y)
    }

    func rotate(degrees: CGFloat, pivot: Offset? = nil, _ block: () -> Void) { changed({ around(pivot) { context.rotate(by: .degrees(Double(degrees))) } }, block) }
    func scale(scaleX: CGFloat, scaleY: CGFloat, pivot: Offset? = nil, _ block: () -> Void) { changed({ around(pivot) { context.scaleBy(x: scaleX, y: scaleY) } }, block) }
    func scale(scale: CGFloat, pivot: Offset? = nil, _ block: () -> Void) { self.scale(scaleX: scale, scaleY: scale, pivot: pivot, block) }

    func inset(left: CGFloat, top: CGFloat, right: CGFloat, bottom: CGFloat, _ block: () -> Void) {
        changed({
            context.translateBy(x: left, y: top)
            canvasSize = Size(width: canvasSize.width - left - right, height: canvasSize.height - top - bottom)
        }, block)
    }

    func inset(horizontal: CGFloat = 0, vertical: CGFloat = 0, _ block: () -> Void) { inset(left: horizontal, top: vertical, right: horizontal, bottom: vertical, block) }
    func inset(inset: CGFloat, _ block: () -> Void) { self.inset(left: inset, top: inset, right: inset, bottom: inset, block) }

    func clipRect(left: CGFloat = 0, top: CGFloat = 0, right: CGFloat? = nil, bottom: CGFloat? = nil, _ block: () -> Void) {
        let rect = Rect(left: left, top: top, right: right ?? canvasSize.width, bottom: bottom ?? canvasSize.height)
        changed({ context.clip(to: Path(rect.cg)) }, block)
    }

    func clipPath(path: DrawPath, _ block: () -> Void) { changed({ context.clip(to: Path(path.cg)) }, block) }

    /// Skia's corner effect: each corner between two lines becomes a curve that starts and ends at most `radius` from it.
    private static func rounded(_ path: CGPath, _ radius: CGFloat) -> CGPath {
        let result = CGMutablePath()
        var corners: [CGPoint] = []
        func finish(closed: Bool) {
            defer { corners = [] }
            if closed && corners.count > 1 && corners.first == corners.last { corners.removeLast() }
            guard corners.count > 1 else { return }
            func towards(_ from: CGPoint, _ to: CGPoint) -> CGPoint {
                let length = hypot(to.x - from.x, to.y - from.y)
                let part = length > 0 ? min(radius, length / 2) / length : 0
                return CGPoint(x: from.x + (to.x - from.x) * part, y: from.y + (to.y - from.y) * part)
            }
            let count = corners.count
            result.move(to: closed ? towards(corners[0], corners[1]) : corners[0])
            for index in 1..<(closed ? count + 1 : count - 1) {
                let (previous, corner, next) = (corners[index - 1], corners[index % count], corners[(index + 1) % count])
                result.addLine(to: towards(corner, previous))
                result.addQuadCurve(to: towards(corner, next), control: corner)
            }
            if closed { result.closeSubpath() } else { result.addLine(to: corners[count - 1]) }
        }
        path.applyWithBlock { element in
            let points = element.pointee.points
            switch element.pointee.type {
            case .moveToPoint:
                finish(closed: false)
                corners = [points[0]]
            case .addLineToPoint:
                corners.append(points[0])
            case .addQuadCurveToPoint:
                let from = corners.last ?? points[0]
                finish(closed: false)
                if result.isEmpty || result.currentPoint != from { result.move(to: from) }
                result.addQuadCurve(to: points[1], control: points[0])
                corners = [points[1]]
            case .addCurveToPoint:
                let from = corners.last ?? points[0]
                finish(closed: false)
                if result.isEmpty || result.currentPoint != from { result.move(to: from) }
                result.addCurve(to: points[2], control1: points[0], control2: points[1])
                corners = [points[2]]
            case .closeSubpath:
                let start = corners.first
                finish(closed: true)
                corners = start.map { [$0] } ?? []
            @unknown default:
                break
            }
        }
        finish(closed: false)
        return result
    }

    fileprivate func resolve(_ text: Text) -> GraphicsContext.ResolvedText { context.resolve(text) }

    func drawText(textLayoutResult: TextLayoutResult, color: Color? = nil, topLeft: Offset = .Zero, alpha: CGFloat = 1) {
        draw(alpha) { layer in
            layer.translateBy(x: topLeft.x, y: topLeft.y)
            layer.scaleBy(x: density, y: density)
            layer.draw(layer.resolve(textLayoutResult.text.foregroundColor(color ?? textLayoutResult.color)), at: .zero, anchor: .topLeading)
        }
    }

    func drawText(textMeasurer: TextMeasurer, text: String, topLeft: Offset = .Zero, style: MaterialTextStyle = MaterialTextStyle(fontSize: 14)) {
        drawText(textLayoutResult: textMeasurer.measure(text: text, style: style), topLeft: topLeft)
    }

    func drawText(textMeasurer: TextMeasurer, text: AnnotatedString, topLeft: Offset = .Zero, style: MaterialTextStyle = MaterialTextStyle(fontSize: 14)) {
        drawText(textLayoutResult: textMeasurer.measure(text: text, style: style), topLeft: topLeft)
    }}

/// What a `drawWithCache` block makes: the drawing itself.
struct DrawResult {
    fileprivate let draw: (DrawScope) -> Void
}

/// Compose's `CacheDrawScope`. (The block runs again with each drawing here, so what it makes is not kept between two.)
final class CacheDrawScope {
    let canvasSize: Size
    let density: CGFloat

    fileprivate init(size: Size, density: CGFloat) {
        self.canvasSize = size
        self.density = density
    }

    func toPx(_ points: CGFloat) -> CGFloat { points * density }
    func roundToPx(_ points: CGFloat) -> Int { Int((points * density + 0.5).rounded(.down)) }
    func toDp(_ pixels: CGFloat) -> CGFloat { pixels / density }

    func onDrawBehind(_ block: @escaping (DrawScope) -> Void) -> DrawResult { DrawResult(draw: block) }
    func onDrawWithContent(_ block: @escaping (DrawScope) -> Void) -> DrawResult { DrawResult(draw: block) }
}

/// A view that is only a drawing: Compose's `Canvas`.
struct DrawingView: View {
    /// How far past its edges a drawing may reach, in points. (Compose sets no end to it.)
    private static let reach: CGFloat = 64

    fileprivate var part = DrawScope.Part.all
    let draw: (DrawScope) -> Void
    @Environment(\.displayScale) private var displayScale

    init(_ draw: @escaping (DrawScope) -> Void) { self.draw = draw }

    fileprivate init(_ part: DrawScope.Part, _ draw: @escaping (DrawScope) -> Void) {
        self.part = part
        self.draw = draw
    }

    var body: some View {
        let (reach, density) = (DrawingView.reach, displayScale)
        SwiftUI.Canvas { context, whole in
            var pixels = context
            pixels.translateBy(x: reach, y: reach)
            pixels.scaleBy(x: 1 / density, y: 1 / density)
            let size = Size(width: (whole.width - 2 * reach) * density, height: (whole.height - 2 * reach) * density)
            guard size.width > 0, size.height > 0 else { return }
            let scope = DrawScope(pixels, size: size, density: density, part: part)
            DrawScope.current = scope
            defer { DrawScope.current = nil }
            draw(scope)
        }
        .padding(-DrawingView.reach)
        .allowsHitTesting(false)
    }
}

extension Brush {
    static func verticalGradient(_ colors: [Color]) -> Brush { verticalGradient(colors: colors) }
    static func horizontalGradient(_ colors: [Color]) -> Brush { horizontalGradient(colors: colors) }
    static func linearGradient(_ colors: [Color]) -> Brush { linearGradient(colors: colors) }
}

extension View {
    /// Compose's `Modifier.background(brush, shape)`.
    func background(_ brush: Brush) -> some View { drawBehind { $0.drawRect(brush: brush) } }
    func background<S: Shape>(_ brush: Brush, _ shape: S) -> some View { background(DrawingView { $0.drawRect(brush: brush) }.clipShape(shape)) }

    func drawBehind(_ draw: @escaping (DrawScope) -> Void) -> some View { background(DrawingView(draw)) }

    func drawWithContent(_ draw: @escaping (DrawScope) -> Void) -> some View {
        background(DrawingView(.belowContent, draw)).overlay(DrawingView(.aboveContent, draw))
    }

    /// `drawWithCache` whose block ends in `onDrawBehind`.
    func drawWithCache(_ build: @escaping (CacheDrawScope) -> DrawResult) -> some View {
        drawBehind { scope in build(CacheDrawScope(size: scope.canvasSize, density: scope.density)).draw(scope) }
    }

    /// `drawWithCache` whose block ends in `onDrawWithContent`.
    func drawContentWithCache(_ build: @escaping (CacheDrawScope) -> DrawResult) -> some View {
        drawWithContent { scope in build(CacheDrawScope(size: scope.canvasSize, density: scope.density)).draw(scope) }
    }
}

/// A text that was measured: its size is in pixels.
struct TextLayoutResult {
    let extent: Size
    fileprivate let text: Text
    fileprivate let color: Color
}

/// Compose's `rememberTextMeasurer()`: measures a text on lines of its own. It works inside a drawing.
struct TextMeasurer {
    func measure(text: String, style: MaterialTextStyle = MaterialTextStyle(fontSize: 14)) -> TextLayoutResult {
        let written = Text(text).font(.system(size: style.fontSize, weight: style.fontWeight))
        let color = style.color ?? .black
        guard let scope = DrawScope.current else { return TextLayoutResult(extent: .Zero, text: written, color: color) }
        let points = scope.resolve(written).measure(in: CGSize(width: CGFloat.infinity, height: .infinity))
        return TextLayoutResult(extent: Size(width: (points.width * scope.density).rounded(.up), height: (points.height * scope.density).rounded(.up)), text: written, color: color)
    }
}

extension TextMeasurer {
    /// The text of an `AnnotatedString`, without the looks of its spans.
    func measure(text: AnnotatedString, style: MaterialTextStyle = MaterialTextStyle(fontSize: 14)) -> TextLayoutResult { measure(text: text.text, style: style) }
}
