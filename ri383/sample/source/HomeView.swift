import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("A search small") { ScreenAView() }
                NavigationLink("B search list") { ScreenBView() }
                NavigationLink("C search other file") { ScreenCView() }
                NavigationLink("D search other rows") { ScreenDView() }
                NavigationLink("E search tinted") { ScreenEView() }
                NavigationLink("F bar small") { ScreenFView() }
                NavigationLink("G top bar small") { ScreenGView() }
                NavigationLink("H wide bar small") { ScreenHView() }
                NavigationLink("I bar whole") { ScreenIView() }
                NavigationLink("J bar list") { ScreenJView() }
                NavigationLink("K bar scroll") { ScreenKView() }
                NavigationLink("L bar leading") { ScreenLView() }
                NavigationLink("M search and bar") { ScreenMView() }
                NavigationLink("N bar other file") { ScreenNView() }
                NavigationLink("O bar other rows") { ScreenOView() }
            }
            .navigationTitle("Bars")
        }
    }
}
