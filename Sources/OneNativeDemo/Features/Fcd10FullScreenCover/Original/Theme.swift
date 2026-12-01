import SwiftUI

/// Shared design tokens for the "warm editorial" bookstore reskin.
/// Mirrors the palette and type pairing from the OneNative design canvas
/// (Fraunces serif display + Public Sans body, terracotta accent on cream paper).
extension Color {
    static let paper = Color("Paper")
    static let surfaceCard = Color("Surface")
    static let surfaceSunken = Color("SurfaceSunken")
    static let hairline = Color("Hairline")
    static let inkPrimary = Color("InkPrimary")
    static let inkSoft = Color("InkSoft")
    static let inkFaint = Color("InkFaint")
    static let accentSoft = Color("AccentSoft")
    static let successGreen = Color("SuccessGreen")
    static let dangerRed = Color("DangerRed")
}

extension Font {
    /// The display face (Fraunces, approximated with the system serif design)
    /// used for headings, hero names, and step titles.
    static func display(_ size: CGFloat, weight: Font.Weight = .semibold) -> Font {
        .system(size: size, weight: weight, design: .serif)
    }
}

/// A filled, rounded, drop-shadowed call-to-action matching `.btn-filled`.
struct FilledButtonStyle: ButtonStyle {
    var tint: Color = .accentColor

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .semibold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 15)
            .background(tint, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .shadow(color: tint.opacity(configuration.isPressed ? 0.12 : 0.26), radius: 14, y: 8)
            .opacity(configuration.isPressed ? 0.9 : 1)
    }
}

/// The small circular "x" affordance (`.close-circle`) every demo root screen
/// uses to dismiss back to Home when it was presented full-screen.
struct CloseButton: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Button {
            dismiss()
        } label: {
            Image(systemName: "xmark")
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(Color.inkSoft)
                .frame(width: 30, height: 30)
                .background(Color.surfaceSunken, in: Circle())
        }
        .accessibilityLabel("Close")
    }
}

extension View {
    /// Adds the standard top-trailing dismiss button used on every screen
    /// that's presented via `.fullScreenCover`.
    func withCloseButton() -> some View {
        toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                CloseButton()
            }
        }
    }
}

/// A literal "‹ Back" label (`.navbar-inline .back`), used in place of the
/// system back button's auto-derived previous-title label on screens where
/// the design calls for a generic step-to-step back action instead.
struct StepBackButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 15, weight: .semibold))
                Text("Back")
                    .font(.system(size: 16, weight: .medium))
            }
            .foregroundStyle(Color.accentColor)
        }
    }
}

extension View {
    /// Replaces the system back button (which shows the previous screen's
    /// title) with a literal "Back" label, and wires it to `action`.
    func withStepBackButton(action: @escaping () -> Void) -> some View {
        navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    StepBackButton(action: action)
                }
            }
    }
}
