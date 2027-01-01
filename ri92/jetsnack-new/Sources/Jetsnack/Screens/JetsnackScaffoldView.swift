import SwiftUI

struct JetsnackScaffoldView: View {
    @StateObject private var snackBarHostState = SnackbarHostState()
    // declined (no iOS form): `@Composable`
    // @Binding var topBar: @Composable (() -> ())
    // declined (no iOS form): `@Composable`
    // @Binding var bottomBar: @Composable (() -> ())
    // declined (no iOS form): `@Composable`
    // @Binding var floatingActionButton: @Composable (() -> ())
    var floatingActionButtonPosition: FabPosition = FabPosition.End
    var backgroundColor: Color
    var contentColor: Color
    var content: (EdgeInsets) -> AnyView

    var body: some View {
        ZStack {
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .safeAreaInset(edge: .top, spacing: 0) {
            // declined (no iOS form): `topBar`
            // topBar()
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            // declined (no iOS form): `bottomBar`
            // bottomBar()
        }
    }
}
