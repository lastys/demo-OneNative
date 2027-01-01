import SwiftUI

// Material 3's theme in Swift: the baseline light scheme, type scale and shapes (OneNative, remaining-issues 53).

/// A colour that follows the system appearance: the light hex in light mode, the dark one in dark mode.
private func materialAdaptiveColor(light: UInt32, dark: UInt32) -> Color {
    Color(uiColor: UIColor { traits in
        let hex = traits.userInterfaceStyle == .dark ? dark : light
        return UIColor(red: CGFloat((hex >> 16) & 0xFF) / 255, green: CGFloat((hex >> 8) & 0xFF) / 255, blue: CGFloat(hex & 0xFF) / 255, alpha: 1)
    })
}

private func materialColor(_ hex: UInt32) -> Color {
    Color(red: Double((hex >> 16) & 0xFF) / 255, green: Double((hex >> 8) & 0xFF) / 255, blue: Double(hex & 0xFF) / 255)
}

enum FontStyle: Hashable {
    case Normal
    case Italic
}

struct TextDecoration: Hashable {
    let underline: Bool
    let lineThrough: Bool
    static let None = TextDecoration(underline: false, lineThrough: false)
    static let Underline = TextDecoration(underline: true, lineThrough: false)
    static let LineThrough = TextDecoration(underline: false, lineThrough: true)
}

struct FontFamily: Hashable {
    let isMonospace: Bool
    static let Default = FontFamily(isMonospace: false)
    static let SansSerif = FontFamily(isMonospace: false)
    static let Serif = FontFamily(isMonospace: false)
    static let Cursive = FontFamily(isMonospace: false)
    static let Monospace = FontFamily(isMonospace: true)
}

/// What a span changes about the text it covers; nil is "as the text is".
struct SpanStyle: Hashable {
    var color: Color? = nil
    var fontSize: CGFloat? = nil
    var fontWeight: Font.Weight? = nil
    var fontStyle: FontStyle? = nil
    var fontFamily: FontFamily? = nil
    var textDecoration: TextDecoration? = nil
    var background: Color? = nil
}

/// Compose's `TextIndent(firstLine, restLine)`.
struct TextIndent: Hashable {
    var firstLine: CGFloat = 0
    var restLine: CGFloat = 0
}

/// Compose's `ParagraphStyle`: what a paragraph adds beside its text style (the indent here; alignment and line height are carried by the text style).
struct ParagraphStyle: Hashable {
    var textIndent: TextIndent? = nil
    var lineHeight: CGFloat? = nil
}

struct MaterialColorScheme {
    let primary = materialAdaptiveColor(light: 0xFFCB66, dark: 0xB40000)
    let onPrimary = materialColor(0xFFFFFF)
    let primaryContainer = materialColor(0xEADDFF)
    let onPrimaryContainer = materialColor(0x21005D)
    let inversePrimary = materialColor(0xD0BCFF)
    let secondary = materialAdaptiveColor(light: 0xACD6B8, dark: 0x537C5E)
    let onSecondary = materialColor(0xFFFFFF)
    let secondaryContainer = materialAdaptiveColor(light: 0xFFCB66, dark: 0xB40000)
    let onSecondaryContainer = materialColor(0x1D192B)
    let tertiary = materialAdaptiveColor(light: 0xF3A397, dark: 0x8F554C)
    let onTertiary = materialColor(0xFFFFFF)
    let tertiaryContainer = materialColor(0xFFD8E4)
    let onTertiaryContainer = materialColor(0x31111D)
    let error = materialColor(0xB3261E)
    let onError = materialColor(0xFFFFFF)
    let background = materialColor(0xFEF7FF)
    let onBackground = materialColor(0x1D1B20)
    let surface = materialAdaptiveColor(light: 0xFFFFFF, dark: 0x000000)
    let onSurface = materialColor(0x1D1B20)
    let surfaceVariant = materialColor(0xE7E0EC)
    let onSurfaceVariant = materialColor(0x49454F)
    let surfaceContainerLowest = materialColor(0xFFFFFF)
    let surfaceContainerLow = materialColor(0xF7F2FA)
    let surfaceContainer = materialColor(0xF3EDF7)
    let surfaceContainerHigh = materialColor(0xECE6F0)
    let surfaceContainerHighest = materialColor(0xE6E0E9)
    let outline = materialColor(0x79747E)
    let outlineVariant = materialColor(0xCAC4D0)
}

/// A Material text style: a font, and the colour, slant, decoration, family and background a `copy(...)` gave it.
struct MaterialTextStyle {
    var fontSize: CGFloat = 14
    var fontWeight: Font.Weight = .regular
    var color: Color? = nil
    var fontStyle: FontStyle? = nil
    var textDecoration: TextDecoration? = nil
    var letterSpacing: CGFloat? = nil
    var fontFamily: FontFamily? = nil
    var background: Color? = nil
    var lineHeight: CGFloat? = nil

    func copy(color: Color? = nil, fontWeight: Font.Weight? = nil, fontSize: CGFloat? = nil, fontStyle: FontStyle? = nil, textDecoration: TextDecoration? = nil, fontFamily: FontFamily? = nil, background: Color? = nil, lineHeight: CGFloat? = nil, letterSpacing: CGFloat? = nil) -> MaterialTextStyle {
        MaterialTextStyle(fontSize: fontSize ?? self.fontSize, fontWeight: fontWeight ?? self.fontWeight, color: color ?? self.color, fontStyle: fontStyle ?? self.fontStyle,
                          textDecoration: textDecoration ?? self.textDecoration, letterSpacing: letterSpacing ?? self.letterSpacing, fontFamily: fontFamily ?? self.fontFamily, background: background ?? self.background, lineHeight: lineHeight ?? self.lineHeight)
    }

    /// What the style adds to the text it covers, as a span.
    func toSpanStyle() -> SpanStyle {
        SpanStyle(color: color, fontSize: fontSize, fontWeight: fontWeight, fontStyle: fontStyle, fontFamily: fontFamily, textDecoration: textDecoration, background: background)
    }

    func merge(_ other: ParagraphStyle) -> MaterialTextStyle { copy(lineHeight: other.lineHeight) }
    func merge(_ other: Any? = nil) -> MaterialTextStyle { self }
}

typealias Typography = MaterialTypography
typealias TextStyle = MaterialTextStyle

struct MaterialTypography {
    let displayLarge = MaterialTextStyle(fontSize: 57)
    let displayMedium = MaterialTextStyle(fontSize: 45)
    let displaySmall = MaterialTextStyle(fontSize: 36)
    let headlineLarge = MaterialTextStyle(fontSize: 32)
    let headlineMedium = MaterialTextStyle(fontSize: 28)
    let headlineSmall = MaterialTextStyle(fontSize: 24)
    let titleLarge = MaterialTextStyle(fontSize: 22)
    let titleMedium = MaterialTextStyle(fontSize: 16, fontWeight: .medium)
    let titleSmall = MaterialTextStyle(fontSize: 14, fontWeight: .medium)
    let bodyLarge = MaterialTextStyle(fontSize: 16)
    let bodyMedium = MaterialTextStyle(fontSize: 14)
    let bodySmall = MaterialTextStyle(fontSize: 12)
    let labelLarge = MaterialTextStyle(fontSize: 14, fontWeight: .medium)
    let labelMedium = MaterialTextStyle(fontSize: 12, fontWeight: .medium)
    let labelSmall = MaterialTextStyle(fontSize: 11, fontWeight: .medium)
}

struct MaterialShapes {
    let extraSmall = RoundedRectangle(cornerRadius: 4)
    let small = RoundedRectangle(cornerRadius: 8)
    let medium = RoundedRectangle(cornerRadius: 12)
    let large = RoundedRectangle(cornerRadius: 16)
    let extraLarge = RoundedRectangle(cornerRadius: 28)
}

/// Compose's `RoundedCornerShape(radius)`.
func RoundedCornerShape(_ radius: CGFloat) -> RoundedRectangle { RoundedRectangle(cornerRadius: radius) }

/// Compose's `CircleShape`.
let CircleShape = Circle()

enum MaterialTheme {
    static let colorScheme = MaterialColorScheme()
    static let typography = MaterialTypography()
    static let shapes = MaterialShapes()
}

extension View {
    /// `.font(MaterialTheme.typography.bodyLarge)`: the size and weight, and the colour when the style has one.
    func font(_ style: MaterialTextStyle) -> some View {
        self.font(Font.system(size: style.fontSize, weight: style.fontWeight)).tracking(style.letterSpacing ?? 0).foregroundColor(style.color)
    }

    /// Compose's `background(color)` and `background(color, shape)`.
    func background(color: Color) -> some View {
        self.background(color)
    }

    func background<S: Shape>(color: Color, shape: S) -> some View {
        self.background(color).clipShape(shape)
    }
}

extension Color {
    /// Compose's `color.copy(alpha = a)`.
    func copy(alpha: Double) -> Color { self.opacity(alpha) }
}

struct IconButtonColors {
    var containerColor: Color
    var contentColor: Color
}

enum IconButtonDefaults {
    static func filledIconButtonColors(containerColor: Color = MaterialTheme.colorScheme.primary, contentColor: Color = MaterialTheme.colorScheme.onPrimary) -> IconButtonColors {
        IconButtonColors(containerColor: containerColor, contentColor: contentColor)
    }
}

/// A round button with a filled container (Material's `FilledIconButton`).
struct FilledIconButton<Content: View>: View {
    let onClick: () -> Void
    var colors: IconButtonColors = IconButtonDefaults.filledIconButtonColors()
    let content: Content

    init(onClick: @escaping () -> Void, colors: IconButtonColors = IconButtonDefaults.filledIconButtonColors(), @ViewBuilder content: () -> Content) {
        self.onClick = onClick
        self.colors = colors
        self.content = content()
    }

    var body: some View {
        Button(action: onClick) {
            content.foregroundColor(colors.contentColor).frame(width: 40, height: 40)
        }
        .background(colors.containerColor)
        .clipShape(Circle())
    }
}
