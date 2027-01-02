import SwiftUI

struct ChoiceView: View {
    let hasRows: Bool

    var body: some View {
        Group {
            if hasRows {
                List {
                    Text("Row one")
                    Text("Row two")
                }
            } else {
                Text("Nothing here")
            }
        }
        .navigationTitle("Choice")
    }
}
