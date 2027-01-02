import SwiftUI

struct RootViewAppearanceView<Content: View>: View {
    @State private var isActive = false
    // ONENATIVE-REVIEW (confidence: low): Local value `val injected = LocalInjected.current` was not translated as a real binding — only `remember { mutableStateOf(...) }` state round-trips to @State — a placeholder property was declared below so this screen's existing references to `injected` are at least declared; replace its type and add the real logic manually.
    var injected: Any?
    @ViewBuilder var content: () -> Content

    var body: some View {
        let inspection = Inspection<Void>()
        VStack {
            ZStack(alignment: .center) {
                content()
            }
                .ignoresSafeArea()
                .blur(radius: ((isActive ? 0 : 10)))
        }
            .onChange(of: inspection.notice) {
                inspection.notice.collect { inspection.visit((), $0) }
            }
            .onChange(of: stateUpdate) {
                stateUpdate.collect { isActive = $0 }
            }
    }

    private var stateUpdate: kotlinx.coroutines.flow.Flow<Bool> {
        return injected.appState.updates({ $0.system.isActive })
    }
}
