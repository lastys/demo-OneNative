import SwiftUI

struct JetsnackDividerView: View {
    var color: Color
    var thickness: CGFloat = 1

    var body: some View {
        Divider(thickness: thickness)
            .foregroundColor(color)
    }
}
