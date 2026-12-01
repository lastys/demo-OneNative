import SwiftUI

struct PostCardTopView: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val typography = MaterialTheme.typography` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `typography` are at least declared; replace its type and add the real logic manually.
    var typography: Any?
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
            .frame(maxWidth: .infinity)
            .padding(16)
    }
}
