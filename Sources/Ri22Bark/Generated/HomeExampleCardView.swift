import SwiftUI

struct HomeExampleCardView: View {
    // declined (no iOS form): `String`
    // @Binding var codeText: String
    var selectedIndex: Int
    var onSelectedIndexChange: (Int) -> ()
    // declined (no iOS form): `String`
    // @Binding var copyMenu: [(String, () -> ())]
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
                            .padding(.top, 10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        Spacer()
                            .frame(height: 6)
                        // declined (no iOS form): `codeText`
                        // Text(CodeHighlighter.highlight(codeText))
                        // .font(.system(size: 12))
                    }
                        .padding(.leading, 14)
                        .padding(.trailing, 14)
                        .padding(.bottom, 14)
                }
                    .background(Color(BKColor.home.codePanel))
                    .cornerRadius(14)
                    .frame(maxWidth: .infinity, alignment: .leading)
                HStack(alignment: .top, spacing: 10) {
                    // declined (no iOS form): `copyMenu`
                    // HomeSplitButtonView(title: "Copy2".localized, menu: copyMenu, onClick: onCopy)
                    // .frame(maxWidth: .infinity)
                    // .frame(maxHeight: .infinity)
                    HomeFlatButtonView(title: "sendTest".localized, icon: "paperplane", onClick: onTest)
                        .frame(maxWidth: .infinity)
                        .frame(maxHeight: .infinity)
                }
                    .frame(height: 44)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
                .padding(16)
        }
            .frame(maxWidth: .infinity)
    }
}
