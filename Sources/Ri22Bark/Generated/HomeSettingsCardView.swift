import SwiftUI

struct HomeSettingsCardView: View {
    var onServerRow: () -> ()
    var onCryptoRow: () -> ()
    var onSoundsRow: () -> ()

    var body: some View {
        GlassViewView {
            VStack(alignment: .leading, spacing: 4) {
                HomeSettingRowView(title: "serverList".localized, icon: "info.circle", tintColor: Color.blue, legacyBackgroundColor: Color(BKColor.home.legacyAccentBlue), onClick: onServerRow)
                Divider()
                    .padding(.leading, 44)
                    .foregroundColor(Color(BKColor.home.divider))
                HomeSettingRowView(title: "encryptionSettings".localized, icon: "info.circle", tintColor: Color.teal, legacyBackgroundColor: Color(BKColor.home.legacyAccentTeal), onClick: onCryptoRow)
                Divider()
                    .padding(.leading, 44)
                    .foregroundColor(Color(BKColor.home.divider))
                HomeSettingRowView(title: "customSounds".localized, icon: "info.circle", tintColor: Color.orange, legacyBackgroundColor: Color(BKColor.home.legacyAccentOrange), onClick: onSoundsRow)
            }
                .padding(16)
        }
            .frame(maxWidth: .infinity)
    }
}
