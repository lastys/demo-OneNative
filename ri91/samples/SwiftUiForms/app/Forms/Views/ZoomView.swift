import SwiftUI

struct ZoomView: View {
    @Namespace private var namespace
    @State private var big = false

    var body: some View {
        VStack {
            if big {
                RoundedRectangle(cornerRadius: 20)
                    .matchedGeometryEffect(id: "box", in: namespace)
                    .frame(width: 200, height: 200)
            } else {
                RoundedRectangle(cornerRadius: 5)
                    .matchedGeometryEffect(id: "box", in: namespace)
                    .frame(width: 50, height: 50)
            }
        }
        .onTapGesture {
            withAnimation(.spring()) {
                big.toggle()
            }
        }
    }
}
