import SwiftUI

struct ContentView: View {
    @StateObject var vm = CounterViewModel()
    var body: some View {
        VStack {
            Text("\(vm.count)")
            Button("Add") { vm.increment() }
        }
    }
}

@main
struct CounterApp: App {
    var body: some Scene { WindowGroup { ContentView() } }
}
