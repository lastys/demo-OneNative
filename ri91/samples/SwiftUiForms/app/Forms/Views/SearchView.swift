import SwiftUI

struct SearchView: View {
    @StateObject private var vm = SearchModel()

    var body: some View {
        Text(vm.query)
            .searchable(text: $vm.query, prompt: "Find") {
                Text("swift").searchCompletion("swift")
            }
    }
}
