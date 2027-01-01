import SwiftUI

struct HeartRateGraphView: View {
    var listData: [HeartRateData]

    var body: some View {
        ZStack(alignment: .topLeading) {
            Graph(listData: listData)
                .padding(16)
        }
            .frame(width: 400, height: 100, alignment: .topLeading)
    }
}
