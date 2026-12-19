import SwiftUI

struct FlowerItemView: View {
    let item: Flower

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            Image("rose")
                .resizable()
                .frame(width: 48, height: 48)
                .frame(maxHeight: .infinity, alignment: .center)
                .padding(8)
                .accessibilityLabel("Image of flower")
            Text("\(item.name)")
                .font(.system(size: 24))
                .foregroundColor(Color(red: 0, green: 0, blue: 0).opacity(0.541))
                .padding(.top, 2.5)
                .padding(.bottom, 0.7)
                .frame(maxHeight: .infinity, alignment: .center)
                .padding(8)
        }
            .frame(maxWidth: .infinity, alignment: .topLeading)
    }
}
