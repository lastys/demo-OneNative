import Foundation

import SwiftUI

struct ParagraphView: View {
    // ONENATIVE-REVIEW (confidence: low): Local value `val annotatedString = paragraphToAnnotatedString(
    //         paragraph,
    //         MaterialTheme.typography,
    //         MaterialTheme.colorScheme.codeBlockBackground,
    //     )` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `annotatedString` are at least declared; replace its type and add the real logic manually.
    var annotatedString: Any?
    var paragraph: Paragraph

    var body: some View {
        Text(paragraph.text)
    }
}

import SwiftUI

struct PostHeaderImage: View {
    var post: Post

    var body: some View {
        Image(post.imageId)
            .resizable()
            .scaledToFill()
            .frame(minHeight: 180)
            .frame(minWidth: 0, maxWidth: .infinity)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .clipped()
    }
}

import SwiftUI

struct PostMetadata: View {
    var metadata: Metadata

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            Image("ic_account_circle")
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .foregroundColor(Color.primary)
                .frame(width: 40, height: 40)
            Spacer()
                .frame(width: 8)
            VStack(alignment: .leading, spacing: 0) {
                Text(metadata.author.name)
                    .font(.subheadline)
                    .padding(.top, 4)
                Text(OneNativeStrings.format("post_min_read", String(describing: metadata.date), metadata.readTimeMinutes))
                    .font(.footnote)
            }
        }
            .accessibilityElement(children: .combine)
    }
}

let defaultSpacerSize: CGFloat = 16

