import SwiftUI

struct ActivityActionsView: View {
    @State private var status: String = "Ready"
    @State private var name: String = ""
    @StateObject private var viewModel = ActionsViewModel.make()

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(status)
                .font(.system(size: 18))
            TextField("Your name", text: $name)
                .frame(maxWidth: .infinity)
            Button(action: { greet() }) {
                Text("Greet")
            }
            Button(action: { showTime() }) {
                Text("Long time")
            }
            Button(action: { showPrice() }) {
                Text("Double price")
            }
            Button(action: { threeToasts() }) {
                Text("Three toasts")
            }
        }
            .padding(16)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func greet() {
        let nameValue = name
        var nickname: String? = nil
        if !nameValue.isEmpty {
            nickname = nameValue
        }
        viewModel.record(nameValue)
        status = "Hi " + (nickname ?? "stranger")
    }

    private func showTime() {
        var seconds = 3600
        seconds += 90
        if seconds > 3600 {
            status = "Over an hour: " + String(seconds)
        } else {
            status = "An hour or less"
        }
    }

    private func showPrice() {
        var price = 2.5
        price *= 4
        price += 1.5
        if price > 10.0 {
            status = "Over ten"
        } else {
            status = "Ten or less"
        }
    }

    private func threeToasts() {
        OneNativeToasts.shared.show("First", seconds: 2)
        OneNativeToasts.shared.show("Second", seconds: 2)
        OneNativeToasts.shared.show("Third", seconds: 2)
        status = "Three toasts queued"
    }
}
