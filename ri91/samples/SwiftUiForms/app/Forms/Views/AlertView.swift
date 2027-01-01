import SwiftUI

struct AlertView: View {
    @StateObject private var vm = AlertModel()

    var body: some View {
        Button("Save") {
            vm.fail()
        }
        .alert("Error", isPresented: $vm.failed, presenting: vm.message) { _ in
            Button("OK") {
                vm.failed = false
            }
        } message: { text in
            Text(text)
        }
    }
}
