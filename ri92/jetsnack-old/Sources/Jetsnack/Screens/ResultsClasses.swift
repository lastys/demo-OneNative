import Foundation

import SwiftUI

struct NoResults: View {
    var query: String

    var body: some View {
        VStack(alignment: .center, spacing: 0) {
            Image(snackId: "empty_state_search")
                .resizable()
                .scaledToFit()
            Spacer()
                .frame(height: 24)
            Text(OneNativeStrings.format("search_no_matches", query))
                .font(.headline)
                .frame(maxWidth: .infinity)
                .multilineTextAlignment(.center)
            Spacer()
                .frame(height: 16)
            Text(OneNativeStrings.string("search_no_matches_retry"))
                .font(.callout)
                .frame(maxWidth: .infinity)
                .multilineTextAlignment(.center)
        }
            .padding(24)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

import SwiftUI

struct SearchResult: View {
    var snack: Snack
    var onSnackClick: (Int64, String) -> ()
    var showDivider: Bool

    var body: some View {
        ZStack(alignment: .topLeading) {
            if showDivider {
                JetsnackDividerView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            }
            HStack(alignment: .center, spacing: 0) {
                SnackImage(imageRes: snack.imageRes, contentDescription: nil)
                    .frame(width: 100, height: 100)
                VStack(alignment: .leading, spacing: 0) {
                    Text(snack.name)
                        .font(.headline)
                        .foregroundColor(JetsnackTheme.colors.textSecondary)
                    Text(snack.tagline)
                        .font(.body)
                        .foregroundColor(JetsnackTheme.colors.textHelp)
                    Spacer()
                        .frame(height: 8)
                    Text(formatPrice(snack.price))
                        .font(.headline)
                        .foregroundColor(JetsnackTheme.colors.textPrimary)
                }
                    .padding(.leading, 16)
                    .padding(.trailing, 16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                JetsnackButtonView(onClick: { /* todo */ }, shape: CircleShape, contentPadding: EdgeInsets()) {
                    Image(snackId: "ic_add")
                        .renderingMode(.template)
                        .accessibilityLabel(OneNativeStrings.string("label_add"))
                }
                    .frame(width: 36, height: 36)
            }
                .padding(.vertical, 16)
        }
            .padding(.horizontal, 24)
            .frame(maxWidth: .infinity, alignment: .leading)
            .contentShape(Rectangle())
            .onTapGesture { onSnackClick(snack.id, "search")  }
    }
}

