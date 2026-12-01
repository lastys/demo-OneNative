import SwiftUI

struct ActivityMainView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ShapesView()
                .frame(maxWidth: .infinity, minHeight: 200, maxHeight: 200)
            SpinnerView()
                .frame(maxWidth: .infinity, minHeight: 100, maxHeight: 100)
            EasingView()
                .frame(maxWidth: .infinity, minHeight: 60, maxHeight: 60)
            DotView()
                .frame(maxWidth: .infinity, minHeight: 200, maxHeight: 200)
        }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
