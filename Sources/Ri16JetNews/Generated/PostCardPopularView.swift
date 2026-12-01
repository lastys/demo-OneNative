import SwiftUI

struct PostCardPopularView: View {
    var post: Post
    var navigateToPost: (String) -> ()

    var body: some View {
        Button(action: { navigateToPost(post.id) }) {
            VStack(alignment: .leading, spacing: 0) {
                VStack(alignment: .leading, spacing: 0) {
                    Image(post.imageId)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 100)
                        .frame(minWidth: 0, maxWidth: .infinity)
                        .clipped()
                    VStack(alignment: .leading, spacing: 0) {
                        Text(post.title)
                            .font(.title2)
                            .lineLimit(2)
                        Spacer()
                            .frame(maxHeight: .infinity)
                        Text(post.metadata.author.name)
                            .lineLimit(1)
                            .font(.callout)
                        Text(OneNativeStrings.format("home_post_min_read", String(describing: post.metadata.date), post.metadata.readTimeMinutes))
                            .font(.footnote)
                    }
                        .padding(16)
                }
            }
        }
            .frame(width: 280)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .buttonStyle(.plain)
    }
}
