import SwiftUI

struct ReplyEmailListItemView: View {
    var email: Email
    var navigateToDetail: (Int64) -> ()
    var toggleSelection: (Int64) -> ()
    var isOpened: Bool = false
    var isSelected: Bool = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            VStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .top, spacing: 0) {
                    AnimatedContent(targetState: isSelected, label: "avatar") {
                        if it {
                            SelectedProfileImage()
                                .onTapGesture { toggleSelection(email.id)  }
                        }
                        else {
                            ReplyProfileImageView(drawableResource: email.sender.avatar, description: email.sender.fullName)
                                .onTapGesture { toggleSelection(email.id)  }
                        }
                    }
                    VStack(alignment: .leading, spacing: 0) {
                        Text(email.sender.firstName)
                            .font(.caption)
                        Text(email.createdAt)
                            .font(.caption)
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
                        .background(MaterialTheme.colorScheme.surfaceContainerHigh)
                        .clipShape(Circle())
                }
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text(email.subject)
                    .font(.body)
                    .padding(.top, 12)
                    .padding(.bottom, 8)
                Text(email.body)
                    .font(.callout)
                    .lineLimit(2)
            }
                .padding(20)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
            .padding(.horizontal, 16)
            .padding(.vertical, 4)
            .semantics({ selected = isSelected  })
            /* declined (no iOS form): .clip(CardDefaults.shape) */
            .combinedClickable(onClick: { navigateToDetail(email.id) }, onLongClick: { toggleSelection(email.id) })
            /* declined (no iOS form): .clip(CardDefaults.shape) */
    }
}
