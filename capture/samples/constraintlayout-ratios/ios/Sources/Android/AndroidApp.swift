import SwiftUI

@main
struct AndroidApp: App {
    var body: some Scene {
        WindowGroup {
            if let captured = OneNativeCapture.requested {
                            captured
                        } else {
                            ConstraintExample2ViewControllerRepresentable() // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
                        }
        }
        WindowGroup(id: "constraintExample2") {
            EmptyView() // ONENATIVE-REVIEW: ConstraintExample2Activity hosted `no recognizable root composable` — it was not converted as a screen
        }
        WindowGroup(id: "constraintExample3") {
            EmptyView() // ONENATIVE-REVIEW: ConstraintExample3Activity hosted `no recognizable root composable` — it was not converted as a screen
        }
        WindowGroup(id: "constraintExample5") {
            EmptyView() // ONENATIVE-REVIEW: ConstraintExample5Activity hosted `no recognizable root composable` — it was not converted as a screen
        }
        WindowGroup(id: "constraintExampleX1") {
            EmptyView() // ONENATIVE-REVIEW: ConstraintExampleX1Activity hosted `no recognizable root composable` — it was not converted as a screen
        }
        WindowGroup(id: "constraintsetExampleMain") {
            EmptyView() // ONENATIVE-REVIEW: ConstraintsetExampleMainActivity hosted `no recognizable root composable` — it was not converted as a screen
        }
    }
}