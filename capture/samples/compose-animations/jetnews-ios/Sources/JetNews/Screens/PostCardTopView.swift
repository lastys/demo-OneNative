import SwiftUI

struct PostCardTopView: View {
    var post: Post

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Image(post.imageId)
                .resizable()
                .scaledToFill()
                .frame(minHeight: 180)
                .frame(minWidth: 0, maxWidth: .infinity)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .clipped()
            Spacer()
                .frame(height: 16)
            Text(post.title)
                .font(.title3)
                .padding(.bottom, 8)
            Text(post.metadata.author.name)
                .font(.subheadline)
                .padding(.bottom, 4)
            Text(OneNativeStrings.format("home_post_min_read", String(describing: post.metadata.date), post.metadata.readTimeMinutes))
                .font(.footnote)
        }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
    }
}
