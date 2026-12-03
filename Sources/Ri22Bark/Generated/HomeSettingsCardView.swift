import SwiftUI

struct HomeSettingsCardView: View {
    var onServerRow: () -> ()
    var onCryptoRow: () -> ()
    var onSoundsRow: () -> ()

    var body: some View {
        GlassViewView {
            VStack(alignment: .leading, spacing: 4) {
                HomeSettingRowView(interaction: "serverList".localized, title: "info.circle", icon: Color(red: 0.0 / 255, green: 122.0 / 255, blue: 255.0 / 255), tintColor: Color(BKColor.home.legacyAccentBlue), legacyBackgroundColor: onServerRow)
                Divider()
                    .padding(.leading, 44)
                    .foregroundColor(Color(BKColor.home.divider))
                HomeSettingRowView(interaction: "encryptionSettings".localized, title: "info.circle", icon: Color(red: 48.0 / 255, green: 176.0 / 255, blue: 199.0 / 255), tintColor: Color(BKColor.home.legacyAccentTeal), legacyBackgroundColor: onCryptoRow)
                Divider()
                    .padding(.leading, 44)
                    .foregroundColor(Color(BKColor.home.divider))
                HomeSettingRowView(interaction: "customSounds".localized, title: "info.circle", icon: Color(red: 255.0 / 255, green: 149.0 / 255, blue: 0.0 / 255), tintColor: Color(BKColor.home.legacyAccentOrange), legacyBackgroundColor: onSoundsRow)
            }
                .padding(16)
        }
            .frame(maxWidth: .infinity)
    }
}
