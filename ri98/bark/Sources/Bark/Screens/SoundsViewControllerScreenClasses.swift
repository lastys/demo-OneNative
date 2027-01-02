import Foundation

import SwiftUI

struct tableViewRow_SoundsViewControllerScreen: View {
    var item: Any?
    var onDelete: (Any?) -> () = { _ in }
    var onSelect: (Any?) -> ()

    var body: some View {
        if case let .sound(item_model)? = (item as? SoundItem) {
            let model = item_model
            HStack(alignment: .top, spacing: 0) {
                ZStack(alignment: .topLeading) {
                    SoundCellRow(item: model)
                }
                    .frame(maxWidth: .infinity, alignment: .leading)
                Button(action: { onDelete(item) }) {
                    Image(systemName: "trash")
                }
                    .frame(width: 48, height: 48)
                    .contentShape(Rectangle())
            }
                .frame(maxWidth: .infinity, alignment: .leading)
                .contentShape(Rectangle())
                .onTapGesture { onSelect(item)  }
            Divider()
        }
        else {
            if case .addSound? = (item as? SoundItem) {
            }
        }
    }
}

import SwiftUI

struct tableViewSectionFooter_SoundsViewControllerScreen: View {
    var full: String
    var highlight: String
    var url: String

    var body: some View {
        let start = full.indexOf(highlight)
    }
}

import SwiftUI

struct SoundCellRow: View {
    @ObservedObject var item: SoundCellViewModel

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            VStack(alignment: .leading, spacing: 0) {
                // declined (no iOS form): `.observedText()`
                // Text(item.name.observedText())
                // .font(.callout)
                // declined (no iOS form): `.observed()`
                // Text(item.duration.observed().let { swiftFormat("%.2g second(s)", CMTimeGetSeconds($0)) })
                // .font(.footnote)
            }
                .frame(maxWidth: .infinity, alignment: .leading)
            Button(action: { item.copyNameAction.accept(item.name.value) }) {
                Image(systemName: "doc.on.doc.fill")
            }
                .frame(width: 48, height: 48)
                .contentShape(Rectangle())
        }
            .padding(.horizontal, 18)
            .padding(.vertical, 8)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

