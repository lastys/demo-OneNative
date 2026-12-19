import SwiftUI

struct FlowerItemView: View {
    let item: String

    var body: some View {
        ZStack(alignment: .topLeading) {
            Text("\(item)")
                .font(.system(size: 50))
        }
            .frame(maxWidth: .infinity, alignment: .topLeading)
    }
}
