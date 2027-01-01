import SwiftUI

struct GridView: View {
    var body: some View {
        Grid {
            GridRow {
                Text("a")
                Text("b").gridCellColumns(2)
            }
            GridRow {
                Text("c")
                Text("d")
                Text("e")
            }
        }
    }
}
