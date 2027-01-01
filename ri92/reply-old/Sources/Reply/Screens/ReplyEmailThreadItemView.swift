import SwiftUI

struct ReplyEmailThreadItemView: View {
    var email: Email

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .top, spacing: 0) {
                    ReplyProfileImageView(drawableResource: email.sender.avatar, description: email.sender.fullName)
                    VStack(alignment: .leading, spacing: 0) {
                        Text(email.sender.firstName)
                            .font(.caption)
                        Text("20 mins ago")
                            .font(.caption)
                            .foregroundColor(Color(.separator))
                    }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Button(action: { /*TODO*/ }) {
                        Image("ic_star_border")
                            .renderingMode(.template)
                            .accessibilityLabel("Favorite")
                    }
                        .frame(width: 48, height: 48)
                        .contentShape(Rectangle())
                        .background(MaterialTheme.colorScheme.surfaceContainer)
                        .clipShape(Circle())
                }
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text(email.subject)
                    .font(.callout)
                    .foregroundColor(Color(.separator))
                    .padding(.top, 12)
                    .padding(.bottom, 8)
                Text(email.body)
                    .font(.body)
                    .foregroundColor(Color.secondary)
                HStack(alignment: .top, spacing: 12) {
                    Button(action: { /*TODO*/ }) {
                        Text(OneNativeStrings.string("reply"))
                            .foregroundColor(Color.primary)
                    }
                        .frame(maxWidth: .infinity)
                        .buttonStyle(.borderedProminent)
                        .buttonBorderShape(.capsule)
                    Button(action: { /*TODO*/ }) {
                        Text(OneNativeStrings.string("reply_all"))
                            .foregroundColor(Color.primary)
                    }
                        .frame(maxWidth: .infinity)
                        .buttonStyle(.borderedProminent)
                        .buttonBorderShape(.capsule)
                }
                    .padding(.top, 20)
                    .padding(.bottom, 8)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
            .padding(.horizontal, 16)
            .padding(.vertical, 4)
    }
}
