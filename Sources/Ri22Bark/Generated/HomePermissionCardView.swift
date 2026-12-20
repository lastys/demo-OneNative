import SwiftUI

struct HomePermissionCardView: View {
    var type: PermissionCardType
    var onButton: () -> ()

    var body: some View {
        GlassViewView {
            HStack(alignment: .center, spacing: 0) {
                GlassViewView(glassTintColor: Color(type.tintColor).opacity(0.12), legacyBackgroundColor: Color(type.legacyIconBackgroundColor)) {
                    ZStack(alignment: .topLeading) {
                        Image(systemName: "info.circle")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    }
                        .padding(12)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                }
                    .frame(width: 44, height: 44)
                Spacer()
                    .frame(width: 12)
                VStack(alignment: .leading, spacing: 14) {
                    Text(type.title)
                        .font(.subheadline)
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
