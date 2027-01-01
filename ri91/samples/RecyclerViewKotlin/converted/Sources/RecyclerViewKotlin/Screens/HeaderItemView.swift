import SwiftUI

struct HeaderItemView: View {
    let count: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Flower finder")
                .font(.system(size: 48))
                .foregroundColor(Color(red: 0, green: 0, blue: 0).opacity(0.541))
                .padding(.top, 5)
                .padding(.bottom, 1.4)
                .frame(maxWidth: .infinity, alignment: .center)
            Text("\(count)")
                .font(.system(size: 20))
                .foregroundColor(Color(red: 0, green: 0, blue: 0).opacity(0.871))
                .fontWeight(.medium)
                .padding(.top, 2.1)
                .padding(.bottom, 0.6)
                .frame(maxWidth: .infinity, alignment: .center)
            Text("Flowers")
                .font(.system(size: 20))
                .foregroundColor(Color(red: 0, green: 0, blue: 0).opacity(0.871))
                .fontWeight(.medium)
                .padding(.top, 2.1)
                .padding(.bottom, 0.6)
                .frame(maxWidth: .infinity, alignment: .center)
        }
            .frame(maxWidth: .infinity, alignment: .topLeading)
    }
}
