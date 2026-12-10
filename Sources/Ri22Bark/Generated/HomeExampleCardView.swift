import SwiftUI

struct HomeExampleCardView: View {
    var codeText: String
    var selectedIndex: Int
    var onSelectedIndexChange: (Int) -> ()
    var copyMenu: [(String, () -> ())] = []
    var onCopy: () -> ()
    var onTest: () -> ()

    var body: some View {
        GlassViewView {
            VStack(alignment: .leading, spacing: 14) {
                Text("usageExamples".localized)
                    .font(.subheadline)
                ZStack(alignment: .topLeading) {
                    VStack(alignment: .leading, spacing: 0) {
                        ZStack(alignment: .topLeading) {
                            Text("bash")
                                .fontWeight(Font.Weight.semibold)
                                .foregroundColor(Color.secondary)
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                                .font(.system(size: 10))
                            HomeExampleSegmentedControlView(selectedIndex: selectedIndex, onSelectedIndexChange: onSelectedIndexChange)
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .trailing)
                        }
                            .frame(maxWidth: .infinity)
                            .padding(.top, 10)
                        Spacer()
                            .frame(height: 6)
                        Text(CodeHighlighter.highlight(codeText))
                            .font(.system(size: 12))
                    }
                        .padding(.leading, 14)
                        .padding(.trailing, 14)
                        .padding(.bottom, 14)
                }
                    .frame(maxWidth: .infinity)
                    .cornerRadius(14)
                    .background(Color(BKColor.home.codePanel))
                HStack(alignment: .top, spacing: 10) {
                    HomeSplitButtonView(title: "Copy2".localized, menu: copyMenu, onClick: onCopy)
                        .frame(maxWidth: .infinity)
                        .frame(maxHeight: .infinity)
                    HomeFlatButtonView(title: "sendTest".localized, icon: "paperplane", onClick: onTest)
                        .frame(maxWidth: .infinity)
                        .frame(maxHeight: .infinity)
                }
                    .frame(maxWidth: .infinity)
                    .frame(height: 44)
            }
                .padding(16)
        }
            .frame(maxWidth: .infinity)
    }
}
