import SwiftUI

struct ProfileScreenView: View {
    @State private var functionalityNotAvailablePopupShown = false
    var userData: ProfileScreenState

    var body: some View {
        VStack {
            if functionalityNotAvailablePopupShown {
                FunctionalityNotAvailablePopupView {
                    functionalityNotAvailablePopupShown = false
                }
            }
            ZStack(alignment: .topLeading) {
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 0) {
                        ProfileHeader(data: userData)
                        UserInfoFields(userData: userData)
                    }
                }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(color: MaterialTheme.colorScheme.surfaceContainer)
            }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
    }
}
