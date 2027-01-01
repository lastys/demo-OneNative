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
    let primary = materialAdaptiveColor(light: 0x321E00, dark: 0xFFFAF7)
    let onPrimary = materialAdaptiveColor(light: 0xFFFFFF, dark: 0x000000)
    let primaryContainer = materialAdaptiveColor(light: 0x5D3C00, dark: 0xF9C172)
    let onPrimaryContainer = materialAdaptiveColor(light: 0xFFFFFF, dark: 0x000000)
    let inversePrimary = materialAdaptiveColor(light: 0xFFE9CF, dark: 0x3C2500)
    let secondary = materialAdaptiveColor(light: 0x2E1F09, dark: 0xFFFAF7)
    let onSecondary = materialAdaptiveColor(light: 0xFFFFFF, dark: 0x000000)
    let secondaryContainer = materialAdaptiveColor(light: 0x524027, dark: 0xE2C6A5)
    let onSecondaryContainer = materialAdaptiveColor(light: 0xFFFFFF, dark: 0x000000)
    let tertiary = materialAdaptiveColor(light: 0x172608, dark: 0xF3FFE2)
    let onTertiary = materialAdaptiveColor(light: 0xFFFFFF, dark: 0x000000)
    let tertiaryContainer = materialAdaptiveColor(light: 0x364826, dark: 0xBCD2A5)
    let onTertiaryContainer = materialAdaptiveColor(light: 0xFFFFFF, dark: 0x000000)
    let error = materialAdaptiveColor(light: 0x4E0002, dark: 0xFFF9F9)
    let onError = materialAdaptiveColor(light: 0xFFFFFF, dark: 0x000000)
    let background = materialAdaptiveColor(light: 0xFFF8F4, dark: 0x18120B)
    let onBackground = materialAdaptiveColor(light: 0x201B13, dark: 0xEDE0D4)
    let surface = materialAdaptiveColor(light: 0xFFF8F4, dark: 0x18120B)
    let onSurface = materialAdaptiveColor(light: 0x000000, dark: 0xFFFFFF)
    let surfaceVariant = materialAdaptiveColor(light: 0xF0E0CF, dark: 0x4F4539)
    let onSurfaceVariant = materialAdaptiveColor(light: 0x2B2318, dark: 0xFFFAF7)
    let surfaceContainerLowest = materialAdaptiveColor(light: 0xFFFFFF, dark: 0x120D07)
    let surfaceContainerLow = materialAdaptiveColor(light: 0xFFF1E5, dark: 0x201B13)
    let surfaceContainer = materialAdaptiveColor(light: 0xF9ECDF, dark: 0x251F17)
    let surfaceContainerHigh = materialAdaptiveColor(light: 0xF3E6DA, dark: 0x2F2921)
    let surfaceContainerHighest = materialAdaptiveColor(light: 0xEDE0D4, dark: 0x3B342B)
    let outline = materialAdaptiveColor(light: 0x4B4135, dark: 0xD7C8B8)
    let outlineVariant = materialAdaptiveColor(light: 0x4B4135, dark: 0xD7C8B8)
            let errorContainer = materialAdaptiveColor(light: 0x8C0009, dark: 0xFFBAB1)
            let inverseOnSurface = materialAdaptiveColor(light: 0xFFFFFF, dark: 0x000000)
            let inverseSurface = materialAdaptiveColor(light: 0x362F27, dark: 0xEDE0D4)
            let onErrorContainer = materialAdaptiveColor(light: 0xFFFFFF, dark: 0x000000)
            let scrim = materialAdaptiveColor(light: 0x000000, dark: 0x000000)
            let surfaceBright = materialAdaptiveColor(light: 0xFFF8F4, dark: 0x3F3830)
            let surfaceDim = materialAdaptiveColor(light: 0xE4D8CC, dark: 0x18120B)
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
