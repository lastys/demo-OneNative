import SwiftUI

struct FlowerItemView: View {
    let item: String

    var body: some View {
        ZStack(alignment: .topLeading) {
            Text("\(item)")
                .font(.system(size: 50))
                .foregroundColor(Color(red: 0, green: 0, blue: 0).opacity(0.541))
                .padding(.top, 5.2)
                .padding(.bottom, 1.5)
        }
            .frame(maxWidth: .infinity, alignment: .topLeading)
    }
}
