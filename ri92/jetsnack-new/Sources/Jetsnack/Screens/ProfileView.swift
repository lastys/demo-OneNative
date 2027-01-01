import SwiftUI

struct ProfileView: View {
    var body: some View {
        VStack(alignment: .center, spacing: 0) {
            Image(snackId: "empty_state_search")
                .resizable()
                .scaledToFit()
            Spacer()
                .frame(height: 24)
            Text(OneNativeStrings.string("work_in_progress"))
                .font(.headline)
                .frame(maxWidth: .infinity)
                .multilineTextAlignment(.center)
            Spacer()
                .frame(height: 16)
            Text(OneNativeStrings.string("grab_beverage"))
                .font(.callout)
                .frame(maxWidth: .infinity)
                .multilineTextAlignment(.center)
        }
            .padding(24)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
