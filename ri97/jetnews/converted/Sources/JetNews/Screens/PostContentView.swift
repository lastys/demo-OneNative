import SwiftUI

struct PostContentView: View {
    var post: Post
    var contentPadding: EdgeInsets
    var state: LazyListState

    var body: some View {
        List {
            Group {
                PostHeaderImage(post: post)
                Spacer()
                    .frame(height: defaultSpacerSize)
                Text(post.title)
                    .font(.largeTitle)
                Spacer()
                    .frame(height: 8)
                if let subtitle = post.subtitle {
                    Text(subtitle)
                        .font(.callout)
                    Spacer()
                        .frame(height: defaultSpacerSize)
                }
                PostMetadata(metadata: post.metadata)
                    .padding(.bottom, 24)
                ForEach(post.paragraphs, id: \.self) { it in
                    ParagraphView(paragraph: it)
                }
            }
            .listRowInsets(EdgeInsets())
            .listRowSeparator(.hidden)
            .listRowBackground(Color.clear)
        }
        .listStyle(.plain)
            .padding(.horizontal, defaultSpacerSize)
    }
}
