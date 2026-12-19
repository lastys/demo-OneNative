import Foundation

import SwiftUI

struct PostCardHistory: View {
    @State private var openDialog = false
    var post: Post
    var navigateToPost: (String) -> ()

    var body: some View {
        VStack {
            HStack(alignment: .top, spacing: 0) {
                PostImage(post: post)
                    .padding(16)
                VStack(alignment: .leading, spacing: 0) {
                    Text(OneNativeStrings.string("home_post_based_on_history"))
                        .font(.caption)
                    PostTitle(post: post)
                    AuthorAndReadTimeView(post: post)
                        .padding(.top, 4)
                }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.vertical, 12)
                Button(action: { openDialog = true }) {
                    Image("ic_more_vert")
                        .renderingMode(.template)
                        .accessibilityLabel(OneNativeStrings.string("cd_more_actions"))
                }
                    .frame(width: 48, height: 48)
                    .contentShape(Rectangle())
            }
                .onTapGesture { navigateToPost(post.id) }
        }
            .alert(OneNativeStrings.string("fewer_stories"), isPresented: $openDialog) {
                Button(OneNativeStrings.string("agree")) { openDialog = false }
            } message: {
                Text(OneNativeStrings.string("fewer_stories_content"))
            }
    }
}

import SwiftUI

struct PostCardSimple: View {
    var post: Post
    var navigateToPost: (String) -> ()
    var isFavorite: Bool
    var onToggleFavorite: () -> ()

    var body: some View {
        let bookmarkAction: String = OneNativeStrings.string(isFavorite ? "unbookmark" : "bookmark")
        HStack(alignment: .top, spacing: 0) {
            PostImage(post: post)
                .padding(16)
            VStack(alignment: .leading, spacing: 0) {
                PostTitle(post: post)
                AuthorAndReadTimeView(post: post)
            }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.vertical, 10)
            BookmarkButton(isBookmarked: isFavorite, onClick: onToggleFavorite)
                .accessibilityHidden(true)
                .padding(.vertical, 2)
                .padding(.horizontal, 6)
        }
            .onTapGesture { navigateToPost(post.id) }
            .accessibilityAction(named: Text(bookmarkAction), { onToggleFavorite() })
    }
}

import SwiftUI

struct PostImage: View {
    var post: Post

    var body: some View {
        Image(post.imageThumbId)
            .resizable()
            .scaledToFit()
            .frame(width: 40, height: 40)
            .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

import SwiftUI

struct PostTitle: View {
    var post: Post

    var body: some View {
        Text(post.title)
            .font(.headline)
            .lineLimit(3)
    }
}

