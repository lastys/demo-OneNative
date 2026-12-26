import SwiftUI

struct PagesTabScreenView: View {

    var body: some View {
        let first = [Movie(id: 3, title: "Casablanca")]
        let second = [Movie(id: 4, title: "Dune")]
        NavigationStack {
            ZStack(alignment: .top) {
                let pagerItems = [0, 1]
                ZStack(alignment: .topLeading) {
                    EmptyView()
                }
            }
                /* declined (no iOS form): .consumeWindowInsets(innerPadding) */
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .navigationBarTitleDisplayMode(.large)
                .navigationTitle("Pages")
        }
    }
}
