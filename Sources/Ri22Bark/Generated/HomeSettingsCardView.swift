import SwiftUI

struct HomeSettingsCardView: View {
    var onServerRow: () -> ()
    var onCryptoRow: () -> ()
    var onSoundsRow: () -> ()

    var body: some View {
        GlassViewView {
            VStack(alignment: .leading, spacing: 4) {
                HomeSettingRowView("serverList".localized, "info.circle", Color.blue, Color(BKColor.home.legacyAccentBlue), onServerRow)
                Divider()
                    .padding(.leading, 44)
                    .foregroundColor(Color(BKColor.home.divider))
                HomeSettingRowView("encryptionSettings".localized, "info.circle", Color.teal, Color(BKColor.home.legacyAccentTeal), onCryptoRow)
                Divider()
                    .padding(.leading, 44)
                    .foregroundColor(Color(BKColor.home.divider))
                HomeSettingRowView("customSounds".localized, "info.circle", Color.orange, Color(BKColor.home.legacyAccentOrange), onSoundsRow)
            }
                .padding(16)
        }
            .frame(maxWidth: .infinity)
    }
}
