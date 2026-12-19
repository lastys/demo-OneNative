import SwiftUI

@main
struct RtlMarginsApp: App {
    var body: some Scene {
        WindowGroup {
            if let captured = OneNativeCapture.requested {
                            captured
                        } else {
                            ConstraintExample3ViewControllerRepresentable() // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
                        }
        }
        WindowGroup(id: "constraintExample3") {
            EmptyView() // ONENATIVE-REVIEW: ConstraintExample3Activity hosted `no recognizable root composable` — it was not converted as a screen
        }
    }
}