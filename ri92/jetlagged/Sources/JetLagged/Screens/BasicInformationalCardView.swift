import SwiftUI

struct BasicInformationalCardView<Content: View>: View {
    var borderColor: Color
    @ViewBuilder var content: () -> Content

    var body: some View {
        let shape = RoundedCornerShape(24)
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .topLeading) {
                content()
            }
        }
            .padding(8)
    }
}
