import SwiftUI
struct ContentView: View {
    @State var model = TallyModel()
    var body: some View { Text("\(model.total)") }
}
@main
struct ObsApp: App {
    var body: some Scene { WindowGroup { ContentView() } }
}
