import Foundation

indirect enum ServerActionType: Hashable {
    case select
    case copy
    // declined (no iOS form): `String`
    // case reset(String?)
    case delete
    // declined (no iOS form): `String`
    // case setName(String?)
}

import SwiftUI

struct tableViewRow_ServerListViewControllerScreen: View {
    var item: Any?

    var body: some View {
        if let item = item as? ServerListTableViewCellViewModel {
            ServerListTableViewCellRow(item: item)
        }
        else {
            // declined (no iOS form): `String`
            // Text(String(describing: item))
            // .padding(16)
            // .frame(maxWidth: .infinity)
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
            // .opacity(iconAlpha)
            // .frame(width: 30, height: 30)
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
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading, 8)
                .padding(.top, 10)
                .padding(.trailing, 18)
                .padding(.bottom, 10)
        }
            .padding(.leading, 13)
            .border(Color(BKColor.grey.lighten3), width: 1)
            .background(Color(BKColor.background.secondary))
            /* declined (no iOS form): .clip(androidx.compose.foundation.shape.RoundedCornerShape(percent = 50)) */
            .padding(.leading, 18)
            .padding(.trailing, 18)
            .padding(.top, 5)
            .padding(.bottom, 5)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}

