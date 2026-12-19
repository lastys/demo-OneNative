import SwiftUI

@main
struct ViewAttributesApp: App {
    var body: some Scene {
        WindowGroup {
            if let captured = OneNativeCapture.requested {
                            captured
                        } else {
                            ConstraintExample1ViewControllerRepresentable() // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
                        }
        }
        WindowGroup(id: "constraintExample1") {
            EmptyView() // ONENATIVE-REVIEW: ConstraintExample1Activity hosted `no recognizable root composable` — it was not converted as a screen
        }
        WindowGroup(id: "constraintExample6") {
            EmptyView() // ONENATIVE-REVIEW: ConstraintExample6Activity hosted `no recognizable root composable` — it was not converted as a screen
        }
    }
}