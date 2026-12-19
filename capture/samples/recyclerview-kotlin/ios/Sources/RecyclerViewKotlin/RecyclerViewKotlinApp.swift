import SwiftUI

@main
struct RecyclerViewKotlinApp: App {
    var body: some Scene {
        WindowGroup {
            if let captured = OneNativeCapture.requested {
                            captured
                        } else {
                            NavigationStack {
                            ActivityMainView() // TODO: wire navigation to the other generated screens — see CONVERSION_REPORT.md
                        }
                        }
        }
        WindowGroup(id: "addFlower") {
            EmptyView() // ONENATIVE-REVIEW: AddFlowerActivity hosted `no recognizable root composable` — it was not converted as a screen
        }
        WindowGroup(id: "flowerDetail") {
            EmptyView() // ONENATIVE-REVIEW: FlowerDetailActivity hosted `no recognizable root composable` — it was not converted as a screen
        }
    }
}