import Foundation

import SwiftUI

struct ParagraphView: View {
    var paragraph: Paragraph

    var body: some View {
        let textStyle = paragraph.type.getTextAndParagraphStyle().textStyle
        let paragraphStyle = paragraph.type.getTextAndParagraphStyle().paragraphStyle
        let trailingPadding = paragraph.type.getTextAndParagraphStyle().trailingPadding
        let annotatedString = paragraphToAnnotatedString(
                paragraph,
                MaterialTheme.typography,
                MaterialTheme.colorScheme.codeBlockBackground,
            )
        ZStack(alignment: .topLeading) {
            if paragraph.type == ParagraphType.bullet {
                BulletParagraph(text: annotatedString, textStyle: textStyle, paragraphStyle: paragraphStyle)
            }
            else {
                if paragraph.type == ParagraphType.codeBlock {
                    CodeBlockParagraph(text: annotatedString, textStyle: textStyle, paragraphStyle: paragraphStyle)
                }
                else {
                    if paragraph.type == ParagraphType.header {
                        Text(annotatedString)
                            .padding(4)
                            .font(textStyle.merge(paragraphStyle))
                    }
                    else {
                        Text(annotatedString)
                            .padding(4)
                            .font(textStyle)
                    }
                }
            }
        }
            .padding(.bottom, trailingPadding)
    }
}

import SwiftUI

struct PostHeaderImage: View {
    var post: Post

    var body: some View {
        Image(post.imageId)
            .resizable()
            .scaledToFill()
            .frame(minWidth: 0, maxWidth: .infinity)
            .frame(minHeight: 180)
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

// from global.paragraphToAnnotatedString
func paragraphToAnnotatedString(_ paragraph: Paragraph, _ typography: Typography, _ codeBlockBackground: Color) -> AnnotatedString {
    let styles: [AnnotatedString.Range<SpanStyle>] = paragraph.markups
    .map { $0.toAnnotatedStringItem(typography, codeBlockBackground) }
    return AnnotatedString(text: paragraph.text, spanStyles: styles)
}

import SwiftUI

struct BulletParagraph: View {
    var text: AnnotatedString
    var textStyle: MaterialTextStyle
    var paragraphStyle: ParagraphStyle

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            ZStack(alignment: .topLeading) {}
                /* declined (no iOS form): .alignBy({ 9.sp.roundToPx() }) */
                .frame(width: 8, height: 8)
                .background(Color.primary, in: Circle())
            Text(text)
                .frame(maxWidth: .infinity, alignment: .leading)
                /* declined (no iOS form): .alignBy(FirstBaseline) */
                .font(textStyle.merge(paragraphStyle))
        }
    }
}

import SwiftUI

struct CodeBlockParagraph: View {
    var text: AnnotatedString
    var textStyle: MaterialTextStyle
    var paragraphStyle: ParagraphStyle

    var body: some View {
        Text(text)
            .padding(16)
            .font(textStyle.merge(paragraphStyle))
            .background(MaterialTheme.colorScheme.codeBlockBackground)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

