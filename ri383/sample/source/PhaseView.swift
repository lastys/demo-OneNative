import SwiftUI

struct PhaseView: View {
    let hasRows: Bool

    var body: some View {
        if hasRows {
            List { Text("Row one") }
        } else {
            Text("Nothing here")
        }
    }
}
