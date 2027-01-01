import SwiftUI

struct QuantitySelectorView: View {
    var count: Int
    var decreaseItemCount: () -> ()
    var increaseItemCount: () -> ()

    var body: some View {
        HStack(alignment: .center, spacing: 0) {
            Text(OneNativeStrings.string("quantity"))
                .font(.headline)
                .foregroundColor(JetsnackTheme.colors.textSecondary)
                .fontWeight(Font.Weight.regular)
                .padding(.trailing, 18)
            JetsnackGradientTintedIconButtonView(iconResourceId: "ic_remove", onClick: decreaseItemCount, contentDescription: OneNativeStrings.string("label_decrease"))
            Crossfade(targetState: count) {
                Text("\(it)")
                    .font(.subheadline)
                    .foregroundColor(JetsnackTheme.colors.textPrimary)
                    .frame(minWidth: 24)
                    .font(.system(size: 18))
                    .multilineTextAlignment(.center)
            }
            JetsnackGradientTintedIconButtonView(iconResourceId: "ic_add", onClick: increaseItemCount, contentDescription: OneNativeStrings.string("label_increase"))
        }
    }
}
