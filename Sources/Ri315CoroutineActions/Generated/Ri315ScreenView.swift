import SwiftUI

struct Ri315ScreenView: View {
    @State private var n = 0
    @State private var status = "ready"
    private var total: Int { model.total }
    @StateObject private var model = Ri315Model.make()

    var body: some View {
        VStack {
            VStack(alignment: .leading, spacing: 8) {
                Text("total \(total)")
                Text("n \(n)")
                Text("status \(status)")
                Button(action: { Task { await model.load() } }) {
                    Text("Load")
                }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.capsule)
                Button(action: { Task { try? await model.load() } }) {
                    Text("Try load")
                }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.capsule)
                Button(action: { Task { n = await model.count() } }) {
                    Text("Count")
                }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.capsule)
                Button(action: { try? model.start() }) {
                    Text("Start")
                }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.capsule)
                Button(action: { Task { status = "waiting"; try? await Task.sleep(nanoseconds: 1_500_000_000); status = "done" } }) {
                    Text("Wait")
                }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.capsule)
                Button(action: { Task { try await model.refresh() } }) {
                    Text("Refresh")
                }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.capsule)
                Button(action: { Task { n = (try? await model.size()) ?? 7 } }) {
                    Text("Size")
                }
                    .buttonStyle(.borderedProminent)
                    .buttonBorderShape(.capsule)
            }
                .padding(24)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        }
            .task {
                try? await model.refresh()
            }
    }
}
