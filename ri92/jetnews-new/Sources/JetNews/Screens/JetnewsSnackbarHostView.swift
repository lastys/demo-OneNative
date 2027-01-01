import SwiftUI

struct JetnewsSnackbarHostView: View {
    var hostState: SnackbarHostState

    var body: some View {
        SnackbarHost(hostState: hostState)
    }
}
