import SwiftUI

struct HomePermissionCardView: View {
    var type: PermissionCardType
    var onButton: () -> ()

    var body: some View {
        GlassViewView {
            HStack(alignment: .center, spacing: 0) {
                GlassViewView(glassTintColor: Color(type.tintColor.argb).copy(alpha: 0.12), legacyBackgroundColor: Color(type.legacyIconBackgroundColor.argb)) {
                    ZStack(alignment: .topLeading) {
                        Image(systemName: "info.circle")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(12)
                }
                    .frame(width: 44, height: 44)
                Spacer()
                    .frame(width: 12)
                Section(type.title) {
                    Spacer()
                        .frame(height: 2)
                    Text(type.detail)
                        .font(.footnote)
                        .foregroundColor(Color.secondary)
                }
                    .frame(maxWidth: .infinity)
                if type.showsButton {
                    Spacer()
                        .frame(width: 6)
                    HomeGlassButtonView(title: "goToSettings".localized, onClick: onButton)
                        .frame(height: 36)
                }
            }
                .padding(16)
        }
            .frame(maxWidth: .infinity)
    }
}
