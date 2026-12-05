import SwiftUI

struct HomeSettingsCardView: View {
    var onServerRow: () -> ()
    var onCryptoRow: () -> ()
    var onSoundsRow: () -> ()

    var body: some View {
        GlassViewView {
            VStack(alignment: .leading, spacing: 4) {
                HomeSettingRowView(title: "serverList".localized, icon: "info.circle", tintColor: Color(red: 0.0 / 255, green: 122.0 / 255, blue: 255.0 / 255), legacyBackgroundColor: Color(BKColor.home.legacyAccentBlue), onClick: onServerRow)
                Divider()
                    .padding(.leading, 44)
                    .foregroundColor(Color(BKColor.home.divider))
                HomeSettingRowView(title: "encryptionSettings".localized, icon: "info.circle", tintColor: Color(red: 48.0 / 255, green: 176.0 / 255, blue: 199.0 / 255), legacyBackgroundColor: Color(BKColor.home.legacyAccentTeal), onClick: onCryptoRow)
                Divider()
                    .padding(.leading, 44)
                    .foregroundColor(Color(BKColor.home.divider))
                HomeSettingRowView(title: "customSounds".localized, icon: "info.circle", tintColor: Color(red: 255.0 / 255, green: 149.0 / 255, blue: 0.0 / 255), legacyBackgroundColor: Color(BKColor.home.legacyAccentOrange), onClick: onSoundsRow)
            }
                .padding(16)
        }
            .frame(maxWidth: .infinity)
    }
}
