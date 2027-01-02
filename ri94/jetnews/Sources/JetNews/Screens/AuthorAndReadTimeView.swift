import SwiftUI

struct AuthorAndReadTimeView: View {
    var post: Post

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            Text(OneNativeStrings.format("home_post_min_read", String(describing: post.metadata.author.name), post.metadata.readTimeMinutes))
                .font(.callout)
        }
    }
}
