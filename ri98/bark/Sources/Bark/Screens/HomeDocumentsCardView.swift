import SwiftUI

struct HomeDocumentsCardView: View {
    var onParameterButton: () -> ()
    var onFaqButton: () -> ()

    var body: some View {
        GlassViewView {
            VStack(alignment: .leading, spacing: 14) {
                Text("documentsAndExamples".localized)
                    .font(.subheadline)
                Spacer()
                    .frame(height: 6)
                Text("documentsAndExamplesDetail".localized)
                    .font(.callout)
                    .foregroundColor(Color.secondary)
                Spacer()
                    .frame(height: 14)
                HStack(alignment: .top, spacing: 10) {
                    HomeFlatButtonView(title: "pushParameters".localized, icon: "book", onClick: onParameterButton)
                        .frame(maxHeight: .infinity)
                        .frame(maxWidth: .infinity)
                    HomeFlatButtonView(title: "faq".localized, icon: "questionmark.circle", onClick: onFaqButton)
                        .frame(maxHeight: .infinity)
                        .frame(maxWidth: .infinity)
                }
                    .frame(height: 44, alignment: .top)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
                .padding(16)
        }
            .frame(maxWidth: .infinity)
    }
}
