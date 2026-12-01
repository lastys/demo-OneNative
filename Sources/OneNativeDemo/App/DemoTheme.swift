import SwiftUI
import UIKit

/// The launcher's look (design/prototype.html): warm paper, ink, a rust accent for iOS → Android and teal for Android → iOS, in light and dark.
enum DemoColor {
    static let paper = dynamic(0xF7F4EF, 0x17140F)
    static let surface = dynamic(0xFFFFFF, 0x221E19)
    static let sunken = dynamic(0xEFEAE2, 0x2B2620)
    static let ink = dynamic(0x1E1A16, 0xF2EDE6)
    static let inkSoft = dynamic(0x6A625A, 0xB9B0A5)
    static let inkFaint = dynamic(0xA39A90, 0x7E766C)
    static let hairline = dynamic(0xE3DCD2, 0x39322B)
    static let accent = dynamic(0xA8431F, 0xE07A55)
    static let accentSoft = dynamic(0xF3E1D8, 0x3B2419)
    static let teal = dynamic(0x1F6F6B, 0x6CC2BC)
    static let tealSoft = dynamic(0xDCEDEB, 0x173230)
    static let pass = dynamic(0x2E7D4F, 0x7BCB98)
    static let passSoft = dynamic(0xDFF1E6, 0x19301F)
    static let wait = dynamic(0x9A6A00, 0xE2B24D)
    static let waitSoft = dynamic(0xFBEFD2, 0x33290F)
    static let fail = dynamic(0xB3261E, 0xF2A49C)
    static let failSoft = dynamic(0xF9DEDC, 0x3A1D1A)

    private static func dynamic(_ light: UInt32, _ dark: UInt32) -> Color {
        Color(UIColor { $0.userInterfaceStyle == .dark ? rgb(dark) : rgb(light) })
    }

    private static func rgb(_ hex: UInt32) -> UIColor {
        UIColor(red: CGFloat((hex >> 16) & 0xFF) / 255, green: CGFloat((hex >> 8) & 0xFF) / 255, blue: CGFloat(hex & 0xFF) / 255, alpha: 1)
    }
}

/// The OneNative mark: two phones that overlap; the shared part, what OneNative converts, is the accent colour. Drawn in a 64 x 64 box, scaled to `size`.
struct OneNativeMark: View {
    var size: CGFloat = 32
    var onDark = false

    var body: some View {
        Canvas { context, canvas in
            let s = canvas.width / 64
            let left = Path(roundedRect: CGRect(x: 12 * s, y: 11 * s, width: 25 * s, height: 40 * s), cornerRadius: 7 * s)
            let right = Path(roundedRect: CGRect(x: 27 * s, y: 15 * s, width: 25 * s, height: 40 * s), cornerRadius: 7 * s)
            var overlap = Path()
            overlap.move(to: CGPoint(x: 27 * s, y: 22 * s))
            overlap.addArc(center: CGPoint(x: 34 * s, y: 22 * s), radius: 7 * s, startAngle: .degrees(180), endAngle: .degrees(270), clockwise: false)
            overlap.addLine(to: CGPoint(x: 37 * s, y: 15 * s))
            overlap.addLine(to: CGPoint(x: 37 * s, y: 44 * s))
            overlap.addArc(center: CGPoint(x: 30 * s, y: 44 * s), radius: 7 * s, startAngle: .degrees(0), endAngle: .degrees(90), clockwise: false)
            overlap.addLine(to: CGPoint(x: 27 * s, y: 51 * s))
            overlap.closeSubpath()
            context.fill(overlap, with: .color(DemoColor.accent))
            context.stroke(left, with: .color(onDark ? DemoColor.paper : DemoColor.ink), lineWidth: 4 * s)
            context.stroke(right, with: .color(DemoColor.teal), lineWidth: 4 * s)
        }
        .frame(width: size, height: size)
        .accessibilityHidden(true)
    }
}

/// Which way a feature converts, and whether a device run has passed (Feature+RunInfo.swift).
struct DirectionBadge: View {
    let direction: Feature.Direction

    var body: some View {
        let (text, fore, back): (String, Color, Color) = switch direction {
        case .iosToAndroid: ("iOS → Android", DemoColor.accent, DemoColor.accentSoft)
        case .androidToIos: ("Android → iOS", DemoColor.teal, DemoColor.tealSoft)
        case .both: ("Both ways", DemoColor.inkSoft, DemoColor.sunken)
        }
        Text(text)
            .font(.caption.weight(.semibold))
            .foregroundStyle(fore)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(back, in: Capsule())
    }
}

struct StatusPill: View {
    let status: Feature.LiveStatus

    var body: some View {
        let (text, fore, back): (String, Color, Color) = switch status {
        case .passed: ("Passed", DemoColor.pass, DemoColor.passSoft)
        case .failed: ("Failed", DemoColor.fail, DemoColor.failSoft)
        case .inProgress(let marked, let steps): ("\(marked) of \(steps)", DemoColor.wait, DemoColor.waitSoft)
        case .waiting: ("Waiting", DemoColor.wait, DemoColor.waitSoft)
        }
        Text(text)
            .font(.caption.weight(.semibold))
            .foregroundStyle(fore)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(back, in: Capsule())
    }
}

struct FeatureIdTag: View {
    let id: String

    var body: some View {
        Text(id)
            .font(.caption.monospaced().weight(.semibold))
            .foregroundStyle(DemoColor.ink)
            .padding(.horizontal, 7)
            .padding(.vertical, 3)
            .background(DemoColor.sunken, in: RoundedRectangle(cornerRadius: 6))
    }
}

/// A rounded white card with a hairline border.
struct DemoCard<Content: View>: View {
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 0, content: content)
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(DemoColor.surface, in: RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(DemoColor.hairline))
    }
}
