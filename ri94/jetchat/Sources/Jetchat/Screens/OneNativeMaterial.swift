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
    let primary = materialAdaptiveColor(light: 0x1546F6, dark: 0xB8C3FF)
    let onPrimary = materialAdaptiveColor(light: 0x001E92, dark: 0x001E92)
    let primaryContainer = materialAdaptiveColor(light: 0xDDE1FF, dark: 0x002ECC)
    let onPrimaryContainer = materialAdaptiveColor(light: 0x000F5E, dark: 0xDDE1FF)
    let inversePrimary = materialAdaptiveColor(light: 0xB8C3FF, dark: 0x1546F6)
    let secondary = materialAdaptiveColor(light: 0x3648EA, dark: 0xBBC2FF)
    let onSecondary = materialAdaptiveColor(light: 0x000BA6, dark: 0x000BA6)
    let secondaryContainer = materialAdaptiveColor(light: 0xDEE0FF, dark: 0x1026D3)
    let onSecondaryContainer = materialAdaptiveColor(light: 0x00036B, dark: 0xDEE0FF)
    let tertiary = materialAdaptiveColor(light: 0x7A5900, dark: 0xFABD1B)
    let onTertiary = materialAdaptiveColor(light: 0x402D00, dark: 0x402D00)
    let tertiaryContainer = materialAdaptiveColor(light: 0xFFDE9C, dark: 0x5C4200)
    let onTertiaryContainer = materialAdaptiveColor(light: 0x261900, dark: 0xFFDE9C)
    let error = materialAdaptiveColor(light: 0xBA1B1B, dark: 0xFFB4A9)
    let onError = materialAdaptiveColor(light: 0x680003, dark: 0x680003)
    let background = materialAdaptiveColor(light: 0xFBFDFD, dark: 0x191C1D)
    let onBackground = materialAdaptiveColor(light: 0x191C1D, dark: 0xE0E3E3)
    let surface = materialAdaptiveColor(light: 0xFBFDFD, dark: 0x191C1D)
    let onSurface = materialAdaptiveColor(light: 0x191C1D, dark: 0xC4C7C7)
    let surfaceVariant = materialAdaptiveColor(light: 0xE2E1EC, dark: 0x45464F)
    let onSurfaceVariant = materialAdaptiveColor(light: 0x45464F, dark: 0xC6C5D0)
    let surfaceContainerLowest = materialColor(0xFFFFFF)
    let surfaceContainerLow = materialColor(0xF7F2FA)
    let surfaceContainer = materialAdaptiveColor(light: 0xEAE9FC, dark: 0xEAE9FC)
    let surfaceContainerHigh = materialColor(0xECE6F0)
    let surfaceContainerHighest = materialColor(0xE6E0E9)
    let outline = materialAdaptiveColor(light: 0x767680, dark: 0x90909A)
    let outlineVariant = materialColor(0xCAC4D0)
            let errorContainer = materialAdaptiveColor(light: 0xFFDAD4, dark: 0x930006)
            let inverseOnSurface = materialAdaptiveColor(light: 0xEFF1F1, dark: 0x2D3132)
            let inverseSurface = materialAdaptiveColor(light: 0x2D3132, dark: 0xE0E3E3)
            let onErrorContainer = materialAdaptiveColor(light: 0x410001, dark: 0xFFDAD4)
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
