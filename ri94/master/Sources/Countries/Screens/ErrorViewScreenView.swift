import SwiftUI

struct ErrorViewScreenView: View {
    var error: Throwable
    var retryAction: () -> ()

    var body: some View {
        VStack(alignment: .center, spacing: 0) {
            Text(OneNativeStrings.string("an_error_occured"))
                .font(.title)
            Spacer()
                .frame(height: 8)
            Text(error.localizedDescription)
                .font(.callout)
                .padding(.bottom, (40))
                .padding(16)
                .multilineTextAlignment(.center)
            Button(action: retryAction) {
                Text(OneNativeStrings.string("retry"))
                    .fontWeight(Font.Weight.bold)
            }
        }
    }
}
