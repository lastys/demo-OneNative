import SwiftUI

struct JetchatIconView: View {
    var contentDescription: String?

    var body: some View {
        ZStack(alignment: .topLeading) {
            Image("ic_jetchat_back")
                .renderingMode(.template)
            Image("ic_jetchat_front")
                .renderingMode(.template)
                .foregroundColor(Color.accentColor)
        }
            // declined (no iOS form): `.then(`
            // .then(semantics)
    }
}
