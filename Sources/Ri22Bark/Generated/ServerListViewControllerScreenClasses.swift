import Foundation

indirect enum ServerActionType: Hashable {
    case select
    case copy
    case reset(String?)
    case delete
    case setName(String?)
}

import SwiftUI

struct tableViewRow_ServerListViewControllerScreen: View {
    var item: Any?

    var body: some View {
        if let item = item as? ServerListTableViewCellViewModel {
            ServerListTableViewCellRow(item: item)
        }
        else {
            Text(String(describing: item))
                .frame(maxWidth: .infinity)
                .padding(16)
        }
    }
}

import SwiftUI

struct ServerListTableViewCellRow: View {
    @ObservedObject var item: ServerListTableViewCellViewModel

    var body: some View {
        // declined (no iOS form): `.observedValue()`
        // let state = item.state.observedValue() as? Bool
        HStack(alignment: .center, spacing: 0) {
            // declined (no iOS form): `androidx.c`
            // Image(painter: androidx.compose.ui.res.painterResource(id: iconImage), contentDescription: nil)
            // .frame(width: 30, height: 30)
            // .opacity(iconAlpha)
            VStack(alignment: .leading, spacing: 0) {
                // declined (no iOS form): `.observedText()`
                // Text(item.name.observedText())
                // .font(.callout)
                Spacer()
                    .frame(height: 1)
                // declined (no iOS form): `.observedText()`
                // Text(item.key.observedText())
                // .font(.footnote)
            }
                .frame(maxWidth: .infinity)
                .padding(.leading, 8)
                .padding(.top, 10)
                .padding(.trailing, 18)
                .padding(.bottom, 10)
        }
            .frame(maxWidth: .infinity)
            .padding(.leading, 18)
            .padding(.trailing, 18)
            .padding(.top, 5)
            .padding(.bottom, 5)
            // declined (no iOS form): `androidx.c`
            // .clip(androidx.compose.foundation.shape.RoundedCornerShape(percent: 50))
            // .background(Color(BKColor.background.secondary.argb))
            // .border(Color(BKColor.grey.lighten3.argb), width: 1)
            // .padding(.leading, 13)
    }
}

