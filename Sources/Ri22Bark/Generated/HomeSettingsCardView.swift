import SwiftUI

struct HomeSettingsCardView: View {
    var onServerRow: () -> ()
    var onCryptoRow: () -> ()
    var onSoundsRow: () -> ()

    var body: some View {
        GlassViewView {
            VStack(alignment: .leading, spacing: 4) {
                HomeSettingRowView(interaction: "serverList".localized, pressed: "info.circle", title: Color(red: 0.0 / 255, green: 122.0 / 255, blue: 255.0 / 255), icon: BKColor.home.legacyAccentBlue.resolve(), tintColor: onServerRow)
                Divider()
                    .padding(.leading, 44)
                    .foregroundColor(BKColor.home.divider.resolve())
                HomeSettingRowView(interaction: "encryptionSettings".localized, pressed: "info.circle", title: Color(red: 48.0 / 255, green: 176.0 / 255, blue: 199.0 / 255), icon: BKColor.home.legacyAccentTeal.resolve(), tintColor: onCryptoRow)
                Divider()
                    .padding(.leading, 44)
                    .foregroundColor(BKColor.home.divider.resolve())
                HomeSettingRowView(interaction: "customSounds".localized, pressed: "info.circle", title: Color(red: 255.0 / 255, green: 149.0 / 255, blue: 0.0 / 255), icon: BKColor.home.legacyAccentOrange.resolve(), tintColor: onSoundsRow)
            }
                .padding(16)
        }
            .frame(maxWidth: .infinity)
    }
}
