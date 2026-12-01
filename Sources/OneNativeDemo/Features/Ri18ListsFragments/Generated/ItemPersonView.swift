import SwiftUI

struct ItemPersonView: View {
    let item: Person

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("\(item.name)")
                .font(.system(size: 20))
            Text("\(item.phone ?? "")")
        }
            .padding(12)
            .frame(maxWidth: .infinity)
    }
}
